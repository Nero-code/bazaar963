import 'package:bazaar963/app/domain/entities/vehicles/car_specs.dart';
import 'package:bazaar963/app/domain/entities/vehicles/city.dart';
import 'package:bazaar963/app/domain/entities/vehicles/filter.dart';
import 'package:bazaar963/app/domain/entities/vehicles/manufacturer.dart';
import 'package:bazaar963/app/domain/entities/vehicles/motor_specs.dart';
import 'package:bazaar963/app/domain/entities/vehicles/truck_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:bazaar963/app/presentation/home/widgets/ad_widget.dart';
import 'package:bazaar963/app/presentation/search/widgets/price_range_filter.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.filter});

  final Filter? filter;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  late Filter _filter;
  final spacing = 10.0;

  // Dummy data for cities and manufacturers
  final List<City> _cities = [
    const City(id: 1, arabicName: 'دمشق', englishName: 'Damascus'),
    const City(id: 2, arabicName: 'حلب', englishName: 'Aleppo'),
  ];
  final List<Manufacturer> _manufacturers = [
    const Manufacturer(id: 1, name: 'BMW', category: Category.passenger),
    const Manufacturer(id: 2, name: 'Mercedes', category: Category.passenger),
    const Manufacturer(id: 3, name: 'Harley Davidson', category: Category.motorcycles),
    const Manufacturer(id: 4, name: 'Volvo', category: Category.trucks),
  ];

  @override
  void initState() {
    super.initState();
    _filter = widget.filter ?? const Filter();
    _searchController.text = _filter.searchQuery ?? '';
  }

  void _updateFilter(Filter newFilter) {
    setState(() {
      _filter = newFilter;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
              );
            },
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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 43 / 50, // 81.99%
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
          ),
          itemBuilder: (context, index) {
            return AdWidget(onTap: () {});
          },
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
                _buildUsedFilter(setState),
                _buildFuelTypeFilter(rtl, setState),
                PriceRangeFilter(
                  l10n: l10n,
                  initialPriceRange: _filter.priceRange ?? (0, 1000000),
                  onPriceRangeChanged: (newRange) {
                    _filter = _filter.copyWith(priceRange: newRange);
                  },
                ),
                _buildAvailabilityFilter(rtl, setState),
                _buildUsedKilometersFilter(setState),
                if (_filter.category == Category.passenger) _buildCarSpecsFilters(rtl, setState),
                if (_filter.category == Category.trucks) _buildTruckSpecsFilters(rtl, setState),
                if (_filter.category == Category.motorcycles) _buildMotorSpecsFilters(rtl, setState),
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
                      Navigator.of(context).pop();
                      _updateFilter(_filter);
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
          _filter = _filter.copyWith(
            category: value,
            carSpecs: CarSpecs.noSpecs(),
            motorSpecs: MotorSpecs.noSpecs(),
            truckSpecs: TruckSpecs.noSpecs(),
          );
        });
      },
    );
  }

  Widget _buildCityFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<City>(
      initialValue: _filter.city,
      decoration: InputDecoration(labelText: l10n.city),
      items: _cities.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.arabicName! : e.englishName!))).toList(),
      onChanged: (value) {
        setState(() {
          _filter = _filter.copyWith(city: value);
        });
      },
    );
  }

  Widget _buildManufacturerFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<Manufacturer>(
      initialValue: _filter.manufacturer,
      decoration: InputDecoration(labelText: l10n.manufacturer),
      items: _manufacturers
          .where(
            (m) => _filter.category == null || m.category == _filter.category || m.category == Category.notSpecified,
          )
          .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
          .toList(),
      onChanged: (value) {
        setState(() {
          _filter = _filter.copyWith(manufacturer: value);
        });
      },
    );
  }

  Widget _buildUsedFilter(StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return SwitchListTile(
      title: Text(l10n.used),
      value: _filter.isUsed ?? false,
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

  Widget _buildAvailabilityFilter(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<Availability>(
      initialValue: _filter.availability,
      decoration: InputDecoration(labelText: l10n.availability),
      items: Availability.values.map((e) => DropdownMenuItem(value: e, child: Text(rtl ? e.ar : e.en))).toList(),
      onChanged: (value) {
        setState(() {
          _filter = _filter.copyWith(availability: value);
        });
      },
    );
  }

  Widget _buildUsedKilometersFilter(StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      initialValue: _filter.usedKilometers?.toString(),
      decoration: InputDecoration(labelText: l10n.usedKilometers),
      keyboardType: TextInputType.number,
      onChanged: (value) {
        _updateFilter(_filter.copyWith(usedKilometers: double.tryParse(value)));
      },
    );
  }

  Widget _buildCarSpecsFilters(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    CarSpecs carSpecs = _filter.carSpecs ?? CarSpecs.noSpecs();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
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
        SwitchListTile(
          title: Text(l10n.isModified),
          value: carSpecs.isModified,
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(isModified: value));
            });
          },
        ),
        if (carSpecs.isModified)
          TextFormField(
            initialValue: carSpecs.modificationDescription,
            decoration: InputDecoration(labelText: l10n.modificationDescription),
            onChanged: (value) {
              _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(modificationDescription: value));
            },
          ),
        TextFormField(
          initialValue: carSpecs.seatsCount.toString(),
          decoration: InputDecoration(labelText: l10n.seatsCount),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            _filter = _filter.copyWith(carSpecs: carSpecs.copyWith(seatsCount: int.tryParse(value)));
          },
        ),
        TextFormField(
          initialValue: carSpecs.doorsCount.toString(),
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

  Widget _buildMotorSpecsFilters(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    MotorSpecs motorSpecs = _filter.motorSpecs ?? MotorSpecs.noSpecs();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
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
        SwitchListTile(
          title: Text(l10n.isRegistered),
          value: motorSpecs.isRegistered,
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(isRegistered: value));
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
        SwitchListTile(
          title: Text(l10n.isModified),
          value: motorSpecs.isModified,
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(isModified: value));
            });
          },
        ),
        if (motorSpecs.isModified)
          TextFormField(
            initialValue: motorSpecs.modDescription,
            decoration: InputDecoration(labelText: l10n.modificationDescription),
            onChanged: (value) {
              _filter = _filter.copyWith(motorSpecs: motorSpecs.copyWith(modDescription: value));
            },
          ),
      ],
    );
  }

  Widget _buildTruckSpecsFilters(bool rtl, StateSetter setState) {
    final l10n = AppLocalizations.of(context)!;
    TruckSpecs truckSpecs = _filter.truckSpecs ?? TruckSpecs.noSpecs();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        Text(l10n.truckSpecifications, style: Theme.of(context).textTheme.titleMedium),
        TextFormField(
          initialValue: truckSpecs.axisCount.toString(),
          decoration: InputDecoration(labelText: l10n.axisCount),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(truckSpecs: truckSpecs.copyWith(axisCount: int.tryParse(value)));
            });
          },
        ),
        TextFormField(
          initialValue: truckSpecs.backstorageLength.toString(),
          decoration: InputDecoration(labelText: l10n.backstorageLength),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(truckSpecs: truckSpecs.copyWith(backstorageLength: double.tryParse(value)));
            });
          },
        ),
        TextFormField(
          initialValue: truckSpecs.backstorageHeight.toString(),
          decoration: InputDecoration(labelText: l10n.backstorageHeight),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            setState(() {
              _filter = _filter.copyWith(truckSpecs: truckSpecs.copyWith(backstorageHeight: double.tryParse(value)));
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
      ],
    );
  }
}
