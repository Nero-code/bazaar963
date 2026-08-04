// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get home => 'الرئيسية';

  @override
  String get myAds => 'اعلاناتي';

  @override
  String get account => 'الحساب';

  @override
  String get name => 'الاسم';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get gender => 'الجنس';

  @override
  String get mainPhoto => 'الرئيسية';

  @override
  String get ok => 'حسنا';

  @override
  String get boost => 'تمييز';

  @override
  String get description => 'الوصف';

  @override
  String get whatsapp => 'واتساب';

  @override
  String get call => 'اتصال';

  @override
  String get posts => 'الاعلانات';

  @override
  String get stars => 'التمييزات';

  @override
  String get expirationDate => 'صالحة حتى';

  @override
  String get buy => 'شراء';

  @override
  String get buyMore => 'شراء المزيد';

  @override
  String get noPackAvailable => 'ليس لديك باقة فعالة اشتري الان';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get phoneNumberIsRequired => 'رقم الهاتف مطلوب';

  @override
  String get language => 'اللغة';

  @override
  String get save => 'حفظ';

  @override
  String get search => 'بحث...';

  @override
  String get filters => 'عوامل التصفية';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get apply => 'تطبيق';

  @override
  String get profileNotSet => 'الرجاء تعبئة معلومات الحساب';

  @override
  String get searchResult => 'نتيجة البحث';

  @override
  String get detailsOfSearchResult => 'تفاصيل نتيجة البحث';

  @override
  String get imagesRequired => 'اختر صورة على الاقل';

  @override
  String get cannotEditRequest => 'لا يمكن التعديل, الطلب مغلق';

  @override
  String get category => 'الفئة';

  @override
  String get selectCategory => 'اختر الفئة';

  @override
  String get city => 'المدينة';

  @override
  String get selectCity => 'اختر مدينة';

  @override
  String get manufacturer => 'الشركة المصنعة';

  @override
  String get selectModel => 'اختر الموديل';

  @override
  String get used => 'مستعمل';

  @override
  String get fuelType => 'نوع الوقود';

  @override
  String get price => 'السعر';

  @override
  String get invalidPrice => 'السعر مطلوب';

  @override
  String get startPrice => 'السعر الابتدائي';

  @override
  String get endPrice => 'السعر النهائي';

  @override
  String get priceRange => 'نطاق السعر';

  @override
  String get availability => 'التوفر';

  @override
  String get usedKilometers => 'الكيلومترات المستخدمة (الحد الأقصى)';

  @override
  String get isModified => 'هل تم التعديل';

  @override
  String get modificationDescription => 'وصف التعديل';

  @override
  String get color => 'اللون';

  @override
  String get isRegistered => 'هل مسجلة';

  @override
  String get carSpecifications => 'مواصفات السيارة';

  @override
  String get transmission => 'ناقل الحركة';

  @override
  String get registrationType => 'نوع التسجيل';

  @override
  String get carBodyType => 'نوع جسم السيارة';

  @override
  String get driveSystem => 'نظام الدفع';

  @override
  String get seatsCount => 'عدد المقاعد';

  @override
  String get doorsCount => 'عدد الأبواب';

  @override
  String get usageType => 'نوع الاستخدام';

  @override
  String get motorcycleSpecifications => 'مواصفات الدراجة النارية';

  @override
  String get suspension => 'نظام التعليق';

  @override
  String get motorBodyType => 'نوع جسم الدراجة النارية';

  @override
  String get motorTransmission => 'ناقل حركة الدراجة النارية';

  @override
  String get truckSpecifications => 'مواصفات الشاحنة';

  @override
  String get truckBodyType => 'نوع جسم الشاحنة';

  @override
  String get sellerType => 'نوع البائع';

  @override
  String get axisCount => 'عدد المحاور';

  @override
  String get backstorageLength => 'طول التخزين الخلفي';

  @override
  String get backstorageHeight => 'ارتفاع التخزين الخلفي';

  @override
  String get trucksUsageType => 'نوع استخدام الشاحنة';

  @override
  String get contactSeller => 'تواصل مع البائع';

  @override
  String get details => 'التفاصيل';

  @override
  String get manufactureYear => 'سنة الصنع';

  @override
  String get condition => 'الحالة';

  @override
  String get newStatus => 'جديد';

  @override
  String get installment => 'تقسيط';

  @override
  String get rentDuration => 'مدة الإيجار';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get addAd => 'إضافة اعلان';

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      many: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      many: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يوم',
      many: 'منذ $count يوم',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String weeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count أسبوع',
      many: 'منذ $count أسبوع',
      few: 'منذ $count أسابيع',
      two: 'منذ أسبوعين',
      one: 'منذ أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count شهر',
      many: 'منذ $count شهر',
      few: 'منذ $count أشهر',
      two: 'منذ شهرين',
      one: 'منذ شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count سنة',
      many: 'منذ $count سنة',
      few: 'منذ $count سنوات',
      two: 'منذ سنتين',
      one: 'منذ سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get publishNewAd => 'نشر إعلان جديد';

  @override
  String get editAd => 'تعديل الإعلان';

  @override
  String get favs => 'المفضلة';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get loginBtn => 'تسجيل الدخول';

  @override
  String get loginToUnlock => 'سجل الدخول للاستمتاع بتجربة التطبيق الكاملة!';

  @override
  String get uploading => 'جاري الرفع';

  @override
  String get modified => 'معدل';

  @override
  String get notModified => 'غير معدل';

  @override
  String get notSpecified => 'غير محدد';

  @override
  String get noAdsFound => 'لا توجد إعلانات';

  @override
  String get noPackages => 'لا توجد باقات!';

  @override
  String get errorProfileUpdate => 'خطأ! تعذر تحديث الملف الشخصي';

  @override
  String get nameIsRequired => 'الاسم مطلوب';

  @override
  String get birthDateIsRequired => 'تاريخ الميلاد مطلوب';

  @override
  String get noMoreContent => 'لا يوجد المزيد من المحتوى';

  @override
  String get emptyList => 'لا يوجد محتوى';

  @override
  String get emptyStatus => 'سيتم عرض رسائل التنبيه هنا...';

  @override
  String get noInternetConnection => 'لا يوجد اتصال بالإنترنت';

  @override
  String get serverError => 'خطأ في الخادم';

  @override
  String get unexpectedError => 'خطأ غير متوقع';

  @override
  String get logoutQuestion => 'تسجيل الخروج؟';

  @override
  String get areYouSureYouWantToLogout => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get buyMoreTitle => 'هل تريد شحن رصيدك؟';

  @override
  String get buyMoreBody =>
      'سيتم ارسالك الى خدمة العملاء عبر تيلغرام لاتمام العملية';

  @override
  String get splashTitle => 'أضف سيارتك وبعها بسهولة';

  @override
  String get splashContent =>
      'استمتع بتجربة سيارات عالية الجودة مع عملية حجز سلسة وخدمة استثنائية. سيارتك المثالية على بعد رحلة قصيرة';

  @override
  String get adBoosted => 'تم تمييز الإعلان بنجاح';

  @override
  String get adBoostedDescription =>
      'لقد تم تمييز إعلانك وسيظهر الآن في الجزء العلوي من نتائج البحث.';

  @override
  String get adChangesSaved => 'تم حفظ التعديلات';

  @override
  String get adChangesSavedContent => 'لقد تم حفظ تعديلات إعلانك بنجاح.';

  @override
  String get requestClosed => 'الطلب مغلق';
}
