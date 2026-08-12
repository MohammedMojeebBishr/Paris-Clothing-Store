import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_state.dart'; // تأكد أن المسار صحيح لملف الـ AppState لديك
import 'home_screen.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';
import 'account_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  int _currentIndex = 2; // البدء بالرئيسية
  late final AnimationController _animController;
  late final Animation<double> _waveAnimation;

  // تحكم إضافي لحركة النبض والتفاعل على العناصر والزر البارز
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  final List<Widget> _screens = const [
    SettingsScreen(),
    FavoritesScreen(),
    HomeScreen(),
    CartScreen(),
    AccountScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // تعريف حركة تموج بيضاء سلسة ومضيئة
    _waveAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOutCubic),
    );

    // كونترولر إضافي لحركة النبض المرنة عند التبديل
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.elasticOut),
    );

    _animController.forward();
    _pulseController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
      });
      _animController.reset();
      _animController.forward();

      // تشغيل حركة النبض المرنة بسلاسة عند الضغط
      _pulseController.reset();
      _pulseController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final int favoritesCount = appState.favorites.length;

    return Scaffold(
      body: FadeTransition(
        opacity: CurvedAnimation(
          parent: _animController,
          curve: Curves.easeInOut,
        ),
        child: IndexedStack(index: _currentIndex, children: _screens),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        height: 85,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // الشريط الأساسي (الكبسولة السوداء بإطار معدني فضي)
            Container(
              height: 75,
              decoration: BoxDecoration(
                color: const Color(0xFF141414),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(
                  color: Colors.white.withOpacity(0.25),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Stack(
                  children: [
                    // تأثير التموج الأبيض المتحرك خلف الأيقونات عند التبديل
                    AnimatedBuilder(
                      animation: _waveAnimation,
                      builder: (context, child) {
                        return Positioned.fill(
                          child: CustomPaint(
                            painter: WaveEffectPainter(
                              progress: _waveAnimation.value,
                              selectedIndex: _currentIndex,
                            ),
                          ),
                        );
                      },
                    ),
                    // عناصر التنقل الأساسية
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNavItem(
                          icon: Icons.settings_outlined,
                          activeIcon: Icons.settings,
                          label: 'الإعدادات',
                          index: 0,
                          badgeCount: 0,
                        ),
                        _buildNavItem(
                          icon: Icons.favorite_outline,
                          activeIcon: Icons.favorite,
                          label: 'المفضلة',
                          index: 1,
                          badgeCount: favoritesCount,
                        ),
                        // مساحة فارغة في المنتصف للزر البارز
                        const SizedBox(width: 70),
                        _buildNavItem(
                          icon: Icons.shopping_cart_outlined,
                          activeIcon: Icons.shopping_cart,
                          label: 'السلة',
                          index: 3,
                          badgeCount: 0,
                        ),
                        _buildNavItem(
                          icon: Icons.person_outline,
                          activeIcon: Icons.person,
                          label: 'حسابي',
                          index: 4,
                          badgeCount: 0,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // زر الرئيسية (Home) البارز في المنتصف مع ظل أحمر خفيف جداً وهادئ
            Positioned(
              top: -14,
              child: GestureDetector(
                onTap: () => _onItemTapped(2),
                child: ScaleTransition(
                  scale: _currentIndex == 2
                      ? _pulseAnimation
                      : const AlwaysStoppedAnimation(1.0),
                  child: Container(
                    width: 82,
                    height: 82,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFE50914), Color(0xFF1A1A1A)],
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.5),
                        width: 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE50914).withOpacity(
                            0.2,
                          ), // تم تخفيف الشفافية والـ blur ليصبح الظل خفيفاً جداً
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF111111),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin: 26,
                              end: _currentIndex == 2 ? 32 : 28,
                            ),
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.elasticOut,
                            builder: (context, sizeVal, child) {
                              return Icon(
                                _currentIndex == 2
                                    ? Icons.home
                                    : Icons.home_outlined,
                                color: const Color(0xFFE50914),
                                size: sizeVal,
                              );
                            },
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'الرئيسية',
                            style: TextStyle(
                              color: Color(0xFFE50914),
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required int badgeCount,
  }) {
    final bool isSelected = _currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedScale(
                  scale: isSelected ? 1.2 : 1.0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.elasticOut,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: Icon(
                      isSelected ? activeIcon : icon,
                      key: ValueKey<bool>(isSelected),
                      color: isSelected
                          ? const Color(0xFFE50914)
                          : Colors.white70,
                      size: 26,
                    ),
                  ),
                ),
                if (badgeCount > 0)
                  Positioned(
                    right: -8,
                    top: -6,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.elasticOut,
                      builder: (context, scaleVal, child) {
                        return Transform.scale(scale: scaleVal, child: child);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE50914),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFE50914).withOpacity(0.6),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '$badgeCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                fontSize: isSelected ? 11 : 10,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: isSelected ? const Color(0xFFE50914) : Colors.white60,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

// كلاس خاص لرسم تموج الضوء الأبيض المتحرك بين العناصر
class WaveEffectPainter extends CustomPainter {
  final double progress;
  final int selectedIndex;

  WaveEffectPainter({required this.progress, required this.selectedIndex});

  @override
  void paint(Canvas canvas, Size size) {
    double targetX = size.width / 2;
    if (selectedIndex == 4)
      targetX = size.width * 0.10;
    else if (selectedIndex == 1)
      targetX = size.width * 0.30;
    else if (selectedIndex == 3)
      targetX = size.width * 0.70;
    else if (selectedIndex == 0)
      targetX = size.width * 0.90;

    final Paint paint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              Colors.white.withOpacity(0.35 * (1.0 - progress)),
              Colors.white.withOpacity(0.0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(targetX, size.height / 2),
              radius: 45 + (progress * 60),
            ),
          );

    canvas.drawCircle(
      Offset(targetX, size.height / 2),
      45 + (progress * 60),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant WaveEffectPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.selectedIndex != selectedIndex;
  }
}
