import 'dart:io';

import 'package:bazaar963/app/domain/entities/ads/car_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/motor_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/truck_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/publish/blocs/publish_cubit.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  late VehicleFull _ad;
  final List<XFile> _vehicleImages = [];
  late bool isCreate;

  @override
  void initState() {
    super.initState();
    _ad = VehicleFull.empty();
    // TODO: If idOfCurrentPosting is not null, fetch the ad from your data source and populate _ad with the fetched data.
    isCreate = widget.idOfCurrentPosting == '0';
    if (!isCreate) {
      context.read<PublishCubit>().getRequestDetails(widget.idOfCurrentPosting);
    }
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
              icon: Icon(Icons.close),
              title: Text(l10n.unexpectedError),
              content: Text(
                state.failure?.when(
                      noMoreContent: () => l10n.noMoreContent,
                      noInternetConnection: () => l10n.noInternetConnection,
                      serverError: () => l10n.serverError,
                      unexpectedError: () => l10n.unexpectedError,
                    ) ??
                    '',
              ),
            ),
          );
        }
      },
      builder: (context, state) {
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
                      // TODO: Handle form submission with the _ad object and _vehicleImages paths
                      context.read<PublishCubit>().addRequest(_ad);
                    }
                  },
                ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPhotoSelection(),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(l10n.details, style: Theme.of(context).textTheme.titleLarge),
                      if (!isCreate)
                        IconButton(
                          onPressed: () {
                            context.read<PublishCubit>().deleteRequest(widget.idOfCurrentPosting);
                          },
                          icon: Icon(Icons.delete),
                          color: Colors.red,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildMainDetailsForm(l10n, isRtl),
                  const SizedBox(height: 24),
                  _buildSpecsSection(l10n, isRtl),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // --- Photo Section --- //
  Widget _buildPhotoSelection() {
    return SizedBox(
      height: 100,
      child: ReorderableListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _vehicleImages.length + 1,
        buildDefaultDragHandles: false, //  We'll use our own handles,
        itemBuilder: (context, index) {
          if (index == _vehicleImages.length) {
            // This is the 'Add Photo' button. It should not be reorderable.
            return Container(key: const ValueKey('add_photo_button'), child: _buildAddPhotoButton());
          }

          // These are the image previews.
          return ReorderableDelayedDragStartListener(
            key: ValueKey(_vehicleImages[index].path),
            index: index,
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(image: FileImage(File(_vehicleImages[index].path)), fit: BoxFit.cover),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      _vehicleImages.removeAt(index);
                    });
                  },
                ),
              ],
            ),
          );
        },
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > _vehicleImages.length) {
              newIndex = _vehicleImages.length;
            }
            if (oldIndex < newIndex) {
              newIndex -= 1;
            }
            final item = _vehicleImages.removeAt(oldIndex);
            _vehicleImages.insert(newIndex, item);
          });
        },
      ),
    );
  }

  Widget _buildAddPhotoButton() {
    return InkWell(
      onTap: () async {
        final images = await ImagePicker().pickMultiImage();
        if (images.isNotEmpty) {
          setState(() {
            _vehicleImages.addAll(images);
          });
        }
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 2, color: Theme.of(context).primaryColor),
        ),
        child: Center(child: Icon(Icons.add_a_photo, size: 40, color: Theme.of(context).primaryColor)),
      ),
    );
  }

  // --- Main Details --- //
  Widget _buildMainDetailsForm(AppLocalizations l10n, bool isRtl) {
    return Column(
      spacing: 16,
      crossAxisAlignment: .start,
      children: [
        _buildCategorySelector(l10n, isRtl),

        _buildTextFormField(
          label: l10n.priceRange,
          initialValue: _ad.price == 0.0 ? '' : _ad.price.toString(),
          keyboardType: TextInputType.number,
          onSave: (val) => _ad = _ad.copyWith(price: double.tryParse(val ?? '0')),
        ),

        _buildTextFormField(
          label: l10n.manufacturer,
          initialValue: _ad.manufacturer?.name,
          // TODO: This should be a dropdown or a search to select a Manufacturer object.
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

        _buildDropdown<Availability>(
          label: l10n.availability,
          selectedValue: _ad.availability,
          items: Availability.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(availability: v!)),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),

        _buildDropdown<RentDuration>(
          label: l10n.rentDuration,
          selectedValue: _ad.rentDuration,
          items: RentDuration.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(rentDuration: v!)),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),

        _buildSwitch(l10n.used, _ad.isUsed, (val) => setState(() => _ad = _ad.copyWith(isUsed: val))),
        _buildSwitch(l10n.installment, _ad.installment, (val) => setState(() => _ad = _ad.copyWith(installment: val))),
      ],
    );
  }

  // --- Category and Specs --- //
  Widget _buildCategorySelector(AppLocalizations l10n, bool isRtl) {
    return _buildDropdown<Category>(
      label: l10n.category,
      selectedValue: _ad.category,
      items: Category.values.where((c) => c != Category.notSpecified).toList(),
      onChanged: (val) {
        if (val == null) return;
        setState(() {
          _ad = _ad.copyWith(category: val, carSpecs: null, motorSpecs: null, truckSpecs: null);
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
          }
        });
      },
      itemText: (val) => isRtl ? val.ar : val.en,
    );
  }

  Widget _buildSpecsSection(AppLocalizations l10n, bool isRtl) {
    switch (_ad.category) {
      case Category.passenger:
        if (_ad.carSpecs == null) return const SizedBox.shrink();
        return _buildCarSpecsForm(l10n, isRtl);
      case Category.motorcycles:
        if (_ad.motorSpecs == null) return const SizedBox.shrink();
        return _buildMotorSpecsForm(l10n, isRtl);
      case Category.trucks:
        if (_ad.truckSpecs == null) return const SizedBox.shrink();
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
        _buildSwitch(
          l10n.isModified,
          carSpecs.isModified,
          (val) => setState(() => _ad = _ad.copyWith(carSpecs: carSpecs.copyWith(isModified: val))),
        ),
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
        _buildDropdown<Suspension>(
          label: l10n.suspension,
          selectedValue: motorSpecs.suspension,
          items: Suspension.values,
          onChanged: (v) => setState(() => _ad = _ad.copyWith(motorSpecs: motorSpecs.copyWith(suspension: v))),
          itemText: (v) => isRtl ? v.ar : v.en,
        ),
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
  }) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      keyboardType: keyboardType,
      inputFormatters: formatters,
      onSaved: onSave,
      validator: validator,
    );
  }

  Widget _buildSwitch(String title, bool value, void Function(bool) onChanged) {
    return SwitchListTile(title: Text(title), value: value, onChanged: onChanged, contentPadding: EdgeInsets.zero);
  }

  Widget _buildDropdown<T extends Enum>({
    required String label,
    required T selectedValue,
    required List<T> items,
    required void Function(T?)? onChanged,
    required String Function(T) itemText,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: selectedValue,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      items: items.map((T item) {
        return DropdownMenuItem<T>(value: item, child: Text(itemText(item)));
      }).toList(),
      onChanged: onChanged,
    );
  }
}
