// تعريف البيانات الأساسية للتطبيق
// ===========================================================================
// ====================== بداية التعديلات للمرحلة الأولى ======================
// ===========================================================================

// الغرض: تعريف أنواع المنتجات المختلفة للتعامل مع المقاسات والبيانات الخاصة بكل نوع
enum ProductCategoryType {
  dresses,
  trousers,
  shirts,
  tshirts,
  jackets,
  shorts,
  shoes,
  general,
  pants,
  kids,
  sleepwear,
  hoodies,
  jumpsuits,
  coats,
  cardigans,
  blouses,
  suits,
  skirts,
}

// الغرض: تحديد نظام المقاسات المستخدم للأحذية
enum ShoeSizingSystem { eu, us, uk }

// الغرض: تحديد عرض الحذاء
enum ShoeWidth { narrow, medium, wide }

// الغرض: تحديد نوع القصة للملابس
enum ClothingFit { skinny, slim, slender, regular, straight, wide, oversized }

// --- هياكل بيانات المخزون والمقاسات ---

// الغرض: تمثيل مقاس معين مع المخزون الخاص به
abstract class SizeVariant {
  final int stock;
  SizeVariant({required this.stock});
}

// مقاسات الملابس القياسية (حروف)
class LetterSizeVariant extends SizeVariant {
  final String size; // XS, S, M, L, XL, etc.
  LetterSizeVariant({required this.size, required int stock})
      : super(stock: stock);
}

// مقاسات الملابس الرقمية (أرقام)
class NumberSizeVariant extends SizeVariant {
  final int size; // 28, 30, 32, etc.
  NumberSizeVariant({required this.size, required int stock})
      : super(stock: stock);
}

// مقاسات الأحذية
class ShoeSizeVariant extends SizeVariant {
  final ShoeSizingSystem system;
  final double size; // 42, 8.5, 8
  final ShoeWidth? width;
  ShoeSizeVariant({
    required this.system,
    required this.size,
    this.width,
    required int stock,
  }) : super(stock: stock);
}

// --- هياكل بيانات القياسات المخصصة ---

// الغرض: تعريف هيكل أساسي للقياسات المخصصة
abstract class CustomMeasurements {}

// قياسات الفساتين
class DressMeasurements extends CustomMeasurements {
  final double? chestCircumference;
  final double? waistCircumference;
  final double? hipCircumference;
  final double? shoulderWidth;
  final double? dressLength;
  final double? sleeveLength;
  final double? armGirth;
  final double? neckGirth;

  DressMeasurements({
    this.chestCircumference,
    this.waistCircumference,
    this.hipCircumference,
    this.shoulderWidth,
    this.dressLength,
    this.sleeveLength,
    this.armGirth,
    this.neckGirth,
  });
}

// قياسات البنطلونات والشورتات
class BottomwearMeasurements extends CustomMeasurements {
  final double? waistCircumference;
  final double? hipCircumference;
  final double? length;
  final double? inseam;
  final double? thighWidth;
  final double? legOpening;
  final double? rise;

  BottomwearMeasurements({
    this.waistCircumference,
    this.hipCircumference,
    this.length,
    this.inseam,
    this.thighWidth,
    this.legOpening,
    this.rise,
  });
}

// قياسات التيشيرتات والقمصان
class TshirtMeasurements extends CustomMeasurements {
  final double? chestCircumference;
  final double? waistCircumference;
  final double? shoulderWidth;
  final double? length;
  final double? sleeveLength; // يكون اختياري في حالة كان المنتج بدون أكمام
  final double? armGirth;
  final double? neckGirth;

  TshirtMeasurements({
    this.chestCircumference,
    this.waistCircumference,
    this.shoulderWidth,
    this.length,
    this.sleeveLength,
    this.armGirth,
    this.neckGirth,
  });
}

// قياسات الجواكت
class JacketMeasurements extends CustomMeasurements {
  final double? chestCircumference;
  final double? waistCircumference;
  final double? hipCircumference;
  final double? shoulderWidth;
  final double? jacketLength;
  final double? sleeveLength;
  final double? upperArmGirth;
  final double? wristGirth;
  final double? neckGirth;

  JacketMeasurements({
    this.chestCircumference,
    this.waistCircumference,
    this.hipCircumference,
    this.shoulderWidth,
    this.jacketLength,
    this.sleeveLength,
    this.upperArmGirth,
    this.wristGirth,
    this.neckGirth,
  });
}

// قياسات الأحذية المخصصة
class ShoeMeasurements extends CustomMeasurements {
  final double? footLength;
  final double? footWidth;

  ShoeMeasurements({this.footLength, this.footWidth});
}

// --- النموذج الرئيسي للمنتج (معدل) ---

class Product {
  final String id;
  final String name;
  final String description;
  final String image;

  // تم ربط imageUrl بمتغير image لضمان عدم وجود أخطاء في واجهات المستخدم
  String get imageUrl => image;

  final String categoryId;
  final String? shoeType;
  final double price;
  final double? oldPrice;
  final int? discount;
  final double rating;
  final int reviews;
  final ProductCategoryType productType;

  final List<String> availableColors;
  final List<SizeVariant> variants;
  final List<ClothingFit>? availableFits;

  bool isFavorite;
  final bool isBestSeller;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.categoryId,
    this.shoeType,
    required this.price,
    this.oldPrice,
    this.discount,
    required this.rating,
    required this.reviews,
    required this.productType,
    required this.availableColors,
    required this.variants,
    this.availableFits,
    this.isFavorite = false,
    this.isBestSeller = false,
  });

  int get totalStock {
    return variants.fold(0, (sum, variant) => sum + variant.stock);
  }

  String? get imagePath => null;
}

// ===========================================================================
// ======================= نهاية التعديلات للمرحلة الأولى =======================
// ===========================================================================

class Category {
  final String id;
  final String name;
  final String image;

  Category({required this.id, required this.name, required this.image});
}

// نوع الحذاء في قائمة تصفح الأحذية داخل الصفحة الرئيسية
class ShoeType {
  final String id;
  final String title;
  final String image;

  ShoeType({required this.id, required this.title, required this.image});
}

// عنصر السلة
class CartItem {
  final String id; // معرف فريد للعنصر: productId-variantId-color
  final Product product;
  int quantity;
  final String? selectedColor; // اللون قد يكون اختيارياً
  final SizeVariant selectedVariant;

  CartItem({
    required this.product,
    required this.quantity,
    this.selectedColor,
    required this.selectedVariant,
  }) : id = '${product.id}-${selectedVariant.hashCode}-${selectedColor ?? ''}';

  double get totalPrice => product.price * quantity;
}

// الإشعار
class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final String type; // 'offer', 'order', 'new'
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

// حالة الطلب لتتبع المسار
enum OrderStatus { created, confirmed, processing, outForDelivery, delivered }

// الطلب
class Order {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final DateTime date;
  final String paymentMethod;
  final String address;
  OrderStatus status;

  Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.date,
    required this.paymentMethod,
    required this.address,
    this.status = OrderStatus.created,
  });
}