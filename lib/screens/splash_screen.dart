import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'auth_screen.dart'; // استيراد صفحة تسجيل الدخول الخاصة بك

class AppTheme {
  static const Color white = Colors.white;
  static const Color black = Color(0xFF121212);
  static const Color red = Color(0xFFE50914);
  static const Color blueAccent = Color(0xFF2979FF);
  static const Color surfaceGrey = Color(0xFFF8F9FA);
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _sliderTimer;

  final List<Map<String, String>> _slides = [
    {
      'title': 'أهلاً بك في عالم الفخامة',
      'subtitle': 'اكتشف أرقى صيحات الموضة بتصميم استثنائي',
    },
    {
      'title': 'أزياء لكل المناسبات',
      'subtitle': 'قطع فريدة تعبر عن شخصيتك وتزيدك تألقاً',
    },
    {
      'title': 'تجربة تسوق بلا حدود',
      'subtitle': 'سلة ذكية، دفع آمن، وتوصيل سريع حتى باب منزلك',
    },
  ];

  @override
  void initState() {
    super.initState();
    _sliderTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentPage + 1) % _slides.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _sliderTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // الانتقال إلى AuthScreen الموجودة لديك في ملف auth_screen.dart
  void _navigateToLogin(BuildContext context) {
    _sliderTimer?.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AuthScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SizedBox.expand(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 1. الشعار في منتصف الشاشة بشكل دائري ومائي وشفاف
            Opacity(
              opacity: 0.05,
              child:
                  Container(
                        width: size.width * 0.85,
                        height: size.width * 0.85,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/images/logo.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .scale(
                        duration: 6.seconds,
                        begin: const Offset(1, 1),
                        end: const Offset(1.12, 1.12),
                      ),
            ),

            // 2. نقوش خلفية هندسية مميزة وناعمة
            Positioned(
              top: -100,
              right: -70,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.blueAccent.withOpacity(0.08),
                      AppTheme.blueAccent.withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -80,
              left: -60,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.red.withOpacity(0.06),
                      AppTheme.red.withOpacity(0.0),
                    ],
                  ),
                ),
              ),
            ),

            // 3. المحتوى الأساسي الذي يملأ الشاشة
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // القسم العلوي: الشعار الرئيسي والعنوان بطابع راقي
                    Column(
                      children: [
                        const SizedBox(height: 12),
                        Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppTheme.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.black.withOpacity(0.08),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                                border: Border.all(
                                  color: AppTheme.red.withOpacity(0.15),
                                  width: 1.5,
                                ),
                              ),
                              child: Image.asset(
                                'assets/images/logo.png',
                                height: 65,
                                width: 65,
                                fit: BoxFit.contain,
                              ),
                            )
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .scale(delay: 200.ms, curve: Curves.easeOutBack),

                        const SizedBox(height: 14),

                        const Text(
                              'متجر باريس',
                              style: TextStyle(
                                color: AppTheme.black,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            )
                            .animate()
                            .slideY(begin: 0.4, end: 0, duration: 500.ms)
                            .fadeIn(),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 25,
                              height: 1.5,
                              color: AppTheme.red.withOpacity(0.3),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Icon(
                                Icons.diamond_rounded,
                                size: 14,
                                color: AppTheme.red,
                              ),
                            ),
                            Container(
                              width: 25,
                              height: 1.5,
                              color: AppTheme.red.withOpacity(0.3),
                            ),
                          ],
                        ).animate().fadeIn(delay: 300.ms),
                      ],
                    ),

                    const Spacer(),

                    // القسم السفلي: السلايدات الكبيرة + الميزات + الزر
                    Column(
                      children: [
                        // السلايدات المتحركة فوق الميزات بتصميم بطاقة نظيفة
                        Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceGrey,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: AppTheme.black.withOpacity(0.04),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 65,
                                    child: PageView.builder(
                                      controller: _pageController,
                                      itemCount: _slides.length,
                                      onPageChanged: (index) {
                                        setState(() {
                                          _currentPage = index;
                                        });
                                      },
                                      itemBuilder: (context, index) {
                                        final slide = _slides[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20.0,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                slide['title']!,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  color: AppTheme.black,
                                                  fontSize: 16.5,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                slide['subtitle']!,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: AppTheme.black
                                                      .withOpacity(0.6),
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(
                                      _slides.length,
                                      (index) => AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 3,
                                        ),
                                        width: _currentPage == index ? 22 : 6,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: _currentPage == index
                                              ? AppTheme.red
                                              : AppTheme.black.withOpacity(
                                                  0.12,
                                                ),
                                          borderRadius: BorderRadius.circular(
                                            3,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 400.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 16),

                        // الميزات الثلاث بتصميم متناسق
                        Row(
                              children: [
                                _buildFeatureCard(
                                  Icons.verified_outlined,
                                  'جودة مضمونة',
                                ),
                                const SizedBox(width: 10),
                                _buildFeatureCard(
                                  Icons.local_shipping_outlined,
                                  'شحن سريع',
                                ),
                                const SizedBox(width: 10),
                                _buildFeatureCard(
                                  Icons.headset_mic_outlined,
                                  'دعم 24/7',
                                ),
                              ],
                            )
                            .animate()
                            .fadeIn(delay: 500.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 24),

                        // زر ابدأ التسوق الآن (ينقل لصفحة AuthScreen)
                        Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppTheme.black, AppTheme.red],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.red.withOpacity(0.3),
                                blurRadius: 18,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                            ),
                            onPressed: () => _navigateToLogin(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text(
                                  'ابدأ التسوق الآن',
                                  style: TextStyle(
                                    color: AppTheme.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  color: AppTheme.white,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ).animate().slideY(
                          begin: 1.5,
                          end: 0,
                          duration: 800.ms,
                          curve: Curves.easeOutBack,
                        ),

                        const SizedBox(height: 8),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: AppTheme.surfaceGrey,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.black.withOpacity(0.03)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.015),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: AppTheme.red),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.black,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
