import 'package:flutter/material.dart';

class TlsScreen extends StatefulWidget {
  const TlsScreen({super.key});

  @override
  State<TlsScreen> createState() => _TlsScreenState();
}

class _TlsScreenState extends State<TlsScreen> {
  static const Color green = Color(0xFF087F5B);

  String selectedVersion = 'TLS 1.3';
  bool testing = false;
  bool testFinished = false;

  void startTest() async {
    setState(() {
      testing = true;
      testFinished = false;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      testing = false;
      testFinished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: const Text('Қауіпсіз байланыс'),
        backgroundColor: Colors.white,
        foregroundColor: green,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'TLS протоколдарын салыстыру',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'TLS 1.2 және TLS 1.3 протоколдарының '
                'ерекшеліктерін зерттеңіз.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          versionCard(
            title: 'TLS 1.2',
            subtitle: 'Алдыңғы буын протоколы',
            description:
            'Қауіпсіз HTTPS байланысын қамтамасыз етеді. '
                'Қосылу кезінде TLS 1.3 нұсқасына қарағанда '
                'көбірек келісу кезеңдері қажет.',
            selected: selectedVersion == 'TLS 1.2',
            onTap: () {
              setState(() {
                selectedVersion = 'TLS 1.2';
                testFinished = false;
              });
            },
          ),

          const SizedBox(height: 15),

          versionCard(
            title: 'TLS 1.3',
            subtitle: 'Жаңартылған протокол',
            description:
            'Қосылу процесін жеңілдетеді және ескірген '
                'криптографиялық мүмкіндіктерді алып тастайды.',
            selected: selectedVersion == 'TLS 1.3',
            onTap: () {
              setState(() {
                selectedVersion = 'TLS 1.3';
                testFinished = false;
              });
            },
          ),

          const SizedBox(height: 25),

          Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(
                    Icons.security,
                    size: 48,
                    color: green,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Сынақ бөлімі',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Таңдалған протокол: $selectedVersion',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 15),

                  if (testing)
                    const Column(
                      children: [
                        CircularProgressIndicator(
                          color: green,
                        ),
                        SizedBox(height: 12),
                        Text('Интерфейс сынағы орындалуда...'),
                      ],
                    ),

                  if (testFinished)
                    const Text(
                      'Интерфейс сынағы аяқталды!',
                      style: TextStyle(
                        color: green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                  const SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: testing ? null : startTest,
                      icon: const Icon(Icons.play_arrow),
                      label: Text(
                        testing
                            ? 'Тексерілуде...'
                            : 'Сынақты бастау',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Протоколдарды салыстыру',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          comparisonRow('Қауіпсіздік', 'Жоғары', 'Жоғары'),
          comparisonRow('Қосылу кезеңдері', 'Көбірек', 'Азырақ'),
          comparisonRow('Өнімділік', 'Жақсы', 'Жақсартылған'),
          comparisonRow('Шығарылған жылы', '2008', '2018'),

          const SizedBox(height: 18),

          const Card(
            color: Color(0xFFE2F1E9),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'Маңызды: бұл бөлім протоколдардың '
                    'сипаттамаларын салыстырады және интерфейсті '
                    'тексереді. Нақты серверлік TLS келісімі мен '
                    'байланыс уақыты өлшенбейді.',
                style: TextStyle(
                  color: Color(0xFF245B45),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget versionCard({
    required String title,
    required String subtitle,
    required String description,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Card(
      color: selected ? const Color(0xFFE2F1E9) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? green : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(16),
        leading: const Icon(
          Icons.lock_outline,
          color: green,
          size: 32,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subtitle),
              const SizedBox(height: 6),
              Text(description),
            ],
          ),
        ),
        trailing: Icon(
          selected
              ? Icons.radio_button_checked
              : Icons.radio_button_off,
          color: green,
        ),
      ),
    );
  }

  Widget comparisonRow(
      String title,
      String tls12,
      String tls13,
      ) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Text(
                tls12,
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Text(
                tls13,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}