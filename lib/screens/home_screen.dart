import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../core/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/category_circle.dart';
import '../widgets/product_card.dart';
import '../widgets/advanced_hero_slider.dart';
import '../data/mock_data.dart';

// Screens imports
import 'search_screen.dart';
import 'notifications_screen.dart';
import 'category_products_screen.dart';
import 'shoe_types_screen.dart';
import 'best_selling_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceController;
  final PageController _sliderController = PageController();
  int _currentPage = 0;
  Timer? _sliderTimer;

  @override
  void initState() {
    super.initState();

    // إعداد وحدة التحكم الرئيسية بالـ Entrance Animation
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _entranceController.forward();

    // السلايدر التلقائي للمشاهد السلكية بفاصل 2 ثانية
    _sliderTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_sliderController.hasClients) {
        final List<String> sliderImages = [
          'assets/images/banner_1.png',
          'assets/images/banner_2.png',
          'assets/images/banner_3.png',
        ];
        _currentPage = (_currentPage + 1) % sliderImages.length;
        _sliderController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _sliderTimer?.cancel();
    _sliderController.dispose();
    super.dispose();
  }

  // WIDGET BINDER FOR MICRO-INTERACTION BUTTONS
  Widget _buildInteractiveButton({
    required Widget child,
    required VoidCallback onTap,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isPressed = false;
        return GestureDetector(
          onTapDown: (_) => setState(() => isPressed = true),
          onTapUp: (_) {
            setState(() => isPressed = false);
            onTap();
          },
          onTapCancel: () => setState(() => isPressed = false),
          child: AnimatedScale(
            scale: isPressed ? 0.94 : 1.0,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> sliderImages = [
      'assets/images/banner_1.png',
      'assets/images/banner_2.png',
      'assets/images/banner_3.png',
    ];

    return CustomScrollView(
      physics: const ClampingScrollPhysics(),
      slivers: [
        // ==================== APP BAR ====================
        SliverAppBar(
          floating: false,
          pinned: true,
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          toolbarHeight: 60,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Container(
              color: Colors.black.withOpacity(0.08),
              height: 1.0,
            ),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Hero(
                    tag: 'app_logo',
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 32,
                      width: 32,
                      fit: BoxFit.contain,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(width: 8),
              const Text(
                    'PARIS',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      letterSpacing: 1.2,
                      color: AppTheme.red,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 100.ms)
                  .slideX(begin: -0.1, curve: Curves.easeOut),
            ],
          ),
          centerTitle: true,
          leading: _buildInteractiveButton(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
            child: Icon(
              Icons.search,
              color: Theme.of(context).iconTheme.color,
              size: 22,
            ),
          ).animate().fadeIn(duration: 300.ms),
          actions: [
            Consumer<AppState>(
              builder: (context, appState, child) {
                final unreadCount = appState.unreadNotificationsCount ?? 0;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    _buildInteractiveButton(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationsScreen(),
                          ),
                        );
                      },
                      child: Icon(
                        Icons.notifications_none,
                        color: Theme.of(context).iconTheme.color,
                        size: 22,
                      ),
                    ),
                    if (unreadCount > 0)
                      Positioned(
                        top: 10,
                        right: 10,
                        child:
                            Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: const BoxDecoration(
                                    color: AppTheme.red,
                                    shape: BoxShape.circle,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 14,
                                    minHeight: 14,
                                  ),
                                  child: Text(
                                    '$unreadCount',
                                    style: const TextStyle(
                                      color: AppTheme.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                )
                                .animate()
                                .scale(
                                  duration: 300.ms,
                                  curve: Curves.elasticOut,
                                )
                                .shimmer(duration: 1000.ms, delay: 500.ms),
                      ),
                  ],
                );
              },
            ).animate().fadeIn(duration: 300.ms),
          ],
        ),

        // ==================== MAIN CONTENT ====================
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // 1. HERO SLIDER BANNER WITH CINEMATIC SCALE & PARALLAX EFFECT
              AdvancedHeroSlider(
                    imagePaths: sliderImages,
                    controller: _sliderController,
                  )
                  .animate()
                  .fadeIn(duration: 700.ms, delay: 150.ms)
                  .scale(
                    begin: const Offset(0.97, 0.97),
                    end: const Offset(1.0, 1.0),
                    duration: 700.ms,
                    curve: Curves.easeOutCubic,
                  ),

              const SizedBox(height: 24),
              Divider(
                color: Colors.black.withOpacity(0.06),
                thickness: 1,
                height: 1,
              ),
              const SizedBox(height: 16),

              // 2. CATEGORIES HEADER SECTION
              Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'تسوق  الفئة',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _buildInteractiveButton(
                          onTap: () {},
                          child: const Text(
                            'عرض الكل',
                            style: TextStyle(
                              color: AppTheme.red,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 200.ms)
                  .slideY(begin: 0.1, curve: Curves.easeOut),

              const SizedBox(height: 12),

              // 3. CATEGORIES STAGGERED HORIZONTAL LIST
              SizedBox(
                height: 95,
                child: AnimationLimiter(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: MockData.categories.length,
                    itemBuilder: (context, index) {
                      final cat = MockData.categories[index];
                      return AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        child: SlideAnimation(
                          horizontalOffset: 40.0,
                          child: FadeInAnimation(
                            child: _buildInteractiveButton(
                              onTap: () {
                                if (cat.id == 'shoes') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const ShoeTypesScreen(),
                                    ),
                                  );
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          CategoryProductsScreen(category: cat),
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: CategoryCircle(category: cat),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 16),
              Divider(
                color: Colors.black.withOpacity(0.06),
                thickness: 1,
                height: 1,
              ),
              const SizedBox(height: 16),

              // 4. BEST SELLERS HEADER SECTION
              Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'الأكثر طلباً',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _buildInteractiveButton(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const BestSellingScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'عرض المزيد',
                            style: TextStyle(
                              color: AppTheme.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 300.ms)
                  .slideY(begin: 0.1, curve: Curves.easeOut),

              const SizedBox(height: 12),

              // 5. PRODUCTS STAGGERED GRID VIEW WITH HERO & MICRO-INTERACTIONS
              Consumer<AppState>(
                builder: (context, appState, child) {
                  final bestSellers = appState.products
                      .where((p) => p.isBestSeller)
                      .take(6)
                      .toList();

                  if (bestSellers.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 30),
                      child: Center(
                        child: Text(
                          'لا توجد منتجات متاحة حالياً',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: AnimationLimiter(
                      child: GridView.builder(
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.63,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemCount: bestSellers.length,
                        itemBuilder: (context, index) {
                          final product = bestSellers[index];
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 500),
                            columnCount: 2,
                            child: SlideAnimation(
                              verticalOffset: 35.0,
                              child: FadeInAnimation(
                                child: _buildInteractiveButton(
                                  onTap: () {},
                                  child: ProductCard(product: product),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ],
    );
  }
}
