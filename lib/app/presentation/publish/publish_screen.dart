import 'package:bazaar963/app/domain/entities/ads/car_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/motor_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/truck_specs.dart';
import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_request.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/publish/blocs/publish/publish_cubit.dart';
import 'package:bazaar963/app/presentation/publish/blocs/upload/upload_cubit.dart';
import 'package:bazaar963/app/presentation/publish/widgets/photo_gallery.dart';
import 'package:bazaar963/app/presentation/publish/widgets/upload_dialog.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class PublishScreen extends StatefulWidget {
  const PublishScreen({super.key, required this.idOfCurrentPosting});
  final String idOfCurrentPosting;

  @override
  State<PublishScreen> createState() => _PublishScreenState();
}

class _PublishScreenState extends State<PublishScreen> {
  final _formKey = GlobalKey<FormState>();
  late bool isCreate;
  PublishRequest _ad = PublishRequest.empty();
  bool hasLoadedAd = false;

  @override
  void initState() {
    super.initState();

    isCreate = widget.idOfCurrentPosting == '0';
    context.read<PublishCubit>().getExtrasWithDetails(id: isCreate ? null : widget.idOfCurrentPosting);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BlocConsumer<PublishCubit, PublishState>(
      listener: (context, state) {
        if (state.isDone) {
          context.pop(true);
          return;
        } else if (state.isError) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              icon: const Icon(Icons.close),
              title: Text(l10n.unexpectedError),
              content: Text(
                state.failure?.when(
                      noMoreContent: () => l10n.noMoreContent,
                      noInternetConnection: () => l10n.noInternetConnection,
                      serverError: () => l10n.serverError,
                      unexpectedError: () => l10n.unexpectedError,
                      requestClosed: () => l10n.cannotEditRequest,
                    ) ??
                    '',
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        if (!hasLoadedAd && state.request.id != null) {
          _ad = state.request;
          hasLoadedAd = false;
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(isCreate ? l10n.publishNewAd : l10n.editAd),
            actions: [
              if (!state.isLoading)
                IconButton(
                  icon: const Icon(Icons.upload),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      // print(_ad.toString());
                      context.read<PublishCubit>().addRequest(_ad);
                    }
                  },
                ),
            ],
          ),
          body: state.isLoading
              ? const LoadingIndicator()
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhotoGallery(
                          initialVehicleImages: state.request.images,
                          onAddImages: isCreate
                              ? () async {
                                  final images = await ImagePicker().pickMultiImage();
                                  if (images.isNotEmpty && context.mounted) {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (_) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider.value(value: context.read<PublishCubit>()),
                                          BlocProvider(
                                            lazy: false,
                                            create: (context) => UploadCubit(sl())..uploadImages(images),
                                          ),
                                        ],
                                        child: const UploadDialog(),
                                      ),
                                    );
                                  }
                                }
                              : null,
                          onRemoveImage: (i) {
                            if (!isCreate) return;
                            final images = _ad.images;
                            images.removeAt(i);
                            _ad = _ad.copyWith(images: images);
                            setState(() {});
                          },
                          validator: (value) => value?.isEmpty ?? true ? l10n.imagesRequired : null,
                          onSave: (value) => _ad = _ad.copyWith(images: value),
                        ),
                        SizedBox(height: 24.w),
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(l10n.details, style: Theme.of(context).textTheme.titleLarge),
                            if (!isCreate)
                              IconButton(
                                onPressed: () {
                                  context.read<PublishCubit>().deleteRequest(widget.idOfCurrentPosting);
                                },
                                icon: const Icon(Icons.delete),
                                color: Colors.red,
                              ),
                          ],
                        ),
                        SizedBox(height: 16.w),
                        _buildMainDetailsForm(l10n, isRtl, state.extra),
                        SizedBox(height: 24.w),
                        _buildSpecsSection(l10n, isRtl),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildMainDetailsForm(AppLocalizations l10n, bool isRtl, Extra extra) {
    return Column(
      spacing: 16,
      crossAxisAlignment: .start,
      children: [
        _buildCategorySelector(l10n, isRtl),

        _buildTextFormField(
          label: '${l10n.price}  \$\$\$',
          initialValue: _ad.price == 0.0 ? '' : _ad.price.toString(),
          formatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          validator: (val) => double.tryParse(val!) == null ? l10n.invalidPrice : null,
          onSave: (val) => _ad = _ad.copyWith(price: double.parse(val!)),
          maxLength: 6,
        ),

        DropdownButtonFormField(
          initialValue: _ad.cityId,
          validator: (value) => value == null ? l10n.selectCity : null,
          decoration: InputDecoration(labelText: l10n.selectCity, border: const OutlineInputBorder()),
          items: extra.cities
              .map((e) => DropdownMenuItem(value: e.id, child: Text((isRtl ? e.arabicName : e.englishName) ?? '')))
              .toList(),
          onChanged: (value) {
            setState(() => _ad = _ad.copyWith(cityId: value));
          },
          onSaved: (val) => _ad = _ad.copyWith(cityId: val),
        ),

        DropdownButtonFormField(
          key: const ValueKey('manufacturer'),
          initialValue: _ad.manufacturerId,
          validator: (value) => value == null ? l10n.manufacturer : null,
          decoration: InputDecoration(labelText: l10n.manufacturer, border: const OutlineInputBorder()),
          items: extra.manufacturers
              .where((e) => e.categories.contains(_ad.category) || _ad.category == Category.notSpecified)
              .map((e) => DropdownMenuItem(value: e.id, child: Text(e.name)))
              .toList(),
          onChanged: isCreate ? (int? value) => setState(() => _ad = _ad.copyWith(manufacturerId: value)) : null,
        ),

        DropdownButtonFormField(
          key: const ValueKey('modelId'),
          initialValue: _ad.modelId,
          validator: (value) => value == null ? l10n.selectModel : null,
          decoration: InputDecoration(labelText: l10n.selectModel, border: const OutlineInputBorder()),
          items: extra.models
              // .where((m) => m.manufacturerId == (_ad.manufacturerId ?? m.manufacturerId))
              .where((m) => m.manufacturerId == _ad.manufacturerId)
              .map((e) => DropdownMenuItem(value: e.id, child: Text(e.name.split(' / ').last)))
              .toList(),

          onChanged: isCreate ? (int? value) => setState(() => _ad = _ad.copyWith(modelId: value)) : null,
        ),

        TextFormField(
          decoration: InputDecoration(labelText: l10n.description, border: const OutlineInputBorder()),
          minLines: 1,
          maxLines: 5,
          initialValue: _ad.description,
          onSaved: (val) => _ad = _ad.copyWith(description: val),
        ),

        _buildTextFormField(
          label: l10n.manufactureYear,
          initialValue: _ad.manufactureYear.toString(),
          keyboardType: TextInputType.number,
          formatters: [FilteringTextInputFormatter.digitsOnly],
          onSave: (val) => _ad = _ad.copyWith(manufactureYear: int.tryParse(val ?? '0')),
        ),

        _buildTextFormField(
          label: l10n.color,
          initialValue: _ad.color,
          onSave: (val) => _ad = _ad.copyWith(color: val),
        ),

        _buildTextFormField(
          label: l10n.usedKilometers,
          initialValue: _ad.usedKilometers == 0.0 ? '' : _ad.usedKilometers.toString(),
          keyboardType: TextInputType.number,
          formatters: [FilteringTextInputFormatter.digitsOnly],
          onSave: (val) => _ad = _ad.copyWith(usedKilometers: double.tryParse(val ?? '0')),
        ),

        _buildDropdown<FuelType>(
          label: l10n.fuelType,
          selectedValue: _ad.fuelType,
          items: FuelType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(fuelType: v!)),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),

        _buildSwitch(l10n.used, _ad.isUsed, (val) {
          print(_ad.isUsed);
          setState(() => _ad.isUsed = val);
          // print('-----------------------------------------');
          print(_ad.isUsed);
          print('--------------------$val---------------------');
        }),
        _buildSwitch(l10n.installment, _ad.installment, (val) {
          print(_ad.installment);

          setState(() => _ad.installment = val);
          // print('-----------------------------------------');
          print(_ad.installment);
          print('--------------------$val---------------------');
        }),
      ],
    );
  }

  // --- Category and Specs --- //
  Widget _buildCategorySelector(AppLocalizations l10n, bool isRtl) {
    return _buildDropdown<Category>(
      label: l10n.category,
      selectedValue: _ad.category,
      items: Category.values,
      validator: (val) => val == null || val == Category.notSpecified ? l10n.selectCategory : null,
      onChanged: isCreate
          ? (val) {
              if (val == null) return;
              setState(() {
                _ad = _ad.copyWith(category: val, removeManufacturerId: true, removeModelId: true);
                switch (val) {
                  case Category.passenger:
                    _ad = _ad.copyWith(carSpecs: CarSpecs.noSpecs(), removeMotorSpecs: true, removeTruckSpecs: true);
                    break;
                  case Category.motorcycles:
                    _ad = _ad.copyWith(removeCarSpecs: true, motorSpecs: MotorSpecs.noSpecs(), removeTruckSpecs: true);
                    break;
                  case Category.trucks:
                    _ad = _ad.copyWith(removeCarSpecs: true, removeMotorSpecs: true, truckSpecs: TruckSpecs.noSpecs());
                    break;
                  default:
                    _ad = _ad.copyWith(removeCarSpecs: true, removeMotorSpecs: true, removeTruckSpecs: true);
                }
              });
            }
          : null,
      itemText: (val) => isRtl ? val.ar : val.en,
    );
  }

  Widget _buildSpecsSection(AppLocalizations l10n, bool isRtl) {
    switch (_ad.category) {
      case Category.passenger:
        // if (_ad.carSpecs == null) return const SizedBox.shrink();
        return _buildCarSpecsForm(l10n, isRtl);
      case Category.motorcycles:
        // if (_ad.motorSpecs == null) return const SizedBox.shrink();
        return _buildMotorSpecsForm(l10n, isRtl);
      case Category.trucks:
        // if (_ad.truckSpecs == null) return const SizedBox.shrink();
        return _buildTruckSpecsForm(l10n, isRtl);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildCarSpecsForm(AppLocalizations l10n, bool isRtl) {
    final carSpecs = _ad.carSpecs!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Text(l10n.carSpecifications, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        _buildDropdown<Transmission>(
          label: l10n.transmission,
          selectedValue: carSpecs.transmission,
          items: Transmission.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(transmission: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildDropdown<RegistrationType>(
          label: l10n.registrationType,
          selectedValue: carSpecs.registrationType,
          items: RegistrationType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(registrationType: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildDropdown<CarBodyType>(
          label: l10n.carBodyType,
          selectedValue: carSpecs.carBodyType,
          items: CarBodyType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(carBodyType: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildDropdown<DriveSystem>(
          label: l10n.driveSystem,
          selectedValue: carSpecs.driveSystem,
          items: DriveSystem.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(driveSystem: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildDropdown<UsageType>(
          label: l10n.usageType,
          selectedValue: carSpecs.usageType,
          items: UsageType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(usageType: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildTextFormField(
          label: l10n.seatsCount,
          initialValue: carSpecs.seatsCount.toString(),
          keyboardType: TextInputType.number,
          formatters: [FilteringTextInputFormatter.digitsOnly],
          onSave: (v) => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(seatsCount: int.tryParse(v!))),
        ),
        const SizedBox(height: 16),
        _buildTextFormField(
          label: l10n.doorsCount,
          initialValue: carSpecs.doorsCount.toString(),
          keyboardType: TextInputType.number,
          formatters: [FilteringTextInputFormatter.digitsOnly],
          onSave: (v) => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(doorsCount: int.tryParse(v!))),
        ),
        const SizedBox(height: 16),
        _buildSwitch(l10n.isModified, carSpecs.isModified, (val) {
          print(_ad.carSpecs?.isModified);
          setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(isModified: val)));

          // print('-----------------------------------------');
          print('_ad.carSpecs?.isModified ${_ad.carSpecs?.isModified}');
          print('--------------------$val---------------------');
        }),
        if (carSpecs.isModified)
          _buildTextFormField(
            label: l10n.modificationDescription,
            initialValue: carSpecs.modificationDescription,
            onSave: (v) => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(modificationDescription: v)),
          ),
      ],
    );
  }

  Widget _buildMotorSpecsForm(AppLocalizations l10n, bool isRtl) {
    final motorSpecs = _ad.motorSpecs!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Text(l10n.motorcycleSpecifications, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        _buildDropdown<MotorBodyType>(
          label: l10n.motorBodyType,
          selectedValue: motorSpecs.motorBodyType,
          items: MotorBodyType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(motorSpecs: motorSpecs.copyWith(motorBodyType: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildDropdown<MotorTransmission>(
          label: l10n.motorTransmission,
          selectedValue: motorSpecs.motorTransmission,
          items: MotorTransmission.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(motorSpecs: motorSpecs.copyWith(motorTransmission: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildSwitch(
          l10n.isRegistered,
          motorSpecs.isRegistered,
          (val) => setState(() => _ad = _ad.copyWith(motorSpecs: motorSpecs.copyWith(isRegistered: val))),
        ),
        _buildSwitch(
          l10n.isModified,
          motorSpecs.isModified,
          (val) => setState(() => _ad = _ad.copyWith(motorSpecs: motorSpecs.copyWith(isModified: val))),
        ),
        if (motorSpecs.isModified)
          _buildTextFormField(
            label: l10n.modificationDescription,
            initialValue: motorSpecs.modDescription,
            onSave: (v) => _ad = _ad.copyWith(motorSpecs: motorSpecs.copyWith(modDescription: v)),
          ),
      ],
    );
  }

  Widget _buildTruckSpecsForm(AppLocalizations l10n, bool isRtl) {
    final truckSpecs = _ad.truckSpecs!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Text(l10n.truckSpecifications, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        _buildDropdown<TrucksUsageType>(
          label: l10n.trucksUsageType,
          selectedValue: truckSpecs.trucksUsageType,
          items: TrucksUsageType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(truckSpecs: truckSpecs.copyWith(trucksUsageType: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildDropdown<TruckBodyType>(
          label: l10n.truckBodyType,
          selectedValue: truckSpecs.truckBodyType,
          items: TruckBodyType.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(truckSpecs: truckSpecs.copyWith(truckBodyType: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
        const SizedBox(height: 16),
        _buildTextFormField(
          label: l10n.axisCount,
          initialValue: truckSpecs.axisCount.toString(),
          keyboardType: TextInputType.number,
          formatters: [FilteringTextInputFormatter.digitsOnly],
          onSave: (v) => _ad = _ad.copyWith(truckSpecs: truckSpecs.copyWith(axisCount: int.tryParse(v!))),
        ),
        const SizedBox(height: 16),
        _buildTextFormField(
          label: l10n.backstorageLength,
          initialValue: truckSpecs.backstorageLength.toString(),
          keyboardType: TextInputType.number,
          onSave: (v) => _ad = _ad.copyWith(truckSpecs: truckSpecs.copyWith(backstorageLength: double.tryParse(v!))),
        ),
        const SizedBox(height: 16),
        _buildTextFormField(
          label: l10n.backstorageHeight,
          initialValue: truckSpecs.backstorageHeight.toString(),
          keyboardType: TextInputType.number,
          onSave: (v) => _ad = _ad.copyWith(truckSpecs: truckSpecs.copyWith(backstorageHeight: double.tryParse(v!))),
        ),
      ],
    );
  }

  // --- Generic Form Field Widgets (Updated with initialValue and onSave) --- //
  Widget _buildTextFormField({
    required String label,
    String? initialValue,
    TextInputType? keyboardType,
    List<TextInputFormatter>? formatters,
    void Function(String?)? onSave,
    String? Function(String?)? validator,
    int? maxLength,
  }) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      keyboardType: keyboardType,
      inputFormatters: formatters,
      onSaved: onSave,
      validator: validator,
      maxLength: maxLength,
      buildCounter: (context, {required currentLength, required isFocused, required maxLength}) => const SizedBox(),
    );
  }

  Widget _buildSwitch(String title, bool value, void Function(bool) onChanged) {
    // return CheckboxListTile(title: Text(title), value: value, onChanged: (val) => onChanged(val ?? false));
    // return SwitchListTile(title: Text(title), value: value, onChanged: onChanged, contentPadding: EdgeInsets.zero);
    return ListTile(
      title: Text(title),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }

  Widget _buildDropdown<T extends Enum>({
    required String label,
    required T? selectedValue,
    required List<T> items,
    required void Function(T?)? onChanged,
    required String Function(T) itemText,
    String? Function(T?)? validator,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: selectedValue,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      validator: validator,
      items: items.map((T item) {
        return DropdownMenuItem<T>(value: item, child: Text(itemText(item)));
      }).toList(),
      onChanged: onChanged,
    );
  }
}
