import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class CategoryCircle extends StatelessWidget {
  final Category category;
  final VoidCallback? onTap; // إضافة إمكانية الضغط على التصنيف

  const CategoryCircle({
    Key? key,
    required this.category,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDarkMode ? AppTheme.darkDivider : AppTheme.greyDivider,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: _buildCategoryImage(),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 76,
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: isDarkMode ? AppTheme.white : AppTheme.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryImage() {
    // التحقق مما إذا كانت الصورة رابط إنترنت أو مسار محلي
    if (category.image.startsWith('http://') || category.image.startsWith('https://')) {
      return CachedNetworkImage(
        imageUrl: category.image,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: AppTheme.greyDivider.withOpacity(0.3),
        ),
        errorWidget: (context, url, error) => const Icon(
          Icons.image_not_supported,
          size: 28,
          color: AppTheme.greyText,
        ),
      );
    } else {
      return Image.asset(
        category.image,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.image_not_supported,
            size: 28,
            color: AppTheme.greyText,
          );
        },
      );
    }
  }
}