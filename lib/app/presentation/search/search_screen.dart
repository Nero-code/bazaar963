import 'package:bazaar963/app/domain/entities/filters/car_specs_filter.dart';
import 'package:bazaar963/app/domain/entities/filters/filter.dart';
import 'package:bazaar963/app/domain/entities/filters/motor_specs_filter.dart';
import 'package:bazaar963/app/domain/entities/filters/truck_specs_filter.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/blocs/ads/ads_bloc.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/app/presentation/search/blocs/filters/filters_cubit.dart';
import 'package:bazaar963/app/presentation/search/widgets/price_range_filter.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.filter});

  final Filter? filter;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _scrollController = ScrollController(); // Controller for the main scroll view
  final _searchController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late Filter _filter;
  final spacing = 10.0.w;
  final specsSpacing = 10.0.w;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _filter = widget.filter ?? const Filter();
    _searchController.text = _filter.searchQuery ?? '';
    context.read<AdsBloc>().add(AdsEvent.loadFirstPage(searchMode: true, filter: _filter));
  }

  void _updateFilter(Filter newFilter) {
    setState(() {
      _filter = newFilter;
    });
  }

  bool canRequest = true;

  @override
  void dispose() {
    // Dispose both controllers and the timer
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  void _onScroll() {
    // Check if the user is at the end of the scroll view
    if (_scrollController.position.atEdge) {
      // The `atEdge` is true at both top and bottom, so we check pixels > 0
      // to only trigger at the bottom.
      if (_scrollController.position.pixels != 0) {
        final adsBloc = context.read<AdsBloc>();
        // Check if the blocs is not already loading to prevent duplicate requests
        final hasNotReachedMax =
            adsBloc.state.failure?.maybeWhen(noMoreContent: () => false, orElse: () => true) ?? true;
        if (hasNotReachedMax && adsBloc.state.status != AdsStatus.loading && canRequest) {
          adsBloc.add(AdsEvent.loadMorePages(page: adsBloc.state.currentPage + 1, searchMode: true));
          canRequest = false;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return PopScope(
      onPopInvokedWithResult: (didPop, result) => context.read<AdsBloc>().add(const AdsEvent.loadFirstPage()),
      child: Form(
        key: _formKey,
        child: BlocProvider(
          lazy: false,
          create: (context) => FiltersCubit(sl())..getExtras(),
          child: Scaffold(
            appBar: AppBar(
              actions: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                  ),
                ),
              ],
            ),
            endDrawer: Drawer(
              child: StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
                  return _buildFilterDrawer(rtl, setState);
                },
              ),
            ),
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: spacing),
                    child: Row(
                      children: Category.values.map((category) {
                        final selected = _filter.category == category;
                        return Padding(
                          padding: EdgeInsetsDirectional.only(end: 8.w),
                          child: ChoiceChip(
                            label: Text(rtl ? category.ar : category.en),
                            selected: selected,
                            onSelected: (bool selected) {
                              if (selected) {
                                setState(() {
                                  _filter = Filter(category: category);
                                  context.read<AdsBloc>().add(
                                    AdsEvent.loadFirstPage(searchMode: true, filter: _filter),
                                  );
                                });
                              }
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                if (_filter.category == Category.passenger)
                  DropdownButtonFormField<CarBodyType>(
                    initialValue: _filter.carSpecs?.carBodyType,
                    decoration: InputDecoration(labelText: l10n.carBodyType),
                    items: CarBodyType.values
                        .map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _filter = _filter.copyWith(carSpecs: CarSpecsFilter(carBodyType: value));
                        context.read<AdsBloc>().add(AdsEvent.loadFirstPage(searchMode: true, filter: _filter));
                      });
                    },
                  ),
                if (_filter.category == Category.motorcycles)
                  DropdownButtonFormField<MotorBodyType>(
                    initialValue: _filter.motorSpecs?.motorBodyType,
                    decoration: InputDecoration(labelText: l10n.motorBodyType),
                    items: MotorBodyType.values
                        .map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _filter = _filter.copyWith(motorSpecs: MotorSpecsFilter(motorBodyType: value));
                        context.read<AdsBloc>().add(AdsEvent.loadFirstPage(searchMode: true, filter: _filter));
                      });
                    },
                  ),
                if (_filter.category == Category.trucks)
                  DropdownButtonFormField<TruckBodyType>(
                    initialValue: _filter.truckSpecs?.truckBodyType,
                    decoration: InputDecoration(labelText: l10n.truckBodyType),
                    items: TruckBodyType.values
                        .map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _filter = _filter.copyWith(truckSpecs: TruckSpecsFilter(truckBodyType: value));
                        context.read<AdsBloc>().add(AdsEvent.loadFirstPage(searchMode: true, filter: _filter));
                      });
                    },
                  ),
                Expanded(
                  child: BlocBuilder<AdsBloc, AdsState>(
                    builder: (context, state) {
                      final ads = state.ads;
                      if (state.status == AdsStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state.status == AdsStatus.failure) {
                        return Center(
                          child: Text(
                            state.failure?.when(
                                  noInternetConnection: () => l10n.noInternetConnection,
                                  unexpectedError: () => l10n.unexpectedError,
                                  noMoreContent: () => state.ads.isEmpty ? l10n.emptyList : l10n.noMoreContent,
                                  serverError: () => l10n.serverError,
                                ) ??
                                l10n.unexpectedError,
                          ),
                        );
                      }
                      if (ads.isEmpty) {
                        return Center(child: Text(l10n.noAdsFound));
                      }
                      return CustomScrollView(
                        controller: _scrollController,
                        slivers: [
                          SliverPadding(
                            // padding: EdgeInsets.symmetric(horizontal: spacing),
                            padding: EdgeInsets.all(spacing),
                            sliver: SliverGrid(
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 3 / 4, // 81.99%
                                mainAxisSpacing: spacing,
                                crossAxisSpacing: spacing,
                              ),
                              delegate: SliverChildBuilderDelegate((context, index) {
                                return AdWidget(
                                  ad: state.ads[index],
                                  isFav: state.favIds.contains(state.ads[index].id.toString()),
                                );
                              }, childCount: ads.length),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterDrawer(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: l10n.search,
                    border: const UnderlineInputBorder(),
                    prefixIcon: const Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    _updateFilter(_filter.copyWith(searchQuery: value));
                  },
                ),
                _buildCategoryFilter(rtl, setState),
                _buildCityFilter(rtl, setState),
                _buildManufacturerFilter(rtl, setState),
                _buildModelFilter(rtl, setState),
                _buildUsedFilter(setState, l10n),
                _buildFuelTypeFilter(rtl, setState),
                SizedBox(height: spacing),
                PriceRangeFilter(
                  l10n: l10n,
                  initialValue: _filter.priceRange,
                  onSaved: (newValue) {
                    print('-----------------------------');
                    print('on Saved Price Filter');
                    print('-----------------------------');
                    _updateFilter(_filter.copyWith(priceRange: newValue));
                  },
                ),
                _buildUsedKilometersFilter(setState),
                if (_filter.category == Category.passenger) _buildCarSpecsFilters(rtl, setState, l10n),
                if (_filter.category == Category.trucks) _buildTruckSpecsFilters(rtl, setState, l10n),
                if (_filter.category == Category.motorcycles) _buildMotorSpecsFilters(rtl, setState, l10n),
                const SizedBox(height: 150),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _filter = const Filter();
                        _searchController.clear();
                      });
                    },
                    child: Text(l10n.reset),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      _formKey.currentState!.save();
                      Navigator.of(context).pop();
                      context.read<AdsBloc>().add(AdsEvent.loadFirstPage(filter: _filter, searchMode: true));
                    },
                    child: Text(l10n.apply),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<Category>(
      initialValue: _filter.category,
      decoration: InputDecoration(labelText: l10n.category),
      items: Category.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
      onChanged: (value) {
        setState(() {
          // _filter = _filter.copyWith(category: value, carSpecs: null, motorSpecs: null, truckSpecs: null);
          _filter = Filter(category: value);
        });
      },
    );
  }

  Widget _buildCityFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, state) {
        return DropdownButtonFormField<int>(
          initialValue: _filter.cityId,
          decoration: InputDecoration(labelText: l10n.city),
          items: state.extra.cities
              .map((e) => DropdownMenuItem(value: e.id, child: Text(rtl ? e.arabicName! : e.englishName!)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(cityId: value);
            });
          },
        );
      },
    );
  }

  Widget _buildManufacturerFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, state) {
        return DropdownButtonFormField<int>(
          initialValue: _filter.manufacturerId,
          decoration: InputDecoration(labelText: l10n.manufacturer),
          items: state.extra.manufacturers
              .where((m) => _filter.category == null || m.categories.contains(_filter.category))
              .map((e) => DropdownMenuItem(value: e.id, child: Text(e.name)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(manufacturerId: value);
            });
          },
        );
      },
    );
  }

  Widget _buildModelFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, state) {
        return DropdownButtonFormField<int>(
          initialValue: _filter.modelId,
          decoration: InputDecoration(labelText: l10n.selectModel),
          items: state.extra.models
              .where(
                (m) =>
                    _filter.category == null ||
                    ((_filter.category == null ? true : m.category == _filter.category) &&
                        (_filter.manufacturerId == null ? true : m.manufacturerId == _filter.manufacturerId)) ||
                    m.category == Category.notSpecified,
              )
              .map((e) => DropdownMenuItem(value: e.id, child: Text(e.name.split(' / ').last)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(manufacturerId: value);
            });
          },
        );
      },
    );
  }

  Widget _buildUsedFilter(StateSetter setState, AppLocalizations l10n) {
    return DropdownButtonFormField<bool?>(
      initialValue: _filter.isUsed,
      decoration: InputDecoration(labelText: l10n.used),
      items: [
        DropdownMenuItem(value: null, child: Text(l10n.notSpecified)),
        DropdownMenuItem(value: true, child: Text(l10n.used)),
        DropdownMenuItem(value: false, child: Text(l10n.newStatus)),
      ],
      onChanged: (value) {
        setState(() {
          _filter = _filter.copyWith(isUsed: value);
        });
      },
    );
  }

  Widget _buildFuelTypeFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<FuelType>(
      initialValue: _filter.fuelType,
      decoration: InputDecoration(labelText: l10n.fuelType),
      items: FuelType.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
      onChanged: (value) {
        setState(() {
          _filter = _filter.copyWith(fuelType: value);
        });
      },
    );
  }

  Widget _buildUsedKilometersFilter(StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      initialValue: _filter.usedKilometers?.toString(),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(labelText: l10n.usedKilometers),
      keyboardType: TextInputType.number,
      onChanged: (value) {
        _updateFilter(_filter.copyWith(usedKilometers: double.tryParse(value)));
      },
    );
  }

  Widget _buildCarSpecsFilters(bool rtl, StateSetter setState, AppLocalizations l10n) {
    CarSpecsFilter carSpecs = _filter.carSpecs ?? const CarSpecsFilter();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: specsSpacing),
        Text(l10n.carSpecifications, style: Theme.of(context).textTheme.titleMedium),
        DropdownButtonFormField<Transmission>(
          initialValue: carSpecs.transmission,
          decoration: InputDecoration(labelText: l10n.transmission),
          items: Transmission.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(transmission: value));
            });
          },
        ),
        DropdownButtonFormField<RegistrationType>(
          initialValue: carSpecs.registrationType,
          decoration: InputDecoration(labelText: l10n.registrationType),
          items: RegistrationType.values
              .map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(registrationType: value));
            });
          },
        ),
        DropdownButtonFormField<CarBodyType>(
          initialValue: carSpecs.carBodyType,
          decoration: InputDecoration(labelText: l10n.carBodyType),
          items: CarBodyType.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(carBodyType: value));
            });
          },
        ),
        DropdownButtonFormField<DriveSystem>(
          initialValue: carSpecs.driveSystem,
          decoration: InputDecoration(labelText: l10n.driveSystem),
          items: DriveSystem.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(driveSystem: value));
            });
          },
        ),
        DropdownButtonFormField<bool?>(
          initialValue: carSpecs.isModified,
          decoration: InputDecoration(labelText: l10n.isModified),
          items: [
            DropdownMenuItem(value: null, child: Text(l10n.notSpecified)),
            DropdownMenuItem(value: true, child: Text(l10n.modified)),
            DropdownMenuItem(value: false, child: Text(l10n.notModified)),
          ],
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(isModified: value));
            });
          },
        ),
        if (_filter.carSpecs?.isModified == true)
          TextFormField(
            initialValue: carSpecs.modificationDescription,
            decoration: InputDecoration(labelText: l10n.modificationDescription),
            onChanged: (value) {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(modificationDescription: value));
            },
          ),
        TextFormField(
          initialValue: carSpecs.seatsCount?.toString(),
          decoration: InputDecoration(labelText: l10n.seatsCount),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(seatsCount: int.tryParse(value)));
          },
        ),
        TextFormField(
          initialValue: carSpecs.doorsCount?.toString(),
          decoration: InputDecoration(labelText: l10n.doorsCount),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(doorsCount: int.tryParse(value)));
          },
        ),
        DropdownButtonFormField<UsageType>(
          initialValue: carSpecs.usageType,
          decoration: InputDecoration(labelText: l10n.usageType),
          items: UsageType.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(usageType: value));
            });
          },
        ),
      ],
    );
  }

  Widget _buildMotorSpecsFilters(bool rtl, StateSetter setState, AppLocalizations l10n) {
    MotorSpecsFilter motorSpecs = _filter.motorSpecs ?? const MotorSpecsFilter();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: specsSpacing),
        Text(l10n.motorcycleSpecifications, style: Theme.of(context).textTheme.titleMedium),
        DropdownButtonFormField<Suspension>(
          initialValue: motorSpecs.suspension,
          decoration: InputDecoration(labelText: l10n.suspension),
          items: Suspension.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(suspension: value));
            });
          },
        ),
        DropdownButtonFormField<MotorTransmission>(
          initialValue: motorSpecs.motorTransmission,
          decoration: InputDecoration(labelText: l10n.motorTransmission),
          items: MotorTransmission.values
              .map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(motorTransmission: value));
            });
          },
        ),
        DropdownButtonFormField<MotorBodyType>(
          initialValue: motorSpecs.motorBodyType,
          decoration: InputDecoration(labelText: l10n.motorBodyType),
          items: MotorBodyType.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(motorBodyType: value));
            });
          },
        ),
        TextFormField(
          initialValue: motorSpecs.color,
          decoration: InputDecoration(labelText: l10n.color),
          onChanged: (value) {
            _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(color: value));
          },
        ),
        DropdownButtonFormField<bool?>(
          initialValue: motorSpecs.isModified,
          decoration: InputDecoration(labelText: l10n.isModified),
          items: [
            DropdownMenuItem(value: null, child: Text(l10n.notSpecified)),
            DropdownMenuItem(value: true, child: Text(l10n.modified)),
            DropdownMenuItem(value: false, child: Text(l10n.notModified)),
          ],
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(isModified: value));
            });
          },
        ),
        if (_filter.motorSpecs?.isModified == true)
          TextFormField(
            initialValue: motorSpecs.modDescription,
            decoration: InputDecoration(labelText: l10n.modificationDescription),
            onChanged: (value) {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(modDescription: value));
            },
          ),
        DropdownButtonFormField<bool?>(
          initialValue: motorSpecs.isRegistered,
          decoration: InputDecoration(labelText: l10n.isRegistered),
          items: [
            DropdownMenuItem(value: null, child: Text(l10n.notSpecified)),
            DropdownMenuItem(value: true, child: Text(l10n.modified)),
            DropdownMenuItem(value: false, child: Text(l10n.notModified)),
          ],
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(isRegistered: value));
            });
          },
        ),
      ],
    );
  }

  Widget _buildTruckSpecsFilters(bool rtl, StateSetter setState, AppLocalizations l10n) {
    TruckSpecsFilter truckSpecs = _filter.truckSpecs ?? const TruckSpecsFilter();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: specsSpacing),
        Text(l10n.truckSpecifications, style: Theme.of(context).textTheme.titleMedium),
        DropdownButtonFormField<TruckBodyType>(
          initialValue: truckSpecs.truckBodyType,
          decoration: InputDecoration(labelText: l10n.truckBodyType),
          items: TruckBodyType.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(truckSpecs: truckSpecs.copyWith(truckBodyType: value));
            });
          },
        ),
        DropdownButtonFormField<TrucksUsageType>(
          initialValue: truckSpecs.trucksUsageType,
          decoration: InputDecoration(labelText: l10n.trucksUsageType),
          items: TrucksUsageType.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(truckSpecs: truckSpecs.copyWith(trucksUsageType: value));
            });
          },
        ),

        TextFormField(
          initialValue: _filter.truckSpecs?.axisCount.toString(),
          decoration: InputDecoration(labelText: l10n.axisCount),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _updateFilter(_filter.copyWith(truckSpecs: _filter.truckSpecs?.copyWith(axisCount: int.tryParse(value))));
          },
        ),
        TextFormField(
          initialValue: _filter.truckSpecs?.backstorageLength.toString(),
          decoration: InputDecoration(labelText: l10n.backstorageLength),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _updateFilter(
              _filter.copyWith(truckSpecs: _filter.truckSpecs?.copyWith(backstorageLength: double.tryParse(value))),
            );
          },
        ),
        TextFormField(
          initialValue: _filter.truckSpecs?.backstorageHeight.toString(),
          decoration: InputDecoration(labelText: l10n.backstorageHeight),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _updateFilter(
              _filter.copyWith(truckSpecs: _filter.truckSpecs?.copyWith(backstorageHeight: double.tryParse(value))),
            );
          },
        ),
      ],
    );
  }
}
