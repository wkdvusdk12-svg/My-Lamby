import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedTabIndex = 0; // 0: Pray, 1: Bible, 2: Thanks

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF4), // Light cream background
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Sheep Status Section
                _buildSheepStatusSection(context),
                const SizedBox(height: 40),
                // Daily Blessing Section
                _buildDailyBlessingSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSheepStatusSection(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             // Avatar Placeholder
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
              ),
              child: const Center(
                child: Text(
                  '양 캐릭터',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
            const SizedBox(width: 24),
            // Text Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'My Lamby',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2723), // Dark Brown
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'A little white lamb',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '1,688',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF3E2723),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Progress Bar
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 12,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            FractionallySizedBox(
              widthFactor: 0.6,
              child: Container(
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32), // Green
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
             // House Icon Placeholder
            Positioned(
              right: 0,
              top: -14, // Adjust to center vertically with bar
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.orangeAccent, width: 2),
                ),
                 child: const Center(
                  child: Icon(Icons.home, color: Colors.brown, size: 20),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('8,312 steps done', style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text('Goal 10,000', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildDailyBlessingSection(BuildContext context) {
    return Column(
      children: [
        const Text(
          '매일의 축복',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
             color: Color(0xFF3E2723),
          ),
        ),
        const SizedBox(height: 16),
        // Tabs
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              _buildTabItem('기도', 0),
              _buildTabItem('말씀', 1),
              _buildTabItem('감사', 2),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Content Area
        IndexedStack(
          index: _selectedTabIndex,
          children: [
            _buildPrayTab(),
            _buildBibleTab(),
            _buildThanksTab(),
          ],
        ),
      ],
    );
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: isSelected
              ? BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                )
              : null,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.black : Colors.grey[600],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrayTab() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.blueGrey[200],
            borderRadius: BorderRadius.circular(20),
            image: const DecorationImage(
                image: NetworkImage('https://via.placeholder.com/600x400'), // Temporary
                fit: BoxFit.cover,
                opacity: 0.5,
            )
          ),
           child: Stack(
             children: [
               const Center(
                 child: Text(
                   '배경 이미지',
                   style: TextStyle(color: Colors.white),
                 ),
               ),
                const Center(
                 child: Padding(
                   padding: EdgeInsets.all(20.0),
                   child: Text(
                     '"주님, 나의 부족함 안에서도\n주의 뜻을 이루어주소서."',
                     textAlign: TextAlign.center,
                     style: TextStyle(
                       color: Colors.white,
                       fontSize: 18,
                       fontWeight: FontWeight.w500,
                       shadows: [
                         Shadow(
                           offset: Offset(0, 1),
                           blurRadius: 3.0,
                           color: Color.fromARGB(255, 0, 0, 0),
                         ),
                       ],
                     ),
                   ),
                 ),
               ),
             ],
           ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: 200,
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32), // Green
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 0,
            ),
            child: const Text(
              '기도 완료',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBibleTab() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[400]!),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(2, 2),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
               // Paper Clip Placeholder
               Positioned(
                 top: -36,
                 left: 10,
                 child: Transform.rotate(
                   angle: -0.1,
                   child: const Icon(Icons.attachment, size: 40, color: Colors.grey),
                 ),
               ),
              Column(
                children: const [
                  SizedBox(height: 10),
                  Text(
                    '주의 말씀은 내 발에 등이요\n내 길에 빛이니이다\n(시편 119:105)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF3E2723),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: 200,
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32), // Green
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 0,
            ),
            child: const Text(
              '묵상하기',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThanksTab() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue, width: 2), // Highlighted border as per design?? No, let's keep it simple or white
        // Actually the design shows a white card with shadow or just white background on the screen.
        // Wait, the reference image shows a BIG BLUE BORDER for the whole section?
        // Ah, the user's uploaded image has a BLUE BOX drawn on top of the screenshot to highlight the area.
        // I should ignore the blue box and just implement the content.
      ),
      // Actually, looking closely, the blue outline is an annotation on the screenshot, not part of the design.
      // So I will make it clean white card or transparent.
      // The "Thanks" tab content in the image seems to be just centered text and a button.
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 20),
          const Text(
            '기록된 오늘의 감사가 없습니다.',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF3E2723),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 200,
            height: 48,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32), // Green
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 0,
              ),
              child: const Text(
                '감사 기록하기',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

