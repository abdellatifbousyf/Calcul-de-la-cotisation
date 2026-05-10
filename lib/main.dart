import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'حاسبة الاشتراك الرياضي',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo', // خط عربي مقترح ليكون التصميم جميلاً
      ),
      home: const SubscriptionCalculatorPage(),
    );
  }
}

class SubscriptionCalculatorPage extends StatefulWidget {
  const SubscriptionCalculatorPage({Key? key}) : super(key: key);

  @override
  _SubscriptionCalculatorPageState createState() =>
      _SubscriptionCalculatorPageState();
}

class _SubscriptionCalculatorPageState
    extends State<SubscriptionCalculatorPage> {

  // متغيرات التحكم في المدخلات والنتائج
  final TextEditingController _monthsController = TextEditingController();
  String _selectedSubscription = 'Basic'; // القيمة الافتراضية
  String _resultText = 'التكلفة الإجمالية: 0 درهم';
  double _totalCost = 0.0;

  // دالة الحساب المنطقية
  void _calculateCost() {
    // التحقق من أن الحقل ليس فارغاً
    if (_monthsController.text.isNotEmpty) {
      int months = int.parse(_monthsController.text);

      // تحديد السعر بناءً على نوع الاشتراك
      double pricePerMonth;
      switch (_selectedSubscription) {
        case 'Basic':
          pricePerMonth = 100.0;
          break;
        case 'Standard':
          pricePerMonth = 200.0;
          break;
        case 'Premium':
          pricePerMonth = 300.0;
          break;
        default:
          pricePerMonth = 100.0;
      }

      // حساب التكلفة الكلية
      setState(() {
        _totalCost = pricePerMonth * months;
        _resultText = 'التكلفة الإجمالية: $_totalCost درهم';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('حاسبة الاشتراك الرياضي'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. حقل إدخال عدد الأشهر
            TextField(
              controller: _monthsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'عدد الأشهر',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 20),

            // 2. القائمة المنسدلة لاختيار نوع الاشتراك
            DropdownButtonFormField<String>(
              value: _selectedSubscription,
              decoration: const InputDecoration(
                labelText: 'نوع الاشتراك',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Basic', child: Text('Basic (أساسي)')),
                DropdownMenuItem(value: 'Standard', child: Text('Standard (قياسي)')),
                DropdownMenuItem(value: 'Premium', child: Text('Premium (مميز)')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedSubscription = value!;
                });
              },
            ),
            const SizedBox(height: 30),

            // 3. زر الحساب
            ElevatedButton(
              onPressed: _calculateCost,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('احسب التكلفة'),
            ),
            const SizedBox(height: 30),

            // 4. عرض النتيجة
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blueAccent),
              ),
              child: Text(
                _resultText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}