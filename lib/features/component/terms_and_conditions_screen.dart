// features/component/terms_and_conditions_screen.dart
import 'package:authtask/core/resources/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
    //      systemOverlayStyle: SystemUiOverlayStyle(
    //         statusBarColor: AppColors.primary,
    //         statusBarIconBrightness: Brightness.light,
          
    // ),
        title: const Text('الشروط والأحكام'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'الشروط والأحكام – تطبيق حجز موعد مع الدكتور',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'يرجى قراءة هذه الشروط والأحكام بعناية قبل استخدام التطبيق.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),

              Text(
                '1. استخدام التطبيق',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- يقدم التطبيق خدمة حجز المواعيد مع الأطباء إلكترونيًا.\n'
                '- يجب أن يكون المستخدم فوق 18 عامًا أو بإشراف ولي الأمر.\n'
                '- يتحمل المستخدم مسؤولية صحة المعلومات.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),

              Text(
                '2. المواعيد والحجوزات',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- يمكن حجز أو تعديل أو إلغاء المواعيد حسب سياسة الطبيب.\n'
                '- قد يتم رفض الحجز من قبل العيادة.\n'
                '- عدم الحضور قد يؤدي لحرمان مؤقت من الحجز.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),

              Text(
                '3. الرسوم والمدفوعات',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- قد تتطلب بعض المواعيد دفع رسوم.\n'
                '- يتم عرض الرسوم قبل تأكيد الحجز.\n'
                '- نستخدم بوابات دفع إلكترونية آمنة.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),

              Text(
                '4. الخصوصية وسرية البيانات',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- نحترم خصوصيتك ونلتزم بحماية بياناتك.\n'
                '- لا نشارك معلوماتك مع أطراف خارجية بدون إذنك.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),

              Text(
                '5. إخلاء المسؤولية',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- التطبيق وسيط فقط بينك وبين الطبيب.\n'
                '- لسنا مسؤولين عن جودة الاستشارة الطبية أو نتائجها.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),

              Text(
                '6. التعديلات',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- نحتفظ بحق تعديل الشروط في أي وقت.\n'
                '- استمرارك في استخدام التطبيق يعني موافقتك على التعديلات.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),

              Text(
                '7. التواصل معنا',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '- البريد الإلكتروني: support@doctoryapp.com\n'
                '- الهاتف: +20 123 456 7890',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
