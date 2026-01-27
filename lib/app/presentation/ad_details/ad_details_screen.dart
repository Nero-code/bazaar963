import 'package:bazaar963/app/domain/entities/vehicles/vehicle_ad.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class AdDetailsScreen extends StatefulWidget {
  const AdDetailsScreen({super.key, required this.id});
  final String id;

  @override
  State<AdDetailsScreen> createState() => _AdDetailsScreenState();
}

class _AdDetailsScreenState extends State<AdDetailsScreen> {
  int _currentIndex = 0;
  final List<String> _images = ['images/logo.png', 'images/logo.png', 'images/logo.png'];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // Placeholder data - replace with actual data from your model
    final vehicleAd = VehicleAd.empty();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // AppBar that shows name of the vehicle,and a carousel of its images.
          SliverAppBar(
            expandedHeight: 300.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(vehicleAd.manufacturer?.name ?? 'Vehicle Name'),
              background: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 50.0, top: MediaQuery.paddingOf(context).top),
                    child: PageView.builder(
                      itemCount: _images.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return Image(image: AssetImage(_images[index]), fit: BoxFit.contain);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_images.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4.0),
                          height: 8.0,
                          width: _currentIndex == index ? 24.0 : 8.0,
                          decoration: BoxDecoration(
                            color: _currentIndex == index ? Colors.black : Colors.black54,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Body that is scrollable because content will be long.
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //  Main section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${intl.NumberFormat.decimalPattern().format(vehicleAd.price)}',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      IconButton(
                        icon: const Icon(Icons.favorite_border),
                        onPressed: () {
                          // Handle favorite button tap
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    spacing: 4,
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16),
                      Text((rtl ? vehicleAd.city?.arabicName : vehicleAd.city?.englishName) ?? 'Location'),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.share),
                        onPressed: () {
                          // Handle share button tap
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    spacing: 4,
                    children: [
                      Icon(Icons.date_range, size: 16),
                      Text(
                        formatPostDate(
                          l10n,
                          DateTime.now().difference(vehicleAd.postDate).inDays,
                        ), // Format date as needed
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const Divider(height: 32),

                  //  Contact section
                  Text(l10n.contactSeller, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      CircleAvatar(
                        // Placeholder for seller image
                        child: Icon(Icons.person),
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Seller Name', // Replace with actual seller name
                          ),
                          Text(
                            '+1234567890', // Replace with actual phone number
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Divider(height: 32),

                  //  Details section
                  Text(l10n.details, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  _buildDetailsTable(context, vehicleAd),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsTable(BuildContext context, VehicleAd ad) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Table(
      columnWidths: const {0: FlexColumnWidth(), 1: FlexColumnWidth()},
      border: TableBorder.all(borderRadius: BorderRadius.vertical(top: Radius.circular(false ? 15 : 0)), width: .1),
      children: [
        _buildTableRow(l10n.category, rtl ? ad.category.ar : ad.category.en, true, true),
        _buildTableRow(l10n.manufacturer, ad.manufacturer?.name ?? 'N/A', false),
        _buildTableRow(l10n.manufactureYear, ad.manufactureYear.toString(), true),
        _buildTableRow(l10n.condition, ad.isUsed ? l10n.used : l10n.newStatus, false),
        _buildTableRow(l10n.fuelType, rtl ? ad.fuelType.ar : ad.fuelType.en, true),
        _buildTableRow(l10n.installment, ad.installment ? l10n.yes : l10n.no, false),
        _buildTableRow(l10n.availability, rtl ? ad.availability.ar : ad.availability.en, true),
        _buildTableRow(l10n.rentDuration, rtl ? ad.rentDuration.ar : ad.rentDuration.en, false),
        _buildTableRow(l10n.usedKilometers, ad.usedKilometers.toStringAsFixed(0), true),
        _buildTableRow(l10n.color, ad.color, false),

        if (ad.carSpecs != null) ...[
          _buildSectionHeader(l10n.carSpecifications, true),
          _buildTableRow(l10n.transmission, rtl ? ad.carSpecs!.transmission.ar : ad.carSpecs!.transmission.en, false),
          _buildTableRow(
            l10n.registrationType,
            rtl ? ad.carSpecs!.registrationType.ar : ad.carSpecs!.registrationType.en,
            true,
          ),
          _buildTableRow(l10n.carBodyType, rtl ? ad.carSpecs!.carBodyType.ar : ad.carSpecs!.carBodyType.en, false),
          _buildTableRow(l10n.driveSystem, rtl ? ad.carSpecs!.driveSystem.ar : ad.carSpecs!.driveSystem.en, true),
          _buildTableRow(l10n.isModified, ad.carSpecs!.isModified ? l10n.yes : l10n.no, false),
          _buildTableRow(l10n.modificationDescription, ad.carSpecs!.modificationDescription, true),
          _buildTableRow(l10n.seatsCount, ad.carSpecs!.seatsCount.toString(), false),
          _buildTableRow(l10n.doorsCount, ad.carSpecs!.doorsCount.toString(), true),
          _buildTableRow(l10n.usageType, rtl ? ad.carSpecs!.usageType.ar : ad.carSpecs!.usageType.en, false),
        ],

        if (ad.motorSpecs != null) ...[
          _buildSectionHeader(l10n.motorcycleSpecifications, true),
          _buildTableRow(l10n.suspension, rtl ? ad.motorSpecs!.suspension.ar : ad.motorSpecs!.suspension.en, false),
          _buildTableRow(l10n.isRegistered, ad.motorSpecs!.isRegistered ? l10n.yes : l10n.no, true),
          _buildTableRow(l10n.color, ad.motorSpecs!.color, false),
          _buildTableRow(
            l10n.motorBodyType,
            rtl ? ad.motorSpecs!.motorBodyType.ar : ad.motorSpecs!.motorBodyType.en,
            true,
          ),
          _buildTableRow(
            l10n.motorTransmission,
            rtl ? ad.motorSpecs!.motorTransmission.ar : ad.motorSpecs!.motorTransmission.en,
            false,
          ),
          _buildTableRow(l10n.isModified, ad.motorSpecs!.isModified ? l10n.yes : l10n.no, true),
          _buildTableRow(l10n.modificationDescription, ad.motorSpecs!.modDescription ?? '', false),
        ],

        if (ad.truckSpecs != null) ...[
          _buildSectionHeader(l10n.truckSpecifications, true),
          _buildTableRow(l10n.axisCount, ad.truckSpecs!.axisCount.toString(), false),
          _buildTableRow(l10n.backstorageLength, ad.truckSpecs!.backstorageLength.toString(), true),
          _buildTableRow(l10n.backstorageHeight, ad.truckSpecs!.backstorageHeight.toString(), false),
          _buildTableRow(
            l10n.trucksUsageType,
            rtl ? ad.truckSpecs!.trucksUsageType.ar : ad.truckSpecs!.trucksUsageType.en,
            true,
          ),
          _buildTableRow(
            l10n.truckBodyType,
            rtl ? ad.truckSpecs!.truckBodyType.ar : ad.truckSpecs!.truckBodyType.en,
            false,
          ),
        ],
      ],
    );
  }

  TableRow _buildTableRow(String label, String value, bool highlight, [bool isFirst = false]) {
    return TableRow(
      decoration: BoxDecoration(
        color: highlight ? Colors.lightBlueAccent.withAlpha(50) : Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(isFirst ? 0 : 0)),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        Padding(padding: const EdgeInsets.all(8.0), child: Text(value)),
      ],
    );
  }

  TableRow _buildSectionHeader(String title, bool highlight) {
    return TableRow(
      decoration: BoxDecoration(color: highlight ? Colors.lightBlueAccent.withAlpha(50) : Colors.white),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ),
        const SizedBox.shrink(),
      ],
    );
  }

  String formatPostDate(AppLocalizations l10n, int daysCount) {
    if (daysCount >= 365) {
      return l10n.yearsAgo((daysCount / 365).toInt());
    } else if (daysCount >= 30) {
      return l10n.monthsAgo((daysCount / 30).toInt());
    } else if (daysCount >= 7) {
      return l10n.weeksAgo((daysCount / 7).toInt());
    }
    return l10n.daysAgo(daysCount);
  }
}
