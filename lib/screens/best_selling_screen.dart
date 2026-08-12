import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';

class BestSellingScreen extends StatelessWidget {
  const BestSellingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.greyScaffold, // توحيد لون الخلفية مع باقي التطبيق
      appBar: AppBar(
        title: const Text('الأكثر طلباً'),
        centerTitle: true,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final bestSellers = appState.products.where((p) => p.isBestSeller).toList();

          // التعامل مع حالة عدم وجود منتجات أكثر طلباً
          if (bestSellers.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.local_fire_department_outlined,
                    size: 64,
                    color: AppTheme.greyText,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'لا توجد منتجات أكثر طلباً حالياً',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.greyText,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'يرجى التحقق مرة أخرى لاحقاً',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.greyText,
                    ),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.6,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: bestSellers.length,
            itemBuilder: (context, index) {
              return ProductCard(product: bestSellers[index]);
            },
          );
        },
      ),
    );
  }
}