import 'package:flutter/material.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  static const Color green = Color(0xFF087F5B);
  static const Color lightGreen = Color(0xFFE2F1E9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: const Text('Статистика'),
        backgroundColor: Colors.white,
        foregroundColor: green,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'TLS протоколдарын талдау',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'TLS 1.2 және TLS 1.3 нұсқаларының ерекшеліктері',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 22),

          Row(
            children: [
              Expanded(
                child: summaryCard(
                  'TLS 1.2',
                  '2008',
                  Icons.lock_outline,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: summaryCard(
                  'TLS 1.3',
                  '2018',
                  Icons.verified_user_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Text(
            'Негізгі айырмашылықтар',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          comparisonCard(
            title: 'Қосылу жылдамдығы',
            first: 'Көбірек келісу кезеңдері',
            second: 'Аз келісу кезеңдері',
          ),

          comparisonCard(
            title: 'Қауіпсіздік',
            first: 'Заманауи қауіпсіздік',
            second: 'Жаңартылған қорғаныс',
          ),

          comparisonCard(
            title: 'Криптография',
            first: 'Ескі алгоритмдерге қолдау бар',
            second: 'Ескірген алгоритмдер алынып тасталған',
          ),

          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Көрнекі салыстыру',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Қосылу кезеңдерінің салыстырмалы саны',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 22),

                comparisonBar(
                  title: 'TLS 1.2',
                  value: 2,
                  color: Colors.blueGrey,
                ),

                const SizedBox(height: 20),

                comparisonBar(
                  title: 'TLS 1.3',
                  value: 1,
                  color: green,
                ),

                const SizedBox(height: 18),

                const Text(
                  'Бұл диаграмма нақты уақытты емес, '
                      'қосылу кезеңдерінің шартты салыстырмалы '
                      'көрінісін көрсетеді.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Card(
            color: lightGreen,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Қорытынды: TLS 1.3 қосылу процесін '
                    'жеңілдетеді және заманауи криптографиялық '
                    'қауіпсіздікті ұсынады. Нақты жылдамдық '
                    'желілік жағдайға байланысты.',
                style: TextStyle(
                  color: Color(0xFF245B45),
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Ескерту: нақты желілік өлшемдер жүргізілген жоқ. '
                'Көрсетілген мәліметтер оқу мақсатындағы '
                'салыстыру болып табылады.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget summaryCard(
      String title,
      String year,
      IconData icon,
      ) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: green, size: 32),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              year,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget comparisonCard({
    required String title,
    required String first,
    required String second,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            Text('TLS 1.2: $first'),
            const SizedBox(height: 5),
            Text(
              'TLS 1.3: $second',
              style: const TextStyle(
                color: green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget comparisonBar({
    required String title,
    required double value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: value / 2,
            minHeight: 17,
            backgroundColor: const Color(0xFFE8EEEA),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}