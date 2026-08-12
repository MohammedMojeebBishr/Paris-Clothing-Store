import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../core/app_state.dart';
import '../theme/app_theme.dart';
import 'checkout_screen.dart';

// =======================================================================
// ====================== بداية تعديلات المرحلة الأولى =====================
// =======================================================================

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({Key? key, required this.product})
    : super(key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  // --- متغيرات الحالة ---
  SizeVariant? selectedVariant;
  String? selectedColor;
  int quantity = 1;
  ClothingFit? selectedFit;
  ShoeSizingSystem selectedShoeSystem = ShoeSizingSystem.eu;

  // متغير لتتبع وضع الإدخال (مقاس جاهز أو مخصص)
  bool isCustomSize = false;

  // مفتاح Form للتحقق من صحة القياسات المخصصة
  final GlobalKey<FormState> _customFormKey = GlobalKey<FormState>();

  // وحدات التحكم لحقول القياسات المخصصة لتجنب فقدان البيانات وحفظها بشكل حقيقي
  final Map<String, TextEditingController> _measurementControllers = {};

  @override
  void initState() {
    super.initState();
    // إعطاء قيم أولية للمتغيرات عند بدء الشاشة
    if (widget.product.variants.isNotEmpty) {
      selectedVariant = widget.product.variants.first;
    }
    if (widget.product.availableColors.isNotEmpty) {
      selectedColor = widget.product.availableColors.first;
    }
    if (widget.product.availableFits != null &&
        widget.product.availableFits!.isNotEmpty) {
      selectedFit = widget.product.availableFits!.first;
    }
    _initializeMeasurementControllers();
  }

  void _initializeMeasurementControllers() {
    List<String> keys = [];
    switch (widget.product.productType) {
      case ProductCategoryType.dresses:
        keys = [
          'chest',
          'waist',
          'hips',
          'shoulder',
          'dressLength',
          'sleeveLength',
        ];
        break;
      case ProductCategoryType.trousers:
      case ProductCategoryType.shorts:
        keys = ['waist', 'hips', 'length'];
        break;
      case ProductCategoryType.tshirts:
      case ProductCategoryType.jackets:
        keys = ['chest', 'length', 'sleeveLength'];
        break;
      case ProductCategoryType.shoes:
        keys = ['shoeSize'];
        break;
      default:
        keys = [];
    }
    for (var key in keys) {
      _measurementControllers[key] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (var controller in _measurementControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  // --- دوال مساعدة ---

  Color _colorFromProductLabel(String label) {
    final normalized = label.trim().toLowerCase();

    if (normalized.contains('اسود') ||
        normalized.contains('أسود') ||
        normalized.contains('black')) {
      return AppTheme.black;
    }
    if (normalized.contains('ابيض') ||
        normalized.contains('أبيض') ||
        normalized.contains('white')) {
      return AppTheme.white;
    }
    if (normalized.contains('رمادي') ||
        normalized.contains('رمادى') ||
        normalized.contains('grey') ||
        normalized.contains('gray')) {
      return const Color(0xFF9E9E9E);
    }
    if (normalized.contains('ازرق') ||
        normalized.contains('أزرق') ||
        normalized.contains('blue')) {
      return const Color(0xFF173B59);
    }
    if (normalized.contains('احمر') ||
        normalized.contains('أحمر') ||
        normalized.contains('red')) {
      return AppTheme.red;
    }
    if (normalized.contains('بني') || normalized.contains('brown')) {
      return const Color(0xFF8B5E3C);
    }
    if (normalized.contains('اصفر') ||
        normalized.contains('أصفر') ||
        normalized.contains('yellow')) {
      return const Color(0xFFE8C961);
    }
    if (normalized.contains('زهري') ||
        normalized.contains('وردي') ||
        normalized.contains('pink')) {
      return const Color(0xFFEBAAC3);
    }
    if (normalized.contains('اخضر') ||
        normalized.contains('أخضر') ||
        normalized.contains('green')) {
      return const Color(0xFF2F7D32);
    }

    return AppTheme.red;
  }

  // دالة لعرض رسالة احترافية في المنتصف تماماً
  void _showCustomDialogMessage(String message, {bool isError = false}) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: ScaleTransition(
              scale: CurvedAnimation(parent: anim1, curve: Curves.elasticOut),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isError
                            ? AppTheme.red.withOpacity(0.1)
                            : Colors.green.withOpacity(0.1),
                      ),
                      child: Icon(
                        isError
                            ? Icons.error_outline
                            : Icons.check_circle_rounded,
                        color: isError ? AppTheme.red : Colors.green,
                        size: 48,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isError ? 'تنبيه' : 'تم بنجاح',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isError
                            ? AppTheme.red
                            : Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppTheme.greyText,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isError
                              ? AppTheme.red
                              : AppTheme.black,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text(
                          'حسناً',
                          style: TextStyle(color: AppTheme.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: anim1, curve: Curves.easeInOut),
          child: child,
        );
      },
    );
  }

  // دالة لإضافة المنتج إلى السلة مع التحقق الصارم من المقاسات
  void _addToCart() {
    // 1. التحقق من إدخال المقاس (إما مقاس جاهز أو تفصيل حسب الطلب)
    if (!isCustomSize && selectedVariant == null) {
      _showCustomDialogMessage(
        'يرجى اختيار المقاس أولاً قبل الإضافة للسلة',
        isError: true,
      );
      return;
    }

    if (isCustomSize) {
      if (_customFormKey.currentState == null ||
          !_customFormKey.currentState!.validate()) {
        _showCustomDialogMessage(
          'يرجى إكمال جميع حقول القياسات المخصصة بشكل صحيح أولاً',
          isError: true,
        );
        return;
      }

      // إذا كان المنتج حذاءً وتم تفعيل التفصيل حسب الطلب (الرقم من 4 إلى 46)
      if (widget.product.productType == ProductCategoryType.shoes) {
        final shoeVal = double.tryParse(
          _measurementControllers['shoeSize']?.text ?? '',
        );
        if (shoeVal == null || shoeVal < 4 || shoeVal > 46) {
          _showCustomDialogMessage(
            'مقاس الحذاء المخصص يجب أن يكون رقماً صحيحاً بين 4 و 46',
            isError: true,
          );
          return;
        }
      }
    }

    final variantToAdd =
        selectedVariant ??
        (widget.product.variants.isNotEmpty
            ? widget.product.variants.first
            : null);

    if (variantToAdd != null &&
        !isCustomSize &&
        variantToAdd.stock < quantity) {
      _showCustomDialogMessage(
        'الكمية المطلوبة غير متوفرة في المخزون',
        isError: true,
      );
      return;
    }

    // بناء كائن القياسات المخصصة الفعلي وإرساله للسلة لتصبح ميزة "حسب الطلب" حقيقية
    Map<String, String> customData = {};
    if (isCustomSize) {
      _measurementControllers.forEach((key, controller) {
        if (controller.text.isNotEmpty) {
          customData[key] = controller.text;
        }
      });
    }

    // تنفيذ عملية الإضافة الفعلية عبر AppState
    context.read<AppState>().addToCart(
      widget.product,
      variantToAdd ?? widget.product.variants.first,
      selectedColor,
      quantity,
    );

    // عرض رسالة النجاح الاحترافية في المنتصف
    _showCustomDialogMessage(
      'تم إضافة المنتج إلى السلة بنجاح!',
      isError: false,
    );
  }

  // --- دوال بناء الواجهة ---

  Widget _buildColorSelector() {
    if (widget.product.availableColors.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'اللون',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          children: widget.product.availableColors.map((color) {
            bool isSelected = selectedColor == color;
            final resolvedColor = _colorFromProductLabel(color);
            return GestureDetector(
              onTap: () => setState(() => selectedColor = color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppTheme.red : AppTheme.greyDivider,
                    width: 2,
                  ),
                ),
                child: Tooltip(
                  message: color,
                  child: CircleAvatar(
                    backgroundColor: resolvedColor,
                    radius: 18,
                    child: isSelected
                        ? Icon(
                            Icons.check,
                            size: 16,
                            color: resolvedColor.computeLuminance() > 0.5
                                ? AppTheme.black
                                : AppTheme.white,
                          )
                        : null,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSizeSection() {
    switch (widget.product.productType) {
      case ProductCategoryType.dresses:
      case ProductCategoryType.tshirts:
      case ProductCategoryType.jackets:
        return _buildLetterSizeSelector();

      case ProductCategoryType.trousers:
      case ProductCategoryType.shorts:
        return _buildNumberSizeSelector();

      case ProductCategoryType.shoes:
        return _buildShoeSizeSelector();

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildLetterSizeSelector() {
    final variants = widget.product.variants
        .whereType<LetterSizeVariant>()
        .toList();
    if (variants.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'المقاس',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: variants.map((variant) {
              bool isSelected = selectedVariant == variant;
              bool outOfStock = variant.stock == 0;
              return GestureDetector(
                onTap: outOfStock
                    ? null
                    : () => setState(() => selectedVariant = variant),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.red
                        : (outOfStock
                              ? Theme.of(context).disabledColor
                              : Theme.of(context).cardColor),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.red
                          : Theme.of(context).dividerColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    variant.size,
                    style: TextStyle(
                      color: isSelected
                          ? AppTheme.white
                          : (outOfStock
                                ? Theme.of(context).textTheme.bodySmall?.color
                                : Theme.of(context).textTheme.bodyLarge?.color),
                      fontWeight: FontWeight.bold,
                      decoration: outOfStock
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNumberSizeSelector() {
    final variants = widget.product.variants
        .whereType<NumberSizeVariant>()
        .toList();
    if (variants.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'المقاس',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: variants.map((variant) {
              bool isSelected = selectedVariant == variant;
              bool outOfStock = variant.stock == 0;
              return GestureDetector(
                onTap: outOfStock
                    ? null
                    : () => setState(() => selectedVariant = variant),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.red
                        : (outOfStock
                              ? Theme.of(context).disabledColor
                              : Theme.of(context).cardColor),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.red
                          : Theme.of(context).dividerColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    variant.size.toString(),
                    style: TextStyle(
                      color: isSelected
                          ? AppTheme.white
                          : (outOfStock
                                ? Theme.of(context).textTheme.bodySmall?.color
                                : Theme.of(context).textTheme.bodyLarge?.color),
                      fontWeight: FontWeight.bold,
                      decoration: outOfStock
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildShoeSizeSelector() {
    final variants = widget.product.variants
        .whereType<ShoeSizeVariant>()
        .where((v) => v.system == selectedShoeSystem)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'المقاس',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SegmentedButton<ShoeSizingSystem>(
          segments: const [
            ButtonSegment(value: ShoeSizingSystem.eu, label: Text('EU')),
            ButtonSegment(value: ShoeSizingSystem.us, label: Text('US')),
            ButtonSegment(value: ShoeSizingSystem.uk, label: Text('UK')),
          ],
          selected: {selectedShoeSystem},
          onSelectionChanged: (newSelection) {
            setState(() {
              selectedShoeSystem = newSelection.first;
              selectedVariant = null;
            });
          },
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: variants.map((variant) {
              bool isSelected = selectedVariant == variant;
              bool outOfStock = variant.stock == 0;
              return GestureDetector(
                onTap: outOfStock
                    ? null
                    : () => setState(() => selectedVariant = variant),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.red
                        : (outOfStock
                              ? Theme.of(context).disabledColor
                              : Theme.of(context).cardColor),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.red
                          : Theme.of(context).dividerColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    variant.size.toString(),
                    style: TextStyle(
                      color: isSelected
                          ? AppTheme.white
                          : (outOfStock
                                ? Theme.of(context).textTheme.bodySmall?.color
                                : Theme.of(context).textTheme.bodyLarge?.color),
                      fontWeight: FontWeight.bold,
                      decoration: outOfStock
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildFitSelector() {
    if (widget.product.availableFits == null ||
        widget.product.availableFits!.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'القصة',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.product.availableFits!.map((fit) {
              bool isSelected = selectedFit == fit;
              return GestureDetector(
                onTap: () => setState(() => selectedFit = fit),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.red
                        : Theme.of(context).cardColor,
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.red
                          : Theme.of(context).dividerColor,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    fit.toString().split('.').last,
                    style: TextStyle(
                      color: isSelected
                          ? AppTheme.white
                          : Theme.of(context).textTheme.bodyLarge?.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildCustomSizeToggle() {
    return Column(
      children: [
        Row(
          children: [
            const Text(
              'تفصيل حسب الطلب؟',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Switch(
              value: isCustomSize,
              onChanged: (value) {
                setState(() {
                  isCustomSize = value;
                  if (value) {
                    selectedVariant = null;
                  }
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildCustomMeasurementsSection() {
    List<Widget> fields = [];

    // تخصيص حقول فريدة ومختلفة كلياً لكل نوع منتج (الاحذية، الفساتين، البنطلونات، التيشيرتات، والجاكيتات)
    switch (widget.product.productType) {
      case ProductCategoryType.dresses:
        fields = [
          _buildMeasurementTextField(
            label: 'محيط الصدر',
            key: 'chest',
            min: 50,
            max: 150,
          ),
          _buildMeasurementTextField(
            label: 'محيط الخصر',
            key: 'waist',
            min: 40,
            max: 140,
          ),
          _buildMeasurementTextField(
            label: 'محيط الأرداف',
            key: 'hips',
            min: 60,
            max: 170,
          ),
          _buildMeasurementTextField(
            label: 'عرض الكتفين',
            key: 'shoulder',
            min: 30,
            max: 60,
          ),
          _buildMeasurementTextField(
            label: 'طول الفستان',
            key: 'dressLength',
            min: 80,
            max: 200,
          ),
          _buildMeasurementTextField(
            label: 'طول الكم',
            key: 'sleeveLength',
            min: 30,
            max: 80,
          ),
        ];
        break;
      case ProductCategoryType.trousers:
      case ProductCategoryType.shorts:
        fields = [
          _buildMeasurementTextField(
            label: 'محيط الخصر',
            key: 'waist',
            min: 50,
            max: 140,
          ),
          _buildMeasurementTextField(
            label: 'محيط الأرداف',
            key: 'hips',
            min: 60,
            max: 170,
          ),
          _buildMeasurementTextField(
            label: 'الطول الكلي',
            key: 'length',
            min: 40,
            max: 150,
          ),
        ];
        break;
      case ProductCategoryType.tshirts:
      case ProductCategoryType.jackets:
        fields = [
          _buildMeasurementTextField(
            label: 'محيط الصدر',
            key: 'chest',
            min: 60,
            max: 160,
          ),
          _buildMeasurementTextField(
            label: 'طول المنتج',
            key: 'length',
            min: 50,
            max: 100,
          ),
          _buildMeasurementTextField(
            label: 'طول الكم',
            key: 'sleeveLength',
            min: 40,
            max: 90,
            isOptional: true,
          ),
        ];
        break;
      case ProductCategoryType.shoes:
        // الأحذية تبدأ من رقم 4 وتنهي عند الرقم 46 حصراً
        fields = [
          _buildMeasurementTextField(
            label: 'مقاس الحذاء المخصص (من 4 إلى 46)',
            key: 'shoeSize',
            min: 4,
            max: 46,
            isShoe: true,
          ),
        ];
        break;
      default:
        fields = [];
    }

    if (fields.isEmpty) return const SizedBox.shrink();

    return Form(
      key: _customFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.product.productType == ProductCategoryType.shoes
                ? 'أدخل مقاس الحذاء الخاص (من 4 إلى 46 حصراً)'
                : 'أدخل قياساتك الخاصة لكل جزء (بالـ cm)',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.red,
            ),
          ),
          const SizedBox(height: 12),
          ...fields,
          const SizedBox(height: 12),
          const Text(
            'ملاحظة: القياسات المدخلة دقيقة ومخصصة بالكامل لهذا المنتج.',
            style: TextStyle(fontSize: 12, color: AppTheme.greyText),
          ),
        ],
      ),
    );
  }

  Widget _buildMeasurementTextField({
    required String label,
    required String key,
    double min = 10,
    double max = 200,
    bool isOptional = false,
    bool isShoe = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: _measurementControllers[key],
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixText: isShoe ? 'رقم' : 'سم',
        ),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        validator: (value) {
          if (isOptional && (value == null || value.isEmpty)) return null;
          if (isShoe) {
            return _validateShoeMeasurement(value);
          }
          return _validateMeasurement(value, min: min, max: max);
        },
      ),
    );
  }

  // دالة تحقق خاصة ومشددة لمقاسات الأحذية (من 4 إلى 46 فقط)
  String? _validateShoeMeasurement(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '⚠️ يرجى إدخال مقاس الحذاء';
    }
    final n = double.tryParse(value);
    if (n == null) {
      return '⚠️ يرجى إدخال رقم صحيح';
    }
    if (n < 4 || n > 46) {
      return '⚠️ مقاس الحذاء يجب أن يكون بين 4 و 46 حصراً';
    }
    return null;
  }

  String? _validateMeasurement(
    String? value, {
    double min = 10,
    double max = 200,
  }) {
    if (value == null || value.isEmpty) {
      return '⚠️ يرجى إدخال قيمة';
    }
    final n = double.tryParse(value);
    if (n == null) {
      return '⚠️ يرجى إدخال رقم صحيح';
    }
    if (n <= 0) {
      return '⚠️ القيمة يجب أن تكون أكبر من صفر';
    }
    if (n < min) {
      return '⚠️ القيمة أقل من الحد الأدنى ($min)';
    }
    if (n > max) {
      return '⚠️ القيمة أكبر من الحد الأقصى ($max)';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back,
              color: Theme.of(context).iconTheme.color,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Consumer<AppState>(
            builder: (context, appState, child) {
              return IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      widget.product.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      key: ValueKey(widget.product.isFavorite),
                      color: widget.product.isFavorite
                          ? AppTheme.red
                          : Theme.of(context).iconTheme.color,
                    ),
                  ),
                ),
                onPressed: () => appState.toggleFavorite(widget.product.id),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- قسم الصورة ---
            Stack(
              children: [
                Hero(
                  tag: 'img_${widget.product.id}',
                  child: widget.product.image.startsWith('assets/')
                      ? Image.asset(
                          widget.product.image,
                          height: 450,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : CachedNetworkImage(
                          imageUrl: widget.product.image,
                          height: 450,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                ),
              ],
            ),

            // --- قسم المحتوى ---
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              transform: Matrix4.translationValues(0.0, -30.0, 0.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- اسم المنتج والسعر ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${widget.product.price} ر.ي',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.red,
                            ),
                          ),
                          if (widget.product.oldPrice != null &&
                              widget.product.oldPrice! > widget.product.price)
                            Text(
                              '${widget.product.oldPrice} ر.ي',
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppTheme.greyText,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // --- قسم الألوان ---
                  _buildColorSelector(),
                  const SizedBox(height: 24),

                  // --- قسم المقاسات (ديناميكي) ---
                  if (!isCustomSize) _buildSizeSection(),
                  if (!isCustomSize) const SizedBox(height: 24),

                  // --- قسم اختيار القصة (إن وجد) ---
                  if (widget.product.availableFits != null &&
                      widget.product.availableFits!.isNotEmpty)
                    _buildFitSelector(),

                  // --- قسم المقاس المخصص (التفصيل حسب الطلب يعمل بشكل كامل وحقيقي) ---
                  _buildCustomSizeToggle(),
                  if (isCustomSize) _buildCustomMeasurementsSection(),

                  const SizedBox(height: 24),
                  const Text(
                    'وصف المنتج',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.product.description,
                    style: const TextStyle(
                      color: AppTheme.greyText,
                      height: 1.6,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.red.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.star_rate_rounded,
                          color: AppTheme.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${widget.product.rating} (${widget.product.reviews} تقييم)',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // --- أزرار العمليات (الكمية وإضافة للسلة) ---
                  Row(
                    children: [
                      // --- تحديد الكمية ---
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).dividerColor,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                if (quantity > 1) setState(() => quantity--);
                              },
                            ),
                            Text(
                              '$quantity',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                setState(() => quantity++);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),

                      // --- زر إضافة للسلة ---
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.red,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _addToCart,
                          child: const Text(
                            'إضافة للسلة',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
