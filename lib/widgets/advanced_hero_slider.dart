import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:async';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

// سلايدر متقدم يعرض المنتج الفعلي بالمنتصف، وجزءاً من المنتجات على الأطراف لإعطاء تجربة مستخدم فخمة
class AdvancedHeroSlider extends StatefulWidget {
  const AdvancedHeroSlider({Key? key, List<String>? imagePaths, required PageController controller}) : super(key: key);

  @override
  State<AdvancedHeroSlider> createState() => _AdvancedHeroSliderState();
}

class _AdvancedHeroSliderState extends State<AdvancedHeroSlider> {
  // استخدام ViewportFraction بقيمة 0.85 لجعل السلايدات الجانبية تظهر ولو بشكل جزئي
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentSlide = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // تحريك آلي كل 3 ثوانٍ بشكل سلس
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentSlide < MockData.sliderImages.length - 1) {
        _currentSlide++;
      } else {
        _currentSlide = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentSlide,
          duration: const Duration(milliseconds: 600), // انتقال ناعم
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final sliderHeight = (width * 0.45).clamp(160.0, 260.0).toDouble();

    return SizedBox(
      height: sliderHeight,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (int page) => setState(() => _currentSlide = page),
            itemCount: MockData.sliderImages.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.15)).clamp(0.0, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) *
                          (sliderHeight * 0.88),
                      width: Curves.easeOut.transform(value) *
                          MediaQuery.of(context).size.width *
                          0.90,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: MockData.sliderImages[index].startsWith('assets/')
                        ? Image.asset(
                            MockData.sliderImages[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              color: Theme.of(context).dividerColor,
                            ),
                          )
                        : CachedNetworkImage(
                            imageUrl: MockData.sliderImages[index],
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: Theme.of(context).dividerColor,
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: Theme.of(context).dividerColor,
                              child: const Icon(Icons.error, color: Colors.red),
                            ),
                          ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 14,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                MockData.sliderImages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentSlide == index ? 26 : 8,
                  height: 7,
                  decoration: BoxDecoration(
                    color: _currentSlide == index
                        ? AppTheme.blueAccent
                        : Colors.white.withOpacity(0.72),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}