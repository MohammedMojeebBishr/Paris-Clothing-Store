import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_state.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

// شاشة تتبع الطلب باستخدام Timeline بصري احترافي
class OrderTrackingScreen extends StatelessWidget {
  final String orderId;

  const OrderTrackingScreen({Key? key, required this.orderId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        // إذا لم يكن هناك طلبات مسجلة
        if (appState.orders.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('تتبع الطلب')),
            body: const Center(child: Text('لا يوجد طلبات حالياً', style: TextStyle(color: AppTheme.greyText, fontSize: 16))),
          );
        }
        
        // البحث عن الطلب المطابق للـ orderId، وإذا لم يُوجد يتم استخدام أحدث طلب كخيار احتياطي
        final currentOrder = appState.orders.firstWhere(
          (o) => o.id == orderId,
          orElse: () => appState.orders.first,
        );
        
        return Scaffold(
          appBar: AppBar(
             title: const Text('تتبع الطلب'),
             centerTitle: true,
             leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
             ),
          ),
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // انيميشن نجاح مبسط
                  const Icon(Icons.check_circle, size: 80, color: Colors.green),
                  const SizedBox(height: 16),
                  const Text('تم تأكيد طلبك بنجاح!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('رقم الطلب: ${currentOrder.id}', style: const TextStyle(color: AppTheme.greyText, fontSize: 16)),
                  const SizedBox(height: 30),
                  
                  // التايم لاين البصري (Visual Timeline)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTimelineStep(context, 'تم إنشاء الطلب', true, true),
                        _buildTimelineStep(context, 'تم تأكيد الطلب', true, true),
                        _buildTimelineStep(context, 'جاري تجهيز الطلب', true, false), // current
                        _buildTimelineStep(context, 'خرج للتوصيل', false, false),
                        _buildTimelineStep(context, 'تم التسليم', false, false, isLast: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: AppTheme.black),
                      ),
                      child: Text('العودة للرئيسية', style: TextStyle(color: Theme.of(context).primaryColor)),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // دالة مساعدة لرسم خط زمني احترافي
  Widget _buildTimelineStep(BuildContext context, String title, bool isDone, bool isPast, {bool isLast = false}) {
    Color nodeColor = isDone ? (isPast ? Colors.green : AppTheme.red) : AppTheme.greyDivider;
    Color textColor = isDone ? (Theme.of(context).brightness == Brightness.dark ? AppTheme.white : AppTheme.black) : AppTheme.greyText;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: nodeColor,
                shape: BoxShape.circle,
              ),
              child: isPast ? const Icon(Icons.check, size: 14, color: AppTheme.white) : const SizedBox(),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isPast ? Colors.green : AppTheme.greyDivider,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
              color: textColor,
            ),
          ),
        )
      ],
    );
  }
}