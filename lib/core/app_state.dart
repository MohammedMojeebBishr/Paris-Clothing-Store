import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  final SharedPreferences prefs;

  // المنتجات و الكتالوج
  final List<Product> _products = MockData.products;
  List<Product> get products => _products;

  // بحث محلي: نُجهز نصوص المنتجات بشكل مجزأ في ذاكرة مؤقتة،
  // لتجنب إعادة بناء نفس السلاسل العربية في كل حرف يتم إدخاله في شريط البحث.
  final Map<String, String> _normalizedProductSearchMap = {};

  AppState(this.prefs) {
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _isAuthenticated = prefs.getBool('isAuthenticated') ?? false;

    offersNotif = prefs.getBool('offersNotif') ?? true;
    newProductsNotif = prefs.getBool('newProductsNotif') ?? true;
    orderStateNotif = prefs.getBool('orderStateNotif') ?? true;
    discountNotif = prefs.getBool('discountNotif') ?? true;

    // إنشاء فهرس البحث الداخلي للمنتجات الثابتة، مع عزل النصوص المعالجة.
    for (final product in _products) {
      final searchable = <String>[
        product.name,
        product.description,
        product.categoryId,
        ...product.availableColors,
      ].map(_normalizeArabicText).join(' ');

      _normalizedProductSearchMap[product.id] = searchable;
    }
  }

  // المظهر
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    prefs.setBool('isDarkMode', value);
    notifyListeners();
  }

  // إعدادات الإشعارات
  bool offersNotif = true;
  bool newProductsNotif = true;
  bool orderStateNotif = true;
  bool discountNotif = true;

  void toggleNotificationSettings(String type, bool value) {
    switch (type) {
      case 'offer':
        offersNotif = value;
        prefs.setBool('offersNotif', value);
        break;
      case 'new':
        newProductsNotif = value;
        prefs.setBool('newProductsNotif', value);
        break;
      case 'order':
        orderStateNotif = value;
        prefs.setBool('orderStateNotif', value);
        break;
      case 'discount':
        discountNotif = value;
        prefs.setBool('discountNotif', value);
        break;
    }
    notifyListeners();
  }

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  void login() {
    _isAuthenticated = true;
    prefs.setBool('isAuthenticated', true);
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    prefs.setBool('isAuthenticated', false);
    _cart.clear();
    _orders.clear();
    for (var n in _notifications!) {
      n.isRead = true;
    }
    notifyListeners();
  }

  List<Product> _searchResults = [];
  List<Product> get searchResults => _searchResults;

  // البيانات النصية المستخدمة للبحث السريع داخل واجهة Front-End فقط.
  static String _normalizeArabicText(String input) {
    final text = input.trim().toLowerCase();
    if (text.isEmpty) return '';

    return text
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '')
        .replaceAll('ة', 'ت')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  // قائمة المفضلة المتوافقة مع عداد النافيبار
  List<Product> get favorites => _products.where((p) => p.isFavorite).toList();

  List<Product> get favoriteProducts => favorites;

  final List<CartItem> _cart = [];
  List<CartItem> get cart => _cart;

  final List<Order> _orders = [];
  List<Order> get orders => _orders;

  Order? _lastOrder;
  Order? get lastOrder => _lastOrder;

  List<AppNotification>? _notifications = MockData.notifications;
  List<AppNotification>? get notifications => _notifications;
  int? get unreadNotificationsCount =>
      _notifications?.where((n) => !n.isRead).length;

  void searchProducts(String query) {
    final normalizedQuery = _normalizeArabicText(query);

    if (normalizedQuery.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    final matches = <Product>[];
    for (final product in _products) {
      final normalizedProductText =
          _normalizedProductSearchMap[product.id] ?? '';

      final name = _normalizeArabicText(product.name);
      if (name.contains(normalizedQuery) ||
          normalizedProductText.contains(normalizedQuery)) {
        matches.add(product);
      }
    }

    _searchResults = matches;
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    int index = _products.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      _products[index].isFavorite = !_products[index].isFavorite;
      notifyListeners();
    }
  }

  // --- إدارة السلة ---
  int get cartCount => _cart.fold(0, (sum, item) => sum + item.quantity);
  double get cartSubtotal =>
      _cart.fold(0, (sum, item) => sum + item.totalPrice);

  // حساب إجمالي السلة مع تكلفة الشحن
  double get cartTotal => cartSubtotal > 0 ? (cartSubtotal + 5000.0) : 0;

  void addToCart(
    Product product,
    SizeVariant variant,
    String? color,
    int quantity,
  ) {
    final itemId = '${product.id}-${variant.hashCode}-${color ?? ''}';

    int index = _cart.indexWhere((item) => item.id == itemId);

    if (index >= 0) {
      _cart[index].quantity += quantity;
    } else {
      _cart.add(
        CartItem(
          product: product,
          selectedVariant: variant,
          selectedColor: color,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  // تحديث كمية عنصر في السلة بالـ CartItem مباشرة
  void updateCartQuantityByItem(CartItem item, int newQuantity) {
    if (newQuantity <= 0) {
      _cart.remove(item);
    } else {
      item.quantity = newQuantity;
    }
    notifyListeners();
  }

  // تحديث الكمية عن طريق معرف المنتج (لتوافق الشاشات)
  void updateCartQuantity(String productId, int newQuantity) {
    int index = _cart.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (newQuantity <= 0) {
        _cart.removeAt(index);
      } else {
        _cart[index].quantity = newQuantity;
      }
      notifyListeners();
    }
  }

  // إزالة عنصر من السلة عبر معرف المنتج
  void removeFromCart(String productId) {
    _cart.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  Order? placeOrder(String address, String paymentMethod) {
    if (_cart.isEmpty) return null;

    final newOrder = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: List.from(_cart),
      totalAmount: cartTotal,
      date: DateTime.now(),
      paymentMethod: paymentMethod,
      address: address,
      status: OrderStatus.created,
    );

    _orders.insert(0, newOrder);
    _lastOrder = newOrder;
    _cart.clear();
    notifyListeners();
    return newOrder;
  }

  void markAllNotificationsAsRead() {
    for (var n in _notifications!) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void setBottomNavIndex(int i) {}

  void incrementQuantity(CartItem item) {}
}
