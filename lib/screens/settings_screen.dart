import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_state.dart';
import '../theme/app_theme.dart';
import 'mock_info_screens.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الإعدادات',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        elevation: 0.5,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              // --- المظهر ---
              // _buildSectionHeader('المظهر'),
              // SwitchListTile(
              //   title: const Text(
              //     'الوضع الداكن',
              //     style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              //   ),
              //   activeColor: AppTheme.red,
              //   value: appState.isDarkMode,
              //   secondary: Icon(
              //     appState.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              //     color: AppTheme.red,
              //   ),
              //   onChanged: (bool value) {
              //     appState.toggleDarkMode(value);
              //   },
              // ),
              const Divider(height: 32, thickness: 0.5),

              // --- الإشعارات ---
              _buildSectionHeader('الإشعارات'),
              SwitchListTile(
                title: const Text(
                  'إشعارات العروض',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                activeColor: AppTheme.red,
                value: appState.offersNotif,
                secondary: const Icon(Icons.local_offer, color: AppTheme.red),
                onChanged: (bool value) =>
                    appState.toggleNotificationSettings('offer', value),
              ),
              SwitchListTile(
                title: const Text(
                  'المنتجات الجديدة',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                activeColor: AppTheme.red,
                value: appState.newProductsNotif,
                secondary: const Icon(Icons.new_releases, color: AppTheme.red),
                onChanged: (bool value) =>
                    appState.toggleNotificationSettings('new', value),
              ),
              SwitchListTile(
                title: const Text(
                  'حالة الطلب',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                activeColor: AppTheme.red,
                value: appState.orderStateNotif,
                secondary: const Icon(
                  Icons.local_shipping,
                  color: AppTheme.red,
                ),
                onChanged: (bool value) =>
                    appState.toggleNotificationSettings('order', value),
              ),
              SwitchListTile(
                title: const Text(
                  'الخصومات',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                activeColor: AppTheme.red,
                value: appState.discountNotif,
                secondary: const Icon(Icons.discount, color: AppTheme.red),
                onChanged: (bool value) =>
                    appState.toggleNotificationSettings('discount', value),
              ),
              ListTile(
                leading: const Icon(Icons.done_all, color: AppTheme.red),
                title: const Text(
                  'تحديد الكل كمقروء',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.red,
                    fontSize: 15,
                  ),
                ),
                onTap: () {
                  appState.markAllNotificationsAsRead();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text(
                        'تم تحديد الكل كمقروء',
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: isDark
                          ? Colors.grey.shade900
                          : Colors.black,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
              ),

              const Divider(height: 32, thickness: 0.5),

              // --- الخصوصية والأمان ---
              _buildSectionHeader('الخصوصية والأمان'),
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: const Text(
                  'سياسة الخصوصية',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PrivacyPolicyScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.rule),
                title: const Text(
                  'الشروط والأحكام',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TermsScreen()),
                  );
                },
              ),

              const Divider(height: 32, thickness: 0.5),

              // --- معلومات التطبيق ---
              _buildSectionHeader('معلومات التطبيق'),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text(
                  'حول PARIS',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutAppScreen()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text(
                  'مشاركة التطبيق',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.star_rate),
                title: const Text(
                  'تقييم التطبيق',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                onTap: () {},
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    'Version 1.0.0',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppTheme.red,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
