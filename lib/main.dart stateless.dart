import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'وقتي بيدي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.deepPurple,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
        useMaterial3: true,
      ),
      home: const TimeLoggerPage(),
    );
  }
}

class TimeLoggerPage extends StatelessWidget {
  const TimeLoggerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // لأن Stateless لا يخزن الحالة، نستخدم List مؤقتة
    final TextEditingController dayController = TextEditingController();
    final TextEditingController hourController = TextEditingController();
    final List<Map<String, dynamic>> timeEntries = [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('وقتي بيدي'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/clock.png',
                height: 400,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: dayController,
                    decoration: const InputDecoration(
                      labelText: 'اليوم',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: hourController,
                    decoration: const InputDecoration(
                      labelText: 'عدد الساعات',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('لا يمكن إضافة سجل في Stateless')),
                );
              },
              icon: const Icon(Icons.add_circle),
              label: const Text('إضافة سجل'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                textStyle: const TextStyle(fontSize: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(':السجل',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            const Text('لا توجد سجلات في هذه النسخة التجريبية.'),
          ],
        ),
      ),
    );
  }
}

//لقد حذفت ال statefulwidget وهاذي الصفحه فقط تحتوي على statelesswidget
// لقد تغيرت الصفحه حيث لم تعد قادره على تحديث الواجهة عند ادخال او حذف البيانات
//ولايمكنني استخدام setstate مما يمنع التفاعل الدينميكي اي الاضافه والجذف والاخفاء
// فعلت رساله تنبيه عبر SnackBar عند الضغط على زر اضافه سجل لتوضيح ان التحديث لايمكن حاليا 