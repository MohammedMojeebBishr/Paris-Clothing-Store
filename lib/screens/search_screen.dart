import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_state.dart';
import '../widgets/product_card.dart';
import '../theme/app_theme.dart';

// شاشة البحث الفوري والسريع
class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'ابحث عن عطر، دريس، أو حذاء...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color),
          ),
          style: TextStyle(color: Theme.of(context).primaryColor),
          // البحث الفوري عند التغيير وتحديث حالة الواجهة لعرض الشاشة المناسبة
          onChanged: (val) {
            setState(() {});
            context.read<AppState>().searchProducts(val);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              setState(() {
                _searchController.clear();
              });
              context.read<AppState>().searchProducts('');
            },
          )
        ],
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final results = appState.searchResults;
          
          if (_searchController.text.trim().isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.search, size: 80, color: AppTheme.greyText),
                  SizedBox(height: 16),
                  Text('اكتب شيئاً للبحث...', style: TextStyle(color: AppTheme.greyText, fontSize: 16)),
                ],
              ),
            );
          }
          
          if (results.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(Icons.search_off, size: 80, color: AppTheme.greyText),
                   SizedBox(height: 16),
                   Text('لم يتم العثور على أي منتج!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            );
          }

          // عرض سريع ومحسن باستخدام Grid
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: results.length,
            itemBuilder: (context, index) {
              return ProductCard(product: results[index]);
            },
          );
        },
      ),
    );
  }
}