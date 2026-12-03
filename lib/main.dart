import 'package:flutter/material.dart';

void main() {
  runApp(const ArasApp());
}

class ArasApp extends StatelessWidget {
  const ArasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ARAS ROLEPLAY',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080A0C),
        fontFamily: 'Arial',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB5F34D),
          secondary: Color(0xFFB5F34D),
          surface: Color(0xFF14171B),
        ),
      ),
      home: const ArasHome(),
    );
  }
}

class ArasHome extends StatefulWidget {
  const ArasHome({super.key});

  @override
  State<ArasHome> createState() => _ArasHomeState();
}

class _ArasHomeState extends State<ArasHome> {
  int selectedIndex = 0;

  static const Color green = Color(0xFFB5F34D);
  static const Color red = Color(0xFFE84141);
  static const Color silver = Color(0xFFD8DDE3);

  final List<String> menuItems = [
    'خانه',
    'اخبار',
    'قوانین',
    'رسانه',
    'درباره ما',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 850;

          return Column(
            children: [
              _buildHeader(isDesktop),
              Expanded(
                child: Row(
                  children: [
                    if (isDesktop) _buildSidebar(),
                    Expanded(
                      child: _buildContent(isDesktop),
                    ),
                  ],
                ),
              ),
              if (!isDesktop) _buildBottomNavigation(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(bool isDesktop) {
    return Container(
      height: 76,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 45 : 18,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF101317),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFF252A30),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF1D2427),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: green.withValues(alpha: 0.6),
              ),
            ),
            child: const Icon(
              Icons.shield_outlined,
              color: green,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ARAS',
                style: TextStyle(
                  color: silver,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
              Text(
                'ROLEPLAY',
                style: TextStyle(
                  color: green,
                  fontSize: 9,
                  letterSpacing: 4,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (isDesktop)
            const Text(
              'OFFICIAL APPLICATION',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 10,
                letterSpacing: 2,
              ),
            ),
          const SizedBox(width: 18),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF1B2025),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: silver,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 220,
      color: const Color(0xFF0D1013),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'MAIN MENU',
            style: TextStyle(
              color: Colors.white38,
              fontSize: 10,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 22),
          for (int i = 0; i < menuItems.length; i++)
            _menuButton(i),
          const Spacer(),
          const Divider(color: Colors.white12),
          const SizedBox(height: 15),
          const Text(
            'ARAS ROLEPLAY',
            style: TextStyle(
              color: green,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Official Client v1.0',
            style: TextStyle(
              color: Colors.white38,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuButton(int index) {
    final active = selectedIndex == index;

    final icons = [
      Icons.home_rounded,
      Icons.newspaper_rounded,
      Icons.menu_book_rounded,
      Icons.photo_library_rounded,
      Icons.info_outline_rounded,
    ];

    return GestureDetector(
      onTap: () {
        setState(() => selectedIndex = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: active
              ? green.withValues(alpha: 0.10)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active
                ? green.withValues(alpha: 0.35)
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icons[index],
              color: active ? green : Colors.white54,
              size: 19,
            ),
            const SizedBox(width: 12),
            Text(
              menuItems[index],
              style: TextStyle(
                color: active ? Colors.white : Colors.white60,
                fontWeight:
                    active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final icons = [
      Icons.home_rounded,
      Icons.newspaper_rounded,
      Icons.menu_book_rounded,
      Icons.photo_library_rounded,
      Icons.info_outline_rounded,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF101317),
        border: Border(
          top: BorderSide(color: Colors.white12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(menuItems.length, (index) {
          final active = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() => selectedIndex = index);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icons[index],
                  color: active ? green : Colors.white38,
                  size: 22,
                ),
                const SizedBox(height: 5),
                Text(
                  menuItems[index],
                  style: TextStyle(
                    fontSize: 10,
                    color: active ? green : Colors.white38,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildContent(bool isDesktop) {
    if (selectedIndex != 0) {
      return _buildOtherPage();
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(isDesktop ? 35 : 17),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHero(isDesktop),
              const SizedBox(height: 25),
              _buildSectionTitle('وضعیت سرور', 'SERVER STATUS'),
              const SizedBox(height: 13),
              _buildServerCard(),
              const SizedBox(height: 30),
              _buildSectionTitle('دسترسی سریع', 'QUICK ACCESS'),
              const SizedBox(height: 13),
              _buildQuickAccess(isDesktop),
              const SizedBox(height: 30),
              _buildSectionTitle('آخرین اطلاعیه‌ها', 'LATEST NEWS'),
              const SizedBox(height: 13),
              _buildNewsCard(),
              const SizedBox(height: 30),
              const Center(
                child: Text(
                  'ARAS ROLEPLAY  •  OFFICIAL APPLICATION',
                  style: TextStyle(
                    color: Colors.white24,
                    fontSize: 9,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero(bool isDesktop) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: isDesktop ? 330 : 260,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF171B20),
          border: Border.all(color: Colors.white12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/aras_banner.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF171B20),
                  child: const Center(
                    child: Icon(
                      Icons.shield_outlined,
                      size: 90,
                      color: green,
                    ),
                  ),
                );
              },
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.85),
                    Colors.black.withValues(alpha: 0.35),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(isDesktop ? 35 : 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: green.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: green.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const Text(
                      'OFFICIAL SERVER',
                      style: TextStyle(
                        color: green,
                        fontSize: 9,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 13),
                  Text(
                    'ARAS ROLEPLAY',
                    style: TextStyle(
                      fontSize: isDesktop ? 36 : 27,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'دنیایی فراتر از یک بازی معمولی',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 29,
          decoration: BoxDecoration(
            color: green,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 11),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white38,
                fontSize: 8,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServerCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF14181C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: red.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.cloud_off_outlined,
              color: red,
              size: 25,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'وضعیت اتصال سرور',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'اطلاعات سرور هنوز متصل نشده است',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Text(
            'NOT CONNECTED',
            style: TextStyle(
              color: red,
              fontSize: 9,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccess(bool isDesktop) {
    final items = [
      ('اخبار سرور', Icons.newspaper_rounded, 1),
      ('قوانین', Icons.menu_book_rounded, 2),
      ('گالری تصاویر', Icons.photo_library_rounded, 3),
      ('درباره ARAS', Icons.info_outline_rounded, 4),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 4 : 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: isDesktop ? 2.3 : 1.65,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          onTap: () {
            setState(() => selectedIndex = item.$3);
          },
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFF14181C),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  item.$2,
                  color: green,
                  size: 25,
                ),
                Text(
                  item.$1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNewsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF14181C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.campaign_outlined,
            color: green,
            size: 27,
          ),
          SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'اطلاعیه‌های رسمی ARAS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'به‌زودی آخرین اخبار و اطلاعیه‌های سرور در این قسمت قرار می‌گیرند.',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtherPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.construction_outlined,
            size: 55,
            color: green,
          ),
          const SizedBox(height: 18),
          Text(
            menuItems[selectedIndex],
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'این بخش در حال آماده‌سازی است.',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}