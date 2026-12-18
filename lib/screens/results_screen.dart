import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  static const Color green = Color(0xFF087F5B);

  final List<Map<String, dynamic>> results = const [
    {
      'name': 'Жалпы қан талдауы',
      'date': '15.12.2026',
      'icon': Icons.bloodtype_outlined,
      'items': [
        {
          'name': 'Гемоглобин',
          'value': '135',
          'unit': 'г/л',
          'range': '120–160',
          'description': 'Қандағы оттегіні тасымалдауға '
              'қатысатын ақуыз.',
        },
        {
          'name': 'Эритроциттер',
          'value': '4.5',
          'unit': '10¹²/л',
          'range': '3.8–5.2',
          'description': 'Оттегіні тасымалдайтын қан жасушалары.',
        },
        {
          'name': 'Лейкоциттер',
          'value': '6.2',
          'unit': '10⁹/л',
          'range': '4.0–10.0',
          'description': 'Ағзаның иммундық қорғанысына қатысады.',
        },
      ],
    },
    {
      'name': 'Глюкоза',
      'date': '14.12.2026',
      'icon': Icons.water_drop_outlined,
      'items': [
        {
          'name': 'Глюкоза',
          'value': '5.1',
          'unit': 'ммоль/л',
          'range': '3.9–5.5',
          'description': 'Қандағы қант деңгейін көрсетеді. '
              'Ашқарындағы ересектерге арналған шартты аралық.',
        },
      ],
    },
    {
      'name': 'Холестерин',
      'date': '13.12.2026',
      'icon': Icons.monitor_heart_outlined,
      'items': [
        {
          'name': 'Жалпы холестерин',
          'value': '4.6',
          'unit': 'ммоль/л',
          'range': '< 5.0',
          'description': 'Қандағы жалпы холестерин мөлшерін көрсетеді.',
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: const Text('Зертханалық нәтижелер'),
        backgroundColor: Colors.white,
        foregroundColor: green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Менің талдау нәтижелерім',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Зертханалық есептердің демонстрациялық үлгісі.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE2F1E9),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: green),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Барлық көрсеткіштер оқу мақсатында '
                        'жасалған. Бұл нақты медициналық қорытынды емес.',
                    style: TextStyle(
                      color: Color(0xFF245B45),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          ...results.map((result) {
            return ResultCard(result: result);
          }),

          const SizedBox(height: 15),
          const Text(
            'Ескерту: референстік аралықтар зертханаға, '
                'жасқа және басқа факторларға байланысты өзгеруі мүмкін.',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class ResultCard extends StatefulWidget {
  final Map<String, dynamic> result;

  const ResultCard({
    super.key,
    required this.result,
  });

  @override
  State<ResultCard> createState() => _ResultCardState();
}

class _ResultCardState extends State<ResultCard> {
  static const Color green = Color(0xFF087F5B);

  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final items = widget.result['items'] as List;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFE2F1E9),
                  child: Icon(
                    widget.result['icon'] as IconData,
                    color: green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.result['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const Icon(
                  Icons.check_circle,
                  color: green,
                ),
              ],
            ),

            const SizedBox(height: 12),
            Text(
              'Талдау күні: ${widget.result['date']}',
              style: const TextStyle(color: Colors.grey),
            ),
            const Divider(height: 25),

            ...items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Text(
                          '${item['value']} ${item['unit']}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: green,
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          'Демо көрсеткіш',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Референстік аралық: ${item['range']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    if (expanded) ...[
                      const SizedBox(height: 8),
                      Text(
                        item['description'],
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),

            InkWell(
              onTap: () {
                setState(() {
                  expanded = !expanded;
                });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    expanded ? 'Жасыру' : 'Толық ақпарат',
                    style: const TextStyle(
                      color: green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: green,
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