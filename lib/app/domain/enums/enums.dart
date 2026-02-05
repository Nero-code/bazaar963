enum RentDuration {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  daily(en: 'Daily', ar: 'يومي'),
  monthly(en: 'Monthly', ar: 'شهري'),
  weekly(en: 'Weekly', ar: 'أسبوعي'),
  yearly(en: 'Yearly', ar: 'سنوي');

  const RentDuration({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum CarBodyType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  sedan(en: 'Sedan', ar: 'سيدان'),
  hatchback(en: 'Hatchback', ar: 'هاتشباك'),
  station(en: 'Station', ar: 'ستيشن'),
  coupe(en: 'Coupe', ar: 'كوبيه'),
  convertible(en: 'Convertible', ar: 'كشف'),
  suv(en: 'SUV', ar: 'SUV'),
  offRoad(en: 'Off-Road', ar: 'الطرق الوعرة');

  const CarBodyType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum MotorBodyType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  chrome(en: 'Chrome', ar: 'كروم'),
  carbonFiber(en: 'Carbon Fiber', ar: 'ألياف الكربون'),
  steel(en: 'Steel', ar: 'صلب'),
  aluminum(en: 'Aluminum', ar: 'ألومنيوم');

  const MotorBodyType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum FuelType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  diesel(en: 'Diesel', ar: 'ديزل'),
  gasoline(en: 'Gasoline', ar: 'بنزين'),
  electric(en: 'Electric', ar: 'كهرباء'),
  hybrid(en: 'Hybrid', ar: 'هجين');

  const FuelType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum SellerType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  owner(en: 'Owner', ar: 'مالك'),
  broker(en: 'Broker', ar: 'وسيط'),
  agency(en: 'Agency', ar: 'وكالة');

  const SellerType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum Category {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  passenger(en: 'Passenger', ar: 'ركاب'),
  motorcycles(en: 'Motorcycles', ar: 'دراجات نارية'),
  trucks(en: 'Trucks', ar: 'شاحنات');

  const Category({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum Availability {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  rent(en: 'For Rent', ar: 'للإيجار'),
  sale(en: 'For Sale', ar: 'للبيع'),
  sold(en: 'Sold', ar: 'تم البيع'),
  closed(en: 'Closed', ar: 'مغلق');

  const Availability({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum Transmission {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  manual(en: 'Manual', ar: 'يدوي'),
  automatic(en: 'Automatic', ar: 'أوتوماتيك'),
  cvt(en: 'CVT', ar: 'CVT'),
  dualClutch(en: 'Dual-Clutch', ar: 'مزدوج القابض');

  const Transmission({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum Suspension {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  manual(en: 'Manual', ar: 'يدوي'),
  automatic(en: 'Automatic', ar: 'اوتوماتيكي');

  const Suspension({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum MotorTransmission {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  manual(en: 'Manual', ar: 'يدوي'),
  automatic(en: 'Automatic', ar: 'أوتوماتيك'),
  semiAutomatic(en: 'Semi-Automatic', ar: 'شبه أوتوماتيك');

  const MotorTransmission({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum RegistrationType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  publicReg(en: 'Public Registration', ar: 'تسجيل عام'),
  privateReg(en: 'Private Registration', ar: 'تسجيل خاص');

  const RegistrationType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum DriveSystem {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  fwd(en: 'FWD', ar: 'دفع أمامي'),
  rwd(en: 'RWD', ar: 'دفع خلفي'),
  awd(en: 'AWD', ar: 'دفع كلي'),
  fourWD(en: '4WD', ar: 'دفع رباعي');

  const DriveSystem({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum UsageType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  internalUsage(en: 'Internal Use', ar: 'استخدام داخلي'),
  externalUsage(en: 'External Use', ar: 'استخدام خارجي'),
  personal(en: 'Personal', ar: 'شخصي');

  const UsageType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum TrucksUsageType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  personal(en: 'Personal', ar: 'شخصي'),
  heavyTransport(en: 'Heavy Transport', ar: 'نقل ثقيل'),
  waterTanker(en: 'Water Tanker', ar: 'صهريج مياه'),
  refrigerated(en: 'Refrigerated', ar: 'مبردة'),
  furnitureMoving(en: 'Furniture Moving', ar: 'نقل أثاث'),
  construction(en: 'Construction', ar: 'بناء');

  const TrucksUsageType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum PubStatus {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  accepted(en: 'Accepted', ar: 'مقبول'),
  rejected(en: 'Rejected', ar: 'مرفوض'),
  pending(en: 'Pending', ar: 'قيد المراجعة'),
  closed(en: 'Closed', ar: 'مغلق');

  const PubStatus({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum TruckBodyType {
  notSpecified(en: 'Not Specified', ar: 'غير محدد'),
  refrigerated(en: 'Refrigerated', ar: 'مبردة'),
  closed(en: 'Closed', ar: 'مغلق'),
  open(en: 'Open', ar: 'مفتوح'),
  tanker(en: 'Tanker', ar: 'صهريج'),
  chassis(en: 'Chassis', ar: 'شاصي'),
  tipper(en: 'Tipper', ar: 'قلاب'),
  pickup(en: 'Pickup', ar: 'بيك أب');

  const TruckBodyType({required this.en, required this.ar});
  final String en;
  final String ar;
}

enum Gender {
  notSpecified(en: 'other', ar: 'اخر'),
  male(en: 'Male', ar: 'ذكر'),
  female(en: 'Female', ar: 'انثى');

  final String en;
  final String ar;
  const Gender({required this.en, required this.ar});
}
