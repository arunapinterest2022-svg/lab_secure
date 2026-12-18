import 'package:flutter/material.dart';

const Color appGreen = Color(0xFF087F5B);
const Color appBackground = Color(0xFFF5F8F6);

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = [
      ['Жалпы қан талдауы', '15.12.2026', 'Дайын'],
      ['Глюкоза', '14.12.2026', 'Дайын'],
      ['Холестерин', '13.12.2026', 'Дайын'],
    ];

    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Талдаулар тарихы'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Бұрынғы талдаулар',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Демонстрациялық талдау тарихы',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 18),
          ...history.map((item) => Card(
            color: Colors.white,
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE2F1E9),
                child: Icon(Icons.science, color: appGreen),
              ),
              title: Text(item[0]),
              subtitle: Text('Күні: ${item[1]}'),
              trailing: const Icon(
                Icons.check_circle,
                color: appGreen,
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(item[0]),
                    content: Text(
                      'Күні: ${item[1]}\n'
                          'Мәртебесі: ${item[2]}\n\n'
                          'Бұл демонстрациялық жазба.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Жабу'),
                      ),
                    ],
                  ),
                );
              },
            ),
          )),
        ],
      ),
    );
  }
}

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String selectedTest = 'Жалпы қан талдауы';
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<void> chooseDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> chooseTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() => selectedTime = time);
    }
  }

  void confirmBooking() {
    if (selectedDate == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Күн мен уақытты таңдаңыз'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Жазылу өтінімі'),
        content: Text(
          'Талдау: $selectedTest\n'
              'Күні: ${selectedDate!.day}.'
              '${selectedDate!.month}.'
              '${selectedDate!.year}\n'
              'Уақыты: ${selectedTime!.format(context)}\n\n'
              'Бұл демонстрациялық өтінім. '
              'Зертханаға нақты жіберілген жоқ.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Түсінікті'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Талдауға жазылу'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.calendar_month, size: 65, color: appGreen),
          const SizedBox(height: 15),
          const Text(
            'Талдау түрін таңдаңыз',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          DropdownButtonFormField<String>(
            value: selectedTest,
            decoration: const InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
            items: [
              'Жалпы қан талдауы',
              'Глюкоза',
              'Холестерин',
              'Жалпы зәр талдауы',
            ].map((value) {
              return DropdownMenuItem(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedTest = value);
              }
            },
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.date_range, color: appGreen),
              title: const Text('Күнді таңдау'),
              subtitle: Text(
                selectedDate == null
                    ? 'Күн таңдалмаған'
                    : '${selectedDate!.day}.'
                    '${selectedDate!.month}.'
                    '${selectedDate!.year}',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: chooseDate,
            ),
          ),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.access_time, color: appGreen),
              title: const Text('Уақытты таңдау'),
              subtitle: Text(
                selectedTime == null
                    ? 'Уақыт таңдалмаған'
                    : selectedTime!.format(context),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: chooseTime,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: confirmBooking,
              style: ElevatedButton.styleFrom(
                backgroundColor: appGreen,
                foregroundColor: Colors.white,
              ),
              child: const Text('Өтінімді растау'),
            ),
          ),
        ],
      ),
    );
  }
}

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Электронды есеп'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Card(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.all(22),
              child: Column(
                children: [
                  Icon(Icons.description, size: 65, color: appGreen),
                  SizedBox(height: 15),
                  Text(
                    'LabSecure',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Divider(height: 30),
                  Text(
                    'ЗЕРТХАНАЛЫҚ ЕСЕП',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ReportLine('Жалпы қан талдауы', '135 г/л'),
                  ReportLine('Глюкоза', '5.1 ммоль/л'),
                  ReportLine('Холестерин', '4.6 ммоль/л'),
                  SizedBox(height: 20),
                  Text(
                    'Демонстрациялық есеп. '
                        'Нақты медициналық құжат емес.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Бұл экран есептің алдын ала көрінісін көрсетеді. '
                'PDF файлы әзірге жасалмайды.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class ReportLine extends StatelessWidget {
  final String title;
  final String value;

  const ReportLine(this.title, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: appGreen,
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final String name;

  const ProfileScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Жеке кабинет'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFE2F1E9),
              child: Icon(Icons.person, size: 55, color: appGreen),
            ),
            const SizedBox(height: 18),
            Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('LabSecure қолданушысы'),
            const SizedBox(height: 20),
            const Card(
              child: ListTile(
                leading: Icon(Icons.verified_user, color: appGreen),
                title: Text('Аккаунт мәртебесі'),
                subtitle: Text('Демонстрациялық профиль'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Хабарламалар'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.science, color: appGreen),
              title: Text('Талдау нәтижесі дайын'),
              subtitle: Text('Жалпы қан талдауы — демо хабарлама'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.security, color: appGreen),
              title: Text('Қауіпсіздік туралы'),
              subtitle: Text('LabSecure қауіпсіздік бөліміне қош келдіңіз.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.info_outline, color: appGreen),
              title: Text('Жүйе хабарламасы'),
              subtitle: Text('Бұл хабарламалар демонстрациялық үлгі.'),
            ),
          ),
        ],
      ),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Көмек және ақпарат'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          Card(
            child: ExpansionTile(
              title: Text('LabSecure дегеніміз не?'),
              children: [
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    'LabSecure — зертханалық нәтижелерді '
                        'қарауға және TLS қауіпсіздік протоколдарын '
                        'зерттеуге арналған оқу жобасы.',
                  ),
                ),
              ],
            ),
          ),
          Card(
            child: ExpansionTile(
              title: Text('TLS дегеніміз не?'),
              children: [
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    'TLS — желі арқылы берілетін ақпаратты '
                        'қорғауға арналған криптографиялық протокол.',
                  ),
                ),
              ],
            ),
          ),
          Card(
            child: ExpansionTile(
              title: Text('HTTPS дегеніміз не?'),
              children: [
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    'HTTPS — HTTP байланысын TLS арқылы '
                        'қорғайтын веб-байланыс тәсілі.',
                  ),
                ),
              ],
            ),
          ),
          Card(
            child: ExpansionTile(
              title: Text('Деректер қалай қорғалады?'),
              children: [
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    'Нақты жүйеде деректерді қорғау үшін '
                        'шифрлау, аутентификация және қолжетімділікті '
                        'басқару қолданылады.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SecurityCenterScreen extends StatelessWidget {
  const SecurityCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackground,
      appBar: AppBar(
        title: const Text('Қауіпсіздік орталығы'),
        backgroundColor: Colors.white,
        foregroundColor: appGreen,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          Icon(Icons.shield, size: 75, color: appGreen),
          SizedBox(height: 15),
          Text(
            'Ақпараттық қауіпсіздік',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(Icons.lock, color: appGreen),
              title: Text('TLS 1.2'),
              subtitle: Text('Қауіпсіз желілік байланыс протоколы.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.verified_user, color: appGreen),
              title: Text('TLS 1.3'),
              subtitle: Text('Жаңартылған қауіпсіздік протоколы.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.https, color: appGreen),
              title: Text('HTTPS'),
              subtitle: Text('TLS арқылы қорғалған веб-байланыс.'),
            ),
          ),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Қауіпсіздік кеңестері:\n\n'
                    '• Құпиясөзді басқа адамдармен бөліспеңіз.\n'
                    '• Күмәнді сілтемелерді ашпаңыз.\n'
                    '• Ортақ құрылғыда аккаунттан шығыңыз.\n'
                    '• Жеке медициналық ақпаратты қорғаңыз.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}