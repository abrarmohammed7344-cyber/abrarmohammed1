import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // استخدمته هنا في البدايه لانه شاشه البدايه لاتحتاج الى تحديث مستمر او تغيير بناء على بيانات المسخدم فقط تعرض واجهة ثابته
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

class TimeLoggerPage extends StatefulWidget {
  // استخدمته لان احتاج تسجيل الساعات و حفظ السجلات و التفاعل مع المستخدم في اضافه وحذف وتعديل يعني اذا في اشياء تحتاج تغير استخدمها
  const TimeLoggerPage({super.key});

  @override
  State<TimeLoggerPage> createState() => _TimeLoggerPageState();
}

class _TimeLoggerPageState extends State<TimeLoggerPage> {
  List<Map<String, dynamic>> timeEntries = [];
  final TextEditingController _dayController = TextEditingController();
  final TextEditingController _hourController = TextEditingController();
  bool showHidden = false;

  void addEntry() {
    if (_dayController.text.isNotEmpty && _hourController.text.isNotEmpty) {
      setState(() {
        timeEntries.add({
          'day': _dayController.text,
          'hours': int.tryParse(_hourController.text) ?? 0,
          'visible': true
        });
        _dayController.clear();
        _hourController.clear();
      });
    }
  }

  void deleteEntry(int index) {
    setState(() {
      timeEntries.removeAt(index);
    });
  }

  void toggleVisibility(int index) {
    setState(() {
      timeEntries[index]['visible'] = !timeEntries[index]['visible'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'وقتي بيدي',
          // استخدمته هنا لكتابه اسم التطبيق Text
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: showHidden ? 'إخفاء المجلد المخفي' : 'عرض المجلد المخفي',
            icon: Icon(showHidden ? Icons.visibility_off : Icons.visibility),
            onPressed: () {
              setState(() {
                showHidden = !showHidden;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          //bodyاستخدمتها لترتيب العناصر عموديا داخل ال Column
          children: [
            // صورة الساعة
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                //Image استخدمته في جعل صورة الساعه اعلى الصفحة
                'assets/clock.png',
                height: 400,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // إدخال البيانات
            //Row استخدمتها في ادخال اليوم وعدد الساعات داخل الصف
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _dayController,
                    decoration: const InputDecoration(
                      labelText: 'اليوم',
                      // استخدمته هنا لكتابه اليوم Text
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _hourController,
                    decoration: const InputDecoration(
                      labelText: 'عدد الساعات',
                      // استخدمته هنا لكتابه عدد الساعات Text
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
            //استخدمتها لااضافه زر السجلButton
            ElevatedButton.icon(
              onPressed: addEntry,
              icon: const Icon(Icons.add_circle),
              label: const Text('إضافة سجل'),
              // استخدمته هنا لاضافة سجل Text
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                textStyle: const TextStyle(fontSize: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Divider(),

            const Text(':السجل',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),

            const SizedBox(height: 10),

            ...timeEntries.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> item = entry.value;
              if (!item['visible']) return const SizedBox.shrink();
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.deepPurple),
                ),
                child: ListTile(
                  title: Text('${item['day']} - ${item['hours']} ساعة'),
                  // استخمته هنا للكتابه داخل كل سجل Text
                  trailing: Wrap(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.visibility_off, color: Colors.grey),
                        onPressed: () => toggleVisibility(index),
                      ),
                      IconButton(
                        //icon استخدمته في زر الاخفاء والحذف بجانب كل سجل
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => deleteEntry(index),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 30),

            // المجلد المخفي
            if (showHidden) ...[
              const Divider(),
              const Text('المجلد المخفي:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              ...timeEntries.asMap().entries.map((entry) {
                int index = entry.key;
                Map<String, dynamic> item = entry.value;
                if (item['visible']) return const SizedBox.shrink();
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    //  لم استخدم Container لاكن اعتمدت على ال Card , ListTile
                    //Container
                    //هي استخمها عنما اشتي اغلف عناصر اخرى عشان اتحكم في شكلها مثل المساحة والحواف واللون
                    //والحدود و المحاذاة و الخلفية

                    title: Text('${item['day']} - ${item['hours']} ساعة'),
                    trailing: IconButton(
                      icon: const Icon(Icons.visibility, color: Colors.deepPurple),
                      onPressed: () => toggleVisibility(index),
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}