import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quran Ku',
      theme: ThemeData(
        primaryColor: const Color(0xFF2E7D32),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
        ),
        textTheme: GoogleFonts.interTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      home: const QuranHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class QuranHomePage extends StatefulWidget {
  const QuranHomePage({super.key});

  @override
  State<QuranHomePage> createState() => _QuranHomePageState();
}

class _QuranHomePageState extends State<QuranHomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'القرآن',
              style: GoogleFonts.amiri(
                fontWeight: FontWeight.w700,
                fontSize: 26,
                color: Colors.white,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 2,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(1),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Quran Ku',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 20,
                letterSpacing: 0.5,
                color: Colors.white,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
            tooltip: 'Cari Ayat',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.bookmark_border, color: Colors.white),
            tooltip: 'Bookmark',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Islamic Header Section
            _buildIslamicHeader(),
            
            // Quick Actions
            _buildQuickActions(),
            
            // Juz List
            _buildJuzList(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildIslamicHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'السلام عليكم',
                      style: GoogleFonts.amiri(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Mari membaca Al-Quran hari ini',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time, color: Colors.white70, size: 16),
                const SizedBox(width: 8),
                Text(
                  'Terakhir dibaca: Juz 15 - Al-Hijr',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickActionButton(
            Icons.bookmark_border,
            'Bookmark',
            const Color(0xFF2E7D32),
            () {},
          ),
          _buildQuickActionButton(
            Icons.search,
            'Cari Ayat',
            const Color(0xFF1976D2),
            () {},
          ),
          _buildQuickActionButton(
            Icons.history,
            'Riwayat',
            const Color(0xFF7B1FA2),
            () {},
          ),
          _buildQuickActionButton(
            Icons.settings,
            'Pengaturan',
            const Color(0xFFE64A19),
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJuzList() {
    final List<Map<String, dynamic>> juzList = [
      {'number': 1, 'name': 'Al-Fatihah - Al-Baqarah', 'arabic': 'الفاتحة - البقرة', 'verses': 148},
      {'number': 2, 'name': 'Al-Baqarah', 'arabic': 'البقرة', 'verses': 111},
      {'number': 3, 'name': 'Al-Baqarah - Ali \'Imran', 'arabic': 'البقرة - آل عمران', 'verses': 126},
      {'number': 4, 'name': 'Ali \'Imran - An-Nisa\'', 'arabic': 'آل عمران - النساء', 'verses': 132},
      {'number': 5, 'name': 'An-Nisa\'', 'arabic': 'النساء', 'verses': 124},
      {'number': 6, 'name': 'An-Nisa\' - Al-Ma\'idah', 'arabic': 'النساء - المائدة', 'verses': 111},
      {'number': 7, 'name': 'Al-Ma\'idah - Al-An\'am', 'arabic': 'المائدة - الأنعام', 'verses': 149},
      {'number': 8, 'name': 'Al-An\'am - Al-A\'raf', 'arabic': 'الأنعام - الأعراف', 'verses': 142},
      {'number': 9, 'name': 'Al-A\'raf - Al-Anfal', 'arabic': 'الأعراف - الأنفال', 'verses': 159},
      {'number': 10, 'name': 'Al-Anfal - At-Taubah', 'arabic': 'الأنفال - التوبة', 'verses': 129},
      {'number': 11, 'name': 'At-Taubah - Yunus', 'arabic': 'التوبة - يونس', 'verses': 123},
      {'number': 12, 'name': 'Yunus - Hud', 'arabic': 'يونس - هود', 'verses': 111},
      {'number': 13, 'name': 'Hud - Yusuf', 'arabic': 'هود - يوسف', 'verses': 110},
      {'number': 14, 'name': 'Yusuf - Ibrahim', 'arabic': 'يوسف - إبراهيم', 'verses': 113},
      {'number': 15, 'name': 'Al-Hijr - Al-Isra\'', 'arabic': 'الحجر - الإسراء', 'verses': 120},
      {'number': 16, 'name': 'Al-Isra\' - Al-Kahf', 'arabic': 'الإسراء - الكهف', 'verses': 128},
      {'number': 17, 'name': 'Al-Kahf - Taha', 'arabic': 'الكهف - طه', 'verses': 114},
      {'number': 18, 'name': 'Taha - Al-Hajj', 'arabic': 'طه - الحج', 'verses': 110},
      {'number': 19, 'name': 'Al-Hajj - Al-Furqan', 'arabic': 'الحج - الفرقان', 'verses': 113},
      {'number': 20, 'name': 'Al-Furqan - An-Naml', 'arabic': 'الفرقان - النمل', 'verses': 133},
      {'number': 21, 'name': 'An-Naml - Al-\'Ankabut', 'arabic': 'النمل - العنكبوت', 'verses': 112},
      {'number': 22, 'name': 'Al-\'Ankabut - Ahzab', 'arabic': 'العنكبوت - الأحزاب', 'verses': 78},
      {'number': 23, 'name': 'Al-Ahzab - Ya-Sin', 'arabic': 'الأحزاب - يس', 'verses': 118},
      {'number': 24, 'name': 'Ya-Sin - Az-Zumar', 'arabic': 'يس - الزمر', 'verses': 77},
      {'number': 25, 'name': 'Az-Zumar - Fussilat', 'arabic': 'الزمر - فصلت', 'verses': 77},
      {'number': 26, 'name': 'Fussilat - Al-Jathiyah', 'arabic': 'فصلت - الجاثية', 'verses': 81},
      {'number': 27, 'name': 'Al-Jathiyah - Adh-Dhariyat', 'arabic': 'الجاثية - الذاريات', 'verses': 84},
      {'number': 28, 'name': 'Adh-Dhariyat - Al-Hadid', 'arabic': 'الذاريات - الحديد', 'verses': 88},
      {'number': 29, 'name': 'Al-Hadid - At-Tahrim', 'arabic': 'الحديد - التحريم', 'verses': 85},
      {'number': 30, 'name': 'At-Tahrim - An-Nas', 'arabic': 'التحريم - الناس', 'verses': 137},
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Daftar Juz',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: juzList.length,
            separatorBuilder: (context, index) => Divider(
              color: Colors.grey[200],
              height: 1,
            ),
            itemBuilder: (context, index) {
              final juz = juzList[index];
              return _buildJuzCard(juz);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildJuzCard(Map<String, dynamic> juz) {
    return InkWell(
      onTap: () {
        // Navigate to Juz detail page
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Membuka Juz ${juz['number']}: ${juz['name']}'),
            backgroundColor: const Color(0xFF2E7D32),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Juz Number Circle
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '${juz['number']}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            
            // Juz Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Juz ${juz['number']}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    juz['name'],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    juz['arabic'],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontFamily: 'Arabic',
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
            
            // Verses count and arrow
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${juz['verses']} ayat',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF2E7D32),
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book),
          label: 'Al-Quran',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark),
          label: 'Bookmark',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Cari',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }
}
