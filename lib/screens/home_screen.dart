import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'results_screen.dart';
import 'tls_screen.dart';
import 'statistics_screen.dart';
import 'extra_screen.dart';

class HomeScreen extends StatefulWidget {
  final String name;

  const HomeScreen({
    super.key,
    required this.name,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  static const Color green = Color(0xFF087F5B);
  static const Color background = Color(0xFFF5F8F6);

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHomePage(),
      buildMedicalPage(),
      buildResearchPage(),
      buildFeaturesPage(),
      ProfileScreen(name: widget.name),
    ];

    return Scaffold(
      backgroundColor: background,
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Басты бет',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Медицина',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.biotech_outlined),
            activeIcon: Icon(Icons.biotech),
            label: 'Зерттеулер',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: 'Қызметтер',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }

  // БАСТЫ БЕТ
  Widget buildHomePage() {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.shield, color: green, size: 28),
            SizedBox(width: 8),
            Text(
              'LabSecure',
              style: TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: green,
            ),
            onPressed: () {
              openPage(const NotificationsScreen());
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: green),
            onPressed: logout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Сәлеметсіз бе, ${widget.name}!',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263D34),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'LabSecure жүйесіне қош келдіңіз.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 22),

            // ҚАРСЫ АЛУ БЛОГЫ
            Container(
              width: double.infinity,
              height: 190,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black87,
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.health_and_safety,
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Денсаулығыңыз — басты назарда!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Зертханалық нәтижелеріңізді қауіпсіз қараңыз.',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // МЕДИЦИНА
            sectionTitle('Медициналық бөлім'),

            const SizedBox(height: 13),

            Row(
              children: [
                Expanded(
                  child: homeCard(
                    Icons.science,
                    'Зертхана нәтижелері',
                    'Талдауларды қарау',
                    Colors.teal,
                        () => openPage(const ResultsScreen()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: homeCard(
                    Icons.history,
                    'Талдаулар тарихы',
                    'Өткен нәтижелер',
                    Colors.blue,
                        () => openPage(const HistoryScreen()),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: homeCard(
                    Icons.calendar_month,
                    'Талдауға жазылу',
                    'Күнді таңдау',
                    Colors.purple,
                        () => openPage(const BookingScreen()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: homeCard(
                    Icons.description,
                    'Электронды есеп',
                    'Есепті қарау',
                    Colors.indigo,
                        () => openPage(const ReportScreen()),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ЗЕРТТЕУЛЕР
            sectionTitle('Ақпараттық қауіпсіздік зерттеулері'),

            const SizedBox(height: 13),

            homeWideCard(
              Icons.lock_outline,
              'TLS 1.2 және TLS 1.3',
              'Қауіпсіздік протоколдарын салыстыру',
              Colors.blue,
                  () => openPage(const TlsScreen()),
            ),

            homeWideCard(
              Icons.bar_chart,
              'Салыстыру статистикасы',
              'Протоколдардың сипаттамаларын талдау',
              Colors.orange,
                  () => openPage(const StatisticsScreen()),
            ),

            homeWideCard(
              Icons.shield_outlined,
              'Қауіпсіздік орталығы',
              'Ақпараттық қауіпсіздік кеңестері',
              Colors.green,
                  () => openPage(const SecurityCenterScreen()),
            ),

            const SizedBox(height: 25),

            // ТӨМЕНГІ АҚПАРАТ
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFE2F1E9),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.verified_user,
                    color: green,
                    size: 32,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'LabSecure — медициналық ақпаратты '
                          'қауіпсіз қарауға арналған оқу жобасы.',
                      style: TextStyle(
                        color: Color(0xFF24513D),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  // МЕДИЦИНА БӨЛІМІ
  Widget buildMedicalPage() {
    return sectionPage(
      'Медицина',
      'Зертханалық қызметтер',
      [
        pageCard(
          Icons.science,
          'Зертхана нәтижелері',
          'Талдау қорытындыларын қарау',
              () => openPage(const ResultsScreen()),
        ),
        pageCard(
          Icons.history,
          'Талдаулар тарихы',
          'Бұрынғы талдаулар',
              () => openPage(const HistoryScreen()),
        ),
        pageCard(
          Icons.calendar_month,
          'Талдауға жазылу',
          'Күн мен уақытты таңдау',
              () => openPage(const BookingScreen()),
        ),
        pageCard(
          Icons.description,
          'Электронды есеп',
          'Зертханалық есепті көру',
              () => openPage(const ReportScreen()),
        ),
      ],
    );
  }

  // ЗЕРТТЕУЛЕР БӨЛІМІ
  Widget buildResearchPage() {
    return sectionPage(
      'Зерттеулер',
      'Ақпараттық қауіпсіздік',
      [
        pageCard(
          Icons.lock,
          'TLS 1.2 және TLS 1.3',
          'Қауіпсіздік протоколдарын салыстыру',
              () => openPage(const TlsScreen()),
        ),
        pageCard(
          Icons.bar_chart,
          'Статистика',
          'Салыстыру нәтижелерін қарау',
              () => openPage(const StatisticsScreen()),
        ),
        pageCard(
          Icons.shield,
          'Қауіпсіздік орталығы',
          'Қауіпсіздік туралы ақпарат',
              () => openPage(const SecurityCenterScreen()),
        ),
      ],
    );
  }

  // ҚЫЗМЕТТЕР БӨЛІМІ
  Widget buildFeaturesPage() {
    return sectionPage(
      'Қызметтер',
      'Қосымша мүмкіндіктер',
      [
        pageCard(
          Icons.notifications,
          'Хабарламалар',
          'Жүйе хабарламаларын қарау',
              () => openPage(const NotificationsScreen()),
        ),
        pageCard(
          Icons.help_outline,
          'Көмек және ақпарат',
          'Жоба туралы ақпарат',
              () => openPage(const HelpScreen()),
        ),
      ],
    );
  }

  // ОРТАҚ БЕТ ҚҰРЫЛЫМЫ
  Widget sectionPage(
      String title,
      String subtitle,
      List<Widget> cards,
      ) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          title,
          style: const TextStyle(
            color: green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          ...cards,
        ],
      ),
    );
  }

  // БАСТЫ БЕТ КАРТОЧКАСЫ
  Widget homeCard(
      IconData icon,
      String title,
      String subtitle,
      Color color,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        height: 145,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: const Color(0xFFE8EFEB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.12),
              child: Icon(icon, color: color),
            ),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ЗЕРТТЕУ КАРТОЧКАСЫ
  Widget homeWideCard(
      IconData icon,
      String title,
      String subtitle,
      Color color,
      VoidCallback onTap,
      ) {
    return pageCard(icon, title, subtitle, onTap, color: color);
  }

  // БӨЛІМ КАРТОЧКАСЫ
  Widget pageCard(
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap, {
        Color color = green,
      }) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE8EFEB)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: Color(0xFF263D34),
      ),
    );
  }

  void openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );
  }

  void logout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }
}