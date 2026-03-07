import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/presentation/ad_details/blocs/ad_details_cubit.dart';
import 'package:bazaar963/app/presentation/blocs/account/account_cubit.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/core/constants/app_routes.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/core/views/dialogs/login_alert_dialog.dart';
import 'package:bazaar963/core/views/widgets/error_with_refresh_widget.dart';
import 'package:bazaar963/core/views/widgets/loading_indicator.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AdDetailsScreen extends StatefulWidget {
  const AdDetailsScreen({super.key, required this.slug});
  final String slug;
  @override
  State<AdDetailsScreen> createState() => _AdDetailsScreenState();
}

class _AdDetailsScreenState extends State<AdDetailsScreen> {
  int _currentIndex = 0;

  var vehicleAd = VehicleFull.empty();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    final acc = context.watch<AccountCubit>();
    return Scaffold(
      body: BlocBuilder<AdDetailsCubit, AdDetailsState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: () => const LoadingIndicator(),
            success: (ad) {
              vehicleAd = ad;
              return Stack(
                children: [
                  CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: SizedBox(
                          width: 1.sw,
                          height: 1.sw * 3 / 4,
                          child: PageView.builder(
                            itemCount: ad.gallery.length,
                            onPageChanged: (index) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              return Image(
                                image: NetworkImage('${ApiRoutes.domain}/${ad.gallery[index]}'),
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(vehicleAd.gallery.length, (index) {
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
                      ),
                      // Model Name.
                      SliverToBoxAdapter(
                        child: Center(
                          child: Text(
                            vehicleAd.model!.name,
                            style: TextStyle(fontSize: 24.sp, fontWeight: .bold),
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
                                    icon: Icon(
                                      ad.isFav ? Icons.favorite : Icons.favorite_border,
                                      color: AppColors.bluePrimary,
                                    ),
                                    onPressed: () {
                                      acc.state.when(
                                        unauthenticated: () => showDialog(
                                          context: context,
                                          builder: (context) => const LoginAlertDialog(),
                                        ),
                                        logged: () => context.read<AdDetailsCubit>().like(!vehicleAd.isFav),
                                      );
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
                                      SharePlus.instance.share(
                                        ShareParams(
                                          uri: Uri.parse(AppRoutes.domain + AppRoutes.adDetailsPath(vehicleAd.slug)),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                spacing: 4,
                                children: [
                                  const Icon(Icons.date_range, size: 16),
                                  Text(
                                    formatPostDate(
                                      l10n,
                                      DateTime.now().difference(vehicleAd.postDate).inDays,
                                    ), // Format date as needed
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              Text(vehicleAd.description),
                              const Divider(height: 32),

                              //  Contact section
                              Text(l10n.contactSeller, style: Theme.of(context).textTheme.titleLarge),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const CircleAvatar(
                                    // Placeholder for seller image
                                    child: Icon(Icons.person),
                                  ),
                                  const SizedBox(width: 16),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        ad.name, // Replace with actual seller name
                                      ),
                                      Text(
                                        ad.phoneNumber, // Replace with actual phone number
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

                      SliverToBoxAdapter(child: SizedBox(height: 75.h)),
                    ],
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 20.h,
                    child: const BackButton(),
                  ),
                  Positioned(
                    bottom: 25.w,
                    width: 1.sw,
                    child: Row(
                      mainAxisAlignment: .spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.green,
                            foregroundColor: AppColors.white,
                          ),
                          label: Text(l10n.whatsapp, style: const TextStyle(fontWeight: .bold)),
                          icon: const Icon(Icons.message_rounded),
                          onPressed: () async {
                            var phoneNumber = ad.phoneNumber;
                            if (!phoneNumber.contains('+963')) {
                              phoneNumber = '+963${phoneNumber.substring(0)}';
                            }
                            // Use the formatted phoneNumber variable you already created
                            final String whatsappUrl = "https://wa.me/${phoneNumber.replaceAll('+', '')}";
                            final Uri uri = Uri.parse(whatsappUrl);

                            if (await canLaunchUrl(uri)) {
                              await launchUrl(uri, mode: LaunchMode.externalApplication);
                            } else if (context.mounted) {
                              // Handle error (e.g., WhatsApp not installed)
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(const SnackBar(content: Text('Could not open WhatsApp')));
                            }
                          },
                        ),

                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.bluePrimary,
                            foregroundColor: AppColors.white,
                          ),
                          label: Text(l10n.call, style: const TextStyle(fontWeight: .bold)),
                          icon: const Icon(Icons.phone),
                          onPressed: () async {
                            var phoneNumber = ad.phoneNumber;

                            // Use the tel: scheme
                            final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);

                            if (await canLaunchUrl(launchUri)) {
                              await launchUrl(launchUri);
                            } else if (context.mounted) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(const SnackBar(content: Text('Could not open the dialer')));
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
            failure: (fail) => ErrorWithRefreshWidget(
              massage: fail.when(
                noInternetConnection: () => l10n.noInternetConnection,
                unexpectedError: () => l10n.unexpectedError,
                noMoreContent: () => l10n.noMoreContent,
                serverError: () => l10n.serverError,
              ),
              onRefresh: () => context.read<AdDetailsCubit>().getAdDetails(widget.slug),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailsTable(BuildContext context, VehicleFull ad) {
    final l10n = AppLocalizations.of(context)!;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Table(
      columnWidths: const {0: FlexColumnWidth(), 1: FlexColumnWidth()},
      border: TableBorder.all(borderRadius: const BorderRadius.vertical(top: Radius.circular(0)), width: .1),
      children: [
        _buildTableRow(l10n.category, rtl ? ad.category.ar : ad.category.en, true, true),
        _buildTableRow(l10n.manufacturer, ad.model?.name ?? 'N/A', false),
        _buildTableRow(l10n.manufactureYear, ad.manufactureYear.toString(), true),
        _buildTableRow(l10n.condition, ad.isUsed ? l10n.used : l10n.newStatus, false),
        _buildTableRow(l10n.fuelType, rtl ? ad.fuelType.ar : ad.fuelType.en, true),
        _buildTableRow(l10n.installment, ad.installment ? l10n.yes : l10n.no, false),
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
          _buildTableRow(l10n.isRegistered, ad.motorSpecs!.isRegistered ? l10n.yes : l10n.no, false),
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
