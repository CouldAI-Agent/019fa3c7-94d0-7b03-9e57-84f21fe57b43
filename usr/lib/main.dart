import 'package:flutter/material.dart';

void main() {
  runApp(const CustomDutyApp());
}

class CustomDutyApp extends StatelessWidget {
  const CustomDutyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'کسٹم ڈیوٹی کا اجتہادی تصور',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        fontFamily: 'NotoNastaliqUrdu', // Fallback to system if not available
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text(
            'کسٹم ڈیوٹی کا اجتہادی تصور',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildSectionCard(
              context,
              'تعارف',
              'کسٹم ڈیوٹی یا محصول درآمدات اور برآمدات پر عائد کیا جانے والا ایک ٹیکس ہے۔ اسلامی ریاست کے تناظر میں یہ ایک اہم مالیاتی ذریعہ ہے جس کا بنیادی مقصد ریاست کے مالیاتی نظام کو مستحکم کرنا اور ملکی صنعتوں کا تحفظ کرنا ہے۔',
              Icons.info_outline,
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              context,
              'تاریخی پس منظر (عشور)',
              'اسلامی تاریخ میں کسٹم ڈیوٹی کا تصور حضرت عمر رضی اللہ عنہ کے دور میں واضح ہوتا ہے، جب انہوں نے غیر مسلم تاجروں پر "عشور" (دسواں حصہ) عائد کیا جو اسلامی ریاست کی حدود میں تجارت کی غرض سے آتے تھے۔ یہ فیصلہ اجتہادی تھا جو دیگر ریاستوں کی جانب سے مسلم تاجروں پر عائد کردہ محصولات کے جواب میں کیا گیا۔',
              Icons.history,
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              context,
              'فقہی بنیاد اور اجتہاد',
              'فقہ اسلامی کے مطابق، ریاست کو یہ اختیار حاصل ہے کہ وہ ملکی مفاد اور عوامی فلاح کے لیے جائز حدود میں ٹیکس یا محصولات عائد کرے۔ کسٹم ڈیوٹی کا نفاذ "مصالح مرسلہ" اور "سیاست شرعیہ" کے تحت ایک جائز اجتہادی فیصلہ ہے۔',
              Icons.gavel,
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              context,
              'موجودہ دور کے تقاضے',
              'آج کے دور میں بین الاقوامی تجارت بہت پیچیدہ ہو چکی ہے۔ جدید اسلامی ریاستیں عالمی تجارتی قوانین کے مطابق کسٹم ڈیوٹی مقرر کرتی ہیں۔ علما اور مفتیانِ کرام کے اجتہاد کے مطابق، ایسی ڈیوٹی جو عوام کی بھلائی کے لیے ہو اور جس میں ظلم کا پہلو نہ ہو، وہ شرعی اصولوں کے عین مطابق ہے۔',
              Icons.language,
            ),
            const SizedBox(height: 16),
            _buildSectionCard(
              context,
              'خلاصہ',
              'کسٹم ڈیوٹی کا تصور اسلام کے لچکدار اور متحرک معاشی نظام کی عکاسی کرتا ہے۔ حالات اور وقت کی ضرورت کے تحت ریاست کو ٹیکس عائد کرنے کا اختیار شریعت کے مقاصد اور عوامی فلاح کے تابع ہے۔',
              Icons.check_circle_outline,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(
      BuildContext context, String title, String content, IconData icon) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
