import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_state.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/product_card.dart';

class CategoryProductsScreen extends StatelessWidget {
  final Category category;

  const CategoryProductsScreen({Key? key, required this.category})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.greyScaffold, // توحيد لون الخلفية
      appBar: AppBar(
        title: Text(
          category.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          // فلترة المنتجات استناداً للـ categoryId
          final catProducts = appState.products
              .where((p) => p.categoryId == category.id)
              .toList();

          // حالة عدم وجود منتجات في هذا القسم
          if (catProducts.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppTheme.red.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.category_outlined,
                        size: 64,
                        color: AppTheme.red,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'لا توجد منتجات في هذا القسم حالياً',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'نعمل على إضافة منتجات جديدة قريباً، تفقدهم لاحقاً!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: AppTheme.greyText),
                    ),
                  ],
                ),
              ),
            );
          }

          // عرض المنتجات بشكل شبكي (GridView)
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: catProducts.length,
            itemBuilder: (context, index) {
              return ProductCard(product: catProducts[index]);
            },
          );
        },
      ),
    );
  }
}
