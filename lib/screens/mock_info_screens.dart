import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/app_state.dart';
import '../theme/app_theme.dart';
import 'order_tracking_screen.dart';

// ------------------------------------
// 1. Privacy Policy
// ------------------------------------
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('سياسة الخصوصية'), centerTitle: true),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isDark
                      ? AppTheme.red.withOpacity(0.45)
                      : AppTheme.red.withOpacity(0.22),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'السياسة والخصوصية',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'نحن في متجر باريس نقدر خصوصيتك ونسعى إلى تقديم تجربة تسوق آمنة واحترافية داخل التطبيق. سياسة الخصوصية هذه تُوضح كيفية التعامل مع بياناتك المرتبطة بالتسجيل، الطلبات، وسجل التصفح داخل الواجهة التجريبية الحالية.',
                    style: TextStyle(height: 1.85, fontSize: 15),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'جمع المعلومات',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'في النسخة الحالية، يتم استخدام بيانات تجريبية داخل التطبيق، بما في ذلك معلومات تسجيل الدخول الأولية وعناوين الطلبات الوهمية. لا يتم إرسال أي بيانات خارجية أو حفظها في قاعدة بيانات حقيقية في هذا المشروع.',
                    style: TextStyle(height: 1.75, fontSize: 14),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'حماية المعلومات',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'نحن نحافظ على واجهة المستخدم وتجربة التصفح دون كشف معلومات حساسة. يتم التعامل مع البيانات داخل التطبيق بما يضمن المحافظة على تجربة آمنة وسهلة للعميل.',
                    style: TextStyle(height: 1.75, fontSize: 14),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'الملفات والطلب',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'يمكن للمستخدم مراجعة المنتجات، السلة، المفضلة، وملفات الطلبات داخل التطبيق. يتم عرض هذا المحتوى بشكل تجريبي وفق نظام Front-End فقط.',
                    style: TextStyle(height: 1.75, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------
// 2. Terms & Conditions
// ------------------------------------
class TermsScreen extends StatelessWidget {
  const TermsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('الشروط والأحكام'), centerTitle: true),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isDark
                      ? AppTheme.red.withOpacity(0.45)
                      : AppTheme.red.withOpacity(0.22),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'شروط استخدام التطبيق',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'مرحباً بك في متجر باريس. يهدف التطبيق إلى عرض المنتجات والخدمات والخيارات المرتبطة بالتسوق عبر واجهة تجريبية داخل المشروع الحالي.',
                    style: TextStyle(height: 1.85, fontSize: 15),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'الأهلية',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'يجب أن يكون المستخدم قادراً على استخدام التطبيق وفق القواعد الحالية، مع الالتزام بالكتابة الصحيحة للبيانات المطلوبة في الطلبات.',
                    style: TextStyle(height: 1.75, fontSize: 14),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'الطلب والتوصيل',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'يتم تعريف الطلبات داخل التطبيق بصياغة تجريبية، ويمكن تفعيل عملية الشراء بعد تسجيل الدخول أو إنشاء حساب. التوصيل والخدمة الرسمية غير مطبقة داخل Front-End الحالي.',
                    style: TextStyle(height: 1.75, fontSize: 14),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'التغيير',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: AppTheme.red,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'يمكن تحديث التطبيق، واجهاته، والمنتجات الموجودة فيه من وقت لآخر دون إشعار مسبق، مع الحفاظ على هوية المتجر الحالية.',
                    style: TextStyle(height: 1.75, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------
// 3. About
// ------------------------------------
class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('حول التطبيق'), centerTitle: true),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.red.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(90),
                    border: Border.all(
                      color: isDark
                          ? AppTheme.white.withOpacity(0.16)
                          : AppTheme.red.withOpacity(0.26),
                    ),
                  ),
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 88,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'PARIS',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'متجر أزياء وتجربة تسوق',
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 2,
                    color: AppTheme.greyText,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).cardColor, // تم تصحيح الخصائص واستخدام cardColor المعتمدة
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark
                          ? AppTheme.red.withOpacity(0.42)
                          : AppTheme.red.withOpacity(0.2),
                    ),
                  ),
                  child: const Text(
                    'تطبيق PARIS هو واجهة متجر إلكتروني احترافي لعرض المنتجات، الأقسام، المفضلة، السلة، وأساليب الطلب داخل نظام Front-End تجريبي.',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.75, fontSize: 15),
                  ),
                ),
                const SizedBox(height: 28),
                const Text('Version 1.0.0', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 16),
                const Text(
                  '© 2026 PARIS',
                  style: TextStyle(fontSize: 14, color: AppTheme.greyText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------
// 4. Support Screen (المحدثة بتصميم أنيق وجذاب)
// ------------------------------------
class SupportScreen extends StatelessWidget {
  const SupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'تواصل معنا والدعم',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // بطاقة الترحيب العلوية
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [AppTheme.red.withOpacity(0.3), AppTheme.black]
                      : [AppTheme.red.withOpacity(0.1), Colors.white],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isDark
                      ? AppTheme.red.withOpacity(0.5)
                      : AppTheme.red.withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.red,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.headset_mic_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'نحن هنا لمساعدتك!',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'تواصل معنا عبر منصاتنا أو راسلنا مباشرة وسنتجاوب معك في أقرب وقت.',
                          style: TextStyle(
                            color: AppTheme.greyText,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'وسائل التواصل الاجتماعي والاتصال',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.red,
              ),
            ),
            const SizedBox(height: 12),

            // شبكة أزرار التواصل الاجتماعي والاتصال بتصميم عصري
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.5,
              children: [
                _buildContactButton(
                  context,
                  'assets/images/support/whatsapp.png',
                  'واتساب',
                  'https://wa.me/966500000000?text=مرحباً، أود الاستفسار عن منتجات المتجر',
                ),
                _buildContactButton(
                  context,
                  'assets/images/support/phone.png',
                  'اتصال هاتفي',
                  'tel:+967782807337', // رابط الاتصال الهاتف الوهمي
                ),
                _buildContactButton(
                  context,
                  'assets/images/support/instagram.png',
                  'انستغرام',
                  'https://instagram.com/your_username_mock',
                ),
                _buildContactButton(
                  context,
                  'assets/images/support/facebook.png',
                  'فيسبوك',
                  'https://facebook.com/your_profile_mock',
                ),
                _buildContactButton(
                  context,
                  'assets/images/support/telegram.png',
                  'تلجرام',
                  'https://t.me/your_username_mock',
                ),
                _buildContactButton(
                  context,
                  'assets/images/support/email.png',
                  'البريد الإلكتروني',
                  'mailto:mhmdbshralsamt@gmail.com',
                ),
              ],
            ),

            const SizedBox(height: 30),
            const Text(
              'إرسال رسالة مباشرة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.red,
              ),
            ),
            const SizedBox(height: 12),

            // نموذج مراسلة رسمي واحترافي
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.red.withOpacity(0.25), // حدود بلون هادئ ومميز
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // رأسية النموذج الرسمية
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.mail_outline_rounded,
                          color: AppTheme.red,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'مراسلة الإدارة رسمياً',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'نستقبل استفساراتكم وشكاويكم على مدار الساعة',
                            style: TextStyle(
                              color: AppTheme.greyText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // حقل عنوان الرسالة مع أيقونة
                  TextFormField(
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      labelText: 'عنوان أو موضوع الرسالة',
                      prefixIcon: const Icon(
                        Icons.subject_rounded,
                        color: AppTheme.red,
                        size: 20,
                      ),
                      filled: true,
                      fillColor: Theme.of(context).scaffoldBackgroundColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppTheme.greyDivider.withOpacity(0.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppTheme.red,
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // حقل محتوى الرسالة
                  TextFormField(
                    textDirection: TextDirection.rtl,
                    minLines: 4,
                    maxLines: 5,
                    decoration: InputDecoration(
                      labelText: 'تفاصيل الرسالة أو الاستفسار...',
                      alignLabelWithHint: true,
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(
                          bottom: 70,
                        ), // محاذاة الأيقونة للأعلى في الحقول الطويلة
                        child: Icon(
                          Icons.edit_note_rounded,
                          color: AppTheme.red,
                          size: 22,
                        ),
                      ),
                      filled: true,
                      fillColor: Theme.of(context).scaffoldBackgroundColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppTheme.greyDivider.withOpacity(0.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppTheme.red,
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // زر الإرسال بتصميم رسمي وبارز
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'تم إرسال رسالتكم الرسمية بنجاح، شكراً لتواصلكم معنا.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.send_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'إرسال الرسالة الرسمية',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.red,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 40),
            const Text(
              'الأسئلة الشائعة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.red,
              ),
            ),
            const SizedBox(height: 8),
            _buildFaqTile(
              'كيف أختار المقاس المناسب؟',
              'يمكنك مراجعة تفاصيل المقاسات في صفحة المنتج واختيار المقاس المناسب حسب قياساتك.',
            ),
            _buildFaqTile(
              'هل يمكن طلب مقاس مخصص؟',
              'نعم، يمكنك تفعيل المقاس المخصص داخل صفحة تفاصيل المنتج وتعبئة القياسات اليدوية.',
            ),
            _buildFaqTile(
              'ما هي طرق الدفع المتاحة؟',
              'الدفع عند الاستلام، حساب جيب، حساب الكريمي، One Cash، وفيزا كارد.',
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildContactButton(
    BuildContext context,
    String imagePath,
    String title,
    String destination,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () async {
        final uri = Uri.parse(destination);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('لا يمكن فتح رابط $title')));
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.black.withOpacity(0.6) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: isDark
                ? AppTheme.white.withOpacity(0.15)
                : AppTheme.red.withOpacity(0.15),
          ),
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // صورة الأيقونة الحقيقية من المجلدات المحددة
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                width: 28,
                height: 28,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 28,
                    height: 28,
                    color: AppTheme.red.withOpacity(0.12),
                    child: const Icon(
                      Icons.broken_image,
                      size: 16,
                      color: AppTheme.red,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: isDark ? AppTheme.white : AppTheme.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildFaqTile(String question, String answer) {
    return ExpansionTile(
      title: Text(
        question,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          alignment: Alignment.centerRight,
          child: Text(
            answer,
            style: const TextStyle(color: AppTheme.greyText, height: 1.5),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------
// 5. Payment Methods
// ------------------------------------
class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طرق الدفع')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPaymentMock(
            'الدفع عند الاستلام',
            'assets/images/payment/cash.png',
            'الدفع عند توصيل الطلب',
          ),
          _buildPaymentMock(
            'جيب Jib',
            'assets/images/payment/jawali_dummy.png',
            '557751875668',
          ),
          _buildPaymentMock(
            'الكريمي - ام فلوس',
            'assets/images/payment/kuraimi_dummy.png',
            '828485643563',
          ),
          _buildPaymentMock(
            'One Cash',
            'assets/images/payment/onecash_dummy.png',
            '78064367465',
          ),
          _buildPaymentMock(
            'فيزا كارد',
            'assets/images/payment/visa_dummy.png',
            '825645368486',
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMock(String name, String imagePath, String cardLabel) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: SizedBox(
          width: 44,
          height: 44,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppTheme.red.withOpacity(0.12),
                  child: const Icon(Icons.image, color: AppTheme.red),
                );
              },
            ),
          ),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          name == 'الدفع عند الاستلام' ? cardLabel : 'رقم الحساب: $cardLabel',
        ),
        trailing: const Icon(Icons.check_circle_outline, color: AppTheme.red),
      ),
    );
  }
}

// ------------------------------------
// 6. Addresses Screen
// ------------------------------------
class AddressesScreen extends StatelessWidget {
  const AddressesScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('العناوين المحفوظة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppTheme.red),
            ),
            child: const ListTile(
              leading: Icon(Icons.location_on, color: AppTheme.red),
              title: Text(
                'المنزل (افتراضي)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('اليمن - صنعاء - شارع حدة\nبجوار مول...'),
              trailing: Icon(Icons.edit),
              isThreeLine: true,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.red,
        child: const Icon(Icons.add, color: AppTheme.white),
      ),
    );
  }
}

// ------------------------------------
// 7. Orders Screen
// ------------------------------------
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلباتي')),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          if (appState.orders.isEmpty) {
            return const Center(
              child: Text(
                'لا يوجد لديك طلبات سابقة',
                style: TextStyle(color: AppTheme.greyText, fontSize: 18),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appState.orders.length,
            itemBuilder: (ctx, index) {
              final order = appState.orders[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'الطلب: #${order.id.substring(4, 10)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              // تم تصحيح الشرط ليطابق الألوان بشكل صحيح وآمن
                              color: AppTheme.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'قيد التنفيذ',
                              style: TextStyle(
                                color: AppTheme.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'التاريخ: ${intl.DateFormat('yyyy-MM-dd').format(order.date)}',
                        style: const TextStyle(color: AppTheme.greyText),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'طريقة الدفع: ${order.paymentMethod}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'الإجمالي: ${order.totalAmount} ر.س',
                        style: const TextStyle(
                          // تم فصل كلمة const عن TextStyle
                          fontWeight: FontWeight.bold,
                          color: AppTheme.red,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    OrderTrackingScreen(orderId: order.id),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('تتبع الطلب'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
