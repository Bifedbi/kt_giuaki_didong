import 'package:flutter/material.dart';

import 'bai_tap_1/main.dart';
import 'bai_tap_2/main.dart';
import 'bai_tap_3/main.dart';
import 'bai_tap_4/main.dart';
import 'bai_tap_5/main.dart';
import 'bai_tap_6/main.dart';
import 'bai_tap_7/main.dart';
import 'bai_tap_8/main.dart';
import 'bai_tap_9/main.dart';
import 'bai_tap_10/main.dart';
import 'bai_tap_11/main.dart';

// --- KHU VỰC IMPORT CÁC BÀI TẬP CỦA BẠN ---
// Bạn cần import file chứa widget của các bài tập cũ vào đây
// Ví dụ: import 'bai_tap_1/main_bai1.dart';
// Tạm thời tôi sẽ tạo các Widget giả (Placeholder) ở dưới cùng để demo.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bộ Sưu Tập Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Dùng giao diện Material 3 mới nhất cho đẹp
      ),
      home: const MainDashboard(),
    );
  }
}

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  // Biến để theo dõi bài tập đang được chọn (mặc định là 0 - Bài 1)
  int _selectedIndex = 0;

  // --- DANH SÁCH CÁC MÀN HÌNH BÀI TẬP ---
  // Bạn thay thế các PlaceholderWidget bằng tên Widget thật của bạn
  // Ví dụ: [ BaiTap1Screen(), BaiTap2Screen(), ... ]
  final List<Widget> _pages = [
    const Bai1App(), // Thay bằng Widget bài 1 của bạn
    const Bai2App(), // Thay bằng Widget bài 2 của bạn
    const Bai3App(), // Thay bằng Widget bài 3 của bạn
    const Bai4App(), // ...
    const Bai5App(),
    const Bai6App(),
    const Bai7App(),
    const Bai8App(),
    const Bai9App(),
    const Bai10App(),
    const Bai11App(),
  ];

  // Danh sách tên hiển thị trên Menu
  final List<String> _menuTitles = [
    "Bài 1",
    "Bài 2",
    "Bài 3",
    "Bài 4",
    "Bài 5",
    "Bài 6",
    "Bài 7",
    "Bài 8",
    "Bài 9",
    "Bài 10",
    "Bài 11",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Row giúp chia màn hình thành 2 phần trái/phải
      body: Row(
        children: [
          // --- PHẦN 1: MENU BÊN TRÁI ---
          Container(
            width: 150, // Chiều rộng cố định cho menu
            color: const Color(0xFF1E293B), // Màu nền tối sang trọng
            child: Column(
              children: [
                // Header của Menu
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: const Text(
                    "MENU",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const Divider(color: Colors.white24),
                // Danh sách các nút bấm
                Expanded(
                  child: ListView.builder(
                    itemCount: _menuTitles.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedIndex == index;
                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.blueAccent // Màu khi được chọn
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          title: Text(
                            _menuTitles[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.white70,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          leading: Icon(
                            Icons.dashboard_customize,
                            color: isSelected ? Colors.white : Colors.white70,
                          ),
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                // Footer nhỏ (tùy chọn)
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    "Dev by You",
                    style: TextStyle(color: Colors.white30, fontSize: 12),
                  ),
                )
              ],
            ),
          ),

          // --- PHẦN 2: NỘI DUNG BÊN PHẢI ---
          Expanded(
            child: Container(
              color: Colors.grey[100], // Màu nền nhẹ cho phần nội dung
              child: _pages[_selectedIndex], // Hiển thị Widget tương ứng
            ),
          ),
        ],
      ),
    );
  }
}


