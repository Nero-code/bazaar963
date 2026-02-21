import 'package:bazaar963/app/data/dtos/publish/publish_image_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/car_specs_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/motor_specs_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/truck_specs_dto.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_request.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

// part 'publish_request_dto.g.dart';

// @JsonSerializable(explicitToJson: true)
class PublishRequestDto {
  final int? id;
  final List<PublishImageDto> gallery;
  final int? cityId;
  final int? manufacturerId;
  final int? vehicleModelId;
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
  final CarSpecsDto? carSpecs;
  final TruckSpecsDto? truckSpecs;
  final MotorSpecsDto? motorSpecs;

  const PublishRequestDto({
    required this.id,
    required this.gallery,
    required this.cityId,
    required this.manufacturerId,
    required this.vehicleModelId,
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
  });

  // factory PublishRequestDto.fromJson(Map<String, dynamic> json) => _$PublishRequestDtoFromJson(json);
  factory PublishRequestDto.fromJson(Map<String, dynamic> json) => PublishRequestDto(
    id: (json['id'] as num?)?.toInt(),
    gallery: (json['gallery'] as List<dynamic>)
        .map((e) => PublishImageDto.fromJson(e as Map<String, dynamic>))
        .toList(),
    cityId: json['cityId'] as int?,
    manufacturerId: json['manufacturerId'] as int?,
    vehicleModelId: json['vehicleModelId'] as int?,
    manufactureYear: (json['manufactureYear'] as num).toInt(),
    isUsed: json['isUsed'] as bool,
    fuelType: $enumDecode(_$FuelTypeEnumMap, json['fuelType']),
    installment: json['installment'] as bool,
    postDate: DateTime.tryParse(json['postDate'].toString()) ?? DateTime.now(),
    price: (json['price'] as num).toDouble(),
    category: $enumDecode(_$CategoryEnumMap, json['category']),
    usedKilometers: (json['usedKilometers'] as num).toDouble(),
    color: json['color'] as String,
    description: json['description'] as String,
    carSpecs: json['carSpecs'] == null ? null : CarSpecsDto.fromJson(json['carSpecs'] as Map<String, dynamic>),
    truckSpecs: json['truckSpecs'] == null ? null : TruckSpecsDto.fromJson(json['truckSpecs'] as Map<String, dynamic>),
    motorSpecs: json['motorSpecs'] == null ? null : MotorSpecsDto.fromJson(json['motorSpecs'] as Map<String, dynamic>),
  );
  // Map<String, dynamic> toJson() => _$PublishRequestDtoToJson(this);
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'gallery': gallery.map((e) => e.toJson()).toList(),
    'cityId': cityId,
    'vehicleModelId': vehicleModelId,
    'manufactureYear': manufactureYear,
    'isUsed': isUsed,
    'fuelType': _$FuelTypeEnumMap[fuelType]!,
    'installment': installment,
    'postDate': postDate.toIso8601String(),
    'price': price,
    'category': _$CategoryEnumMap[category]!,
    'usedKilometers': usedKilometers,
    'color': color,
    'description': description,
    'carSpecs': carSpecs?.toJson(),
    'truckSpecs': truckSpecs?.toJson(),
    'motorSpecs': motorSpecs?.toJson(),
  };

  factory PublishRequestDto.fromEntity(PublishRequest e) => PublishRequestDto(
    id: e.id,
    gallery: e.images.map((e) => PublishImageDto.fromEntity(e)).toList(),
    cityId: e.cityId,
    manufacturerId: e.manufacturerId,
    vehicleModelId: e.modelId,
    manufactureYear: e.manufactureYear,
    isUsed: e.isUsed,
    fuelType: e.fuelType,
    installment: e.installment,
    postDate: e.postDate,
    price: e.price,
    category: e.category,
    usedKilometers: e.usedKilometers,
    color: e.color,
    description: e.description,
    carSpecs: e.carSpecs != null ? CarSpecsDto.fromEntity(e.carSpecs!) : null,
    truckSpecs: e.truckSpecs != null ? TruckSpecsDto.fromEntity(e.truckSpecs!) : null,
    motorSpecs: e.motorSpecs != null ? MotorSpecsDto.fromEntity(e.motorSpecs!) : null,
  );

  PublishRequest toEntity() => PublishRequest(
    id: id,
    images: gallery.map((e) => e.toEntity()).toList(),
    cityId: cityId,
    manufacturerId: manufacturerId,
    modelId: vehicleModelId,
    manufactureYear: manufactureYear,
    isUsed: isUsed,
    fuelType: fuelType,
    installment: installment,
    postDate: postDate,
    price: price,
    category: category,
    usedKilometers: usedKilometers,
    color: color,
    description: description,
    carSpecs: carSpecs?.toEntity(),
    truckSpecs: truckSpecs?.toEntity(),
    motorSpecs: motorSpecs?.toEntity(),
  );
}

T $enumDecode<T extends Enum>(Map<T, String> $fuelTypeEnumMap, dynamic json) {
  for (final entry in $fuelTypeEnumMap.entries) {
    if (entry.value == json) {
      return entry.key;
    }
  }
  throw Exception('enum value not found: $json');
}

const _$FuelTypeEnumMap = {
  FuelType.notSpecified: 'notSpecified',
  FuelType.diesel: 'diesel',
  FuelType.gasoline: 'gasoline',
  FuelType.electric: 'electric',
  FuelType.hybrid: 'hybrid',
};

const _$CategoryEnumMap = {
  Category.notSpecified: 'notSpecified',
  Category.passenger: 'passenger',
  Category.motorcycles: 'motorcycles',
  Category.trucks: 'trucks',
};
