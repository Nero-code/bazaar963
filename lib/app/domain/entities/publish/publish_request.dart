import 'package:bazaar963/app/domain/entities/ads/car_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/motor_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/truck_specs.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

class PublishRequest extends Equatable {
  final int? id;
  final List<PublishImage> images;
  final int? cityId;
  final int? manufacturerId;
  final int? modelId;
  final int manufactureYear;
  final bool isUsed;
  final FuelType fuelType;
  final bool installment;
  final DateTime postDate;
  final double price;
  final Category category;
  final double usedKilometers;
  final String color;
  final String description;
  final CarSpecs? carSpecs;
  final TruckSpecs? truckSpecs;
  final MotorSpecs? motorSpecs;

  final PubStatus status;

  const PublishRequest({
    required this.id,
    required this.images,
    required this.cityId,
    required this.modelId,
    required this.manufacturerId,
    required this.manufactureYear,
    required this.isUsed,
    required this.fuelType,
    required this.installment,
    required this.postDate,
    required this.price,
    required this.category,
    required this.usedKilometers,
    required this.color,
    required this.description,
    required this.carSpecs,
    required this.truckSpecs,
    required this.motorSpecs,
    this.status = .notSpecified,
  });

  factory PublishRequest.empty() => PublishRequest(
    id: null,
    images: [],
    cityId: null,
    manufacturerId: null,
    modelId: null,
    manufactureYear: 0,
    isUsed: false,
    fuelType: FuelType.notSpecified,
    installment: false,
    postDate: DateTime.now(),
    price: 0,
    category: Category.notSpecified,
    usedKilometers: 0,
    color: '',
    description: '',
    carSpecs: null,
    truckSpecs: null,
    motorSpecs: null,
  );

  PublishRequest copyWith({
    List<PublishImage>? images,
    int? cityId,
    int? manufacturerId,
    bool removeManufacturerId = false,
    int? modelId,
    bool removeModelId = false,
    int? manufactureYear,
    bool? isUsed,
    FuelType? fuelType,
    bool? installment,
    DateTime? postDate,
    double? price,
    Category? category,
    double? usedKilometers,
    String? color,
    String? description,

    CarSpecs? carSpecs,
    bool removeCarSpecs = false,
    TruckSpecs? truckSpecs,
    bool removeTruckSpecs = false,
    MotorSpecs? motorSpecs,
    bool removeMotorSpecs = false,
  }) => PublishRequest(
    id: id,
    images: images ?? this.images,
    cityId: cityId ?? this.cityId,
    manufacturerId: removeManufacturerId ? null : manufacturerId ?? this.manufacturerId,
    modelId: removeModelId ? null : modelId ?? this.modelId,
    manufactureYear: manufactureYear ?? this.manufactureYear,
    isUsed: isUsed ?? this.isUsed,
    fuelType: fuelType ?? this.fuelType,
    installment: installment ?? this.installment,
    postDate: postDate ?? this.postDate,
    price: price ?? this.price,
    category: category ?? this.category,
    usedKilometers: usedKilometers ?? this.usedKilometers,
    color: color ?? this.color,
    description: description ?? this.description,
    carSpecs: removeCarSpecs ? null : carSpecs ?? this.carSpecs,
    truckSpecs: removeTruckSpecs ? null : truckSpecs ?? this.truckSpecs,
    motorSpecs: removeMotorSpecs ? null : motorSpecs ?? this.motorSpecs,
  );

  @override
  String toString() =>
      '''
id : $id
images : $images
city : $cityId
manufacturer : $modelId
manufactureYear : $manufactureYear
isUsed : $isUsed
fuelType : $fuelType
installment : $installment
postDate : $postDate
price : $price
category : $category
usedKilometers : $usedKilometers
color : $color
description : $description
carSpecs : $carSpecs
truckSpecs : $truckSpecs
motorSpecs : $motorSpecs
''';

  @override
  List<Object?> get props => [
    id,
    images.length,
    cityId,
    modelId,
    manufactureYear,
    isUsed,
    fuelType,
    installment,
    postDate,
    price,
    category,
    usedKilometers,
    color,
    description,
    carSpecs,
    truckSpecs,
    motorSpecs,
  ];
}
