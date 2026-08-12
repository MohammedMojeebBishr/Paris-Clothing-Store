import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_state.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';

// شاشة مخصصة تعرض قائمة أنواع الأحذية داخل قسم "أحذية".
class ShoeTypesScreen extends StatelessWidget {
  const ShoeTypesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أنواع الأحذية'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.86,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemCount: MockData.shoeTypes.length,
          itemBuilder: (context, index) {
            final shoeType = MockData.shoeTypes[index];
            return AnimatedScale(
              duration: const Duration(milliseconds: 180),
              scale: 1,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ShoeTypeProductsScreen(shoeType: shoeType),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Theme.of(context).dividerColor,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 5,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Image.asset(
                            shoeType.image,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppTheme.greyDivider,
                                child: const Center(
                                  child: Icon(Icons.image_not_supported),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            shoeType.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// شاشة تعرض منتجات محددة حسب نوع الحذاء.
class ShoeTypeProductsScreen extends StatelessWidget {
  final ShoeType shoeType;

  const ShoeTypeProductsScreen({Key? key, required this.shoeType})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(shoeType.title), centerTitle: true),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final shoes = appState.products
              .where(
                (p) =>
                    p.productType == ProductCategoryType.shoes &&
                    p.shoeType == shoeType.id,
              )
              .toList();

          if (shoes.isEmpty) {
            return const Center(
              child: Text('لا توجد منتجات حالياً في هذا النوع.'),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: shoes.length,
            itemBuilder: (context, index) => ProductCard(product: shoes[index]),
          );
        },
      ),
    );
  }
}