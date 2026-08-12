import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:app1/main.dart';
import 'package:app1/core/app_state.dart';
import 'package:app1/data/mock_data.dart';
import 'package:app1/screens/auth_screen.dart';

void main() {
  testWidgets('Paris Store App load test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => AppState(prefs))],
        child: const ParisStoreApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('auth form validates required fields', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => AppState(prefs))],
        child: const MaterialApp(
          locale: Locale('ar', 'AE'),
          home: AuthScreen(),
        ),
      ),
    );

    final loginButton = find.widgetWithText(ElevatedButton, 'تسجيل الدخول');
    await tester.ensureVisible(loginButton);
    await tester.pumpAndSettle();
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    expect(find.text('يرجى إدخال البريد الإلكتروني'), findsOneWidget);
    expect(find.text('يرجى إدخال كلمة المرور'), findsOneWidget);
  });

  testWidgets('mock catalog uses local assets for categories and sliders', (
    WidgetTester tester,
  ) async {
    expect(
      MockData.categories.first.image,
      contains('assets/images/categories/'),
    );
    expect(MockData.categories.first.image, contains('men.jpg'));
    expect(MockData.sliderImages.length, 3);
    expect(MockData.products.first.image, contains('assets/images'));
    expect(
      MockData.products.where((product) => product.categoryId == 'men').length,
      15,
    );
    expect(
      MockData.products
          .where((product) => product.categoryId == 'women')
          .length,
      15,
    );
    expect(
      MockData.products.where((product) => product.categoryId == 'boys').length,
      15,
    );
    expect(
      MockData.products
          .where((product) => product.categoryId == 'girls')
          .length,
      15,
    );
    expect(
      MockData.products
          .where(
            (product) =>
                product.categoryId == 'shoes' && product.shoeType == 'men',
          )
          .length,
      6,
    );
    expect(
      MockData.products
          .where(
            (product) =>
                product.categoryId == 'shoes' && product.shoeType == 'women',
          )
          .length,
      6,
    );
    expect(
      MockData.products
          .where(
            (product) =>
                product.categoryId == 'shoes' && product.shoeType == 'girls',
          )
          .length,
      6,
    );
    expect(
      MockData.products
          .where(
            (product) =>
                product.categoryId == 'shoes' && product.shoeType == 'boys',
          )
          .length,
      6,
    );
    expect(
      MockData.products
          .where(
            (product) =>
                product.categoryId == 'shoes' && product.shoeType == 'sports',
          )
          .length,
      6,
    );
  });
}
