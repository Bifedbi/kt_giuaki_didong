import 'package:flutter/material.dart';
import 'dart:math';

//void main() {
//  runApp(const MyApp());
//}

class Bai8App extends StatelessWidget {
  const Bai8App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Tắt banner "Debug"
      debugShowCheckedModeBanner: false,
      home: ColorChangerScreen(),
    );
  }
}

class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({Key? key}) : super(key: key);

  @override
  _ColorChangerScreenState createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
  // Biến để lưu màu nền và tên màu hiện tại
  Color _backgroundColor = Colors.purple;
  String _colorName = "Tím";

  // Màu gốc để đặt lại
  final Color _defaultColor = Colors.purple;
  final String _defaultColorName = "Tím";

  // Danh sách các màu và tên màu để thay đổi ngẫu nhiên
  final List<Map<String, dynamic>> _colorOptions = [
    {'color': Colors.red, 'name': 'Đỏ'},
    {'color': Colors.blue, 'name': 'Xanh dương'},
    {'color': Colors.green, 'name': 'Xanh lá'},
    {'color': Colors.yellow, 'name': 'Vàng'},
    {'color': Colors.orange, 'name': 'Cam'},
    {'color': Colors.pink, 'name': 'Hồng'},
    {'color': Colors.teal, 'name': 'Xanh mòng két'},
    {'color': Colors.purple, 'name': 'Tím'},
  ];

  // Hàm thay đổi màu ngẫu nhiên
  void _changeColor() {
    final random = Random();
    // Lấy một màu ngẫu nhiên từ danh sách
    final newColorData = _colorOptions[random.nextInt(_colorOptions.length)];

    // Cập nhật trạng thái (state) để build lại giao diện
    setState(() {
      _backgroundColor = newColorData['color'];
      _colorName = newColorData['name'];
    });
  }

  // Hàm đặt lại màu về ban đầu
  void _resetColor() {
    setState(() {
      _backgroundColor = _defaultColor;
      _colorName = _defaultColorName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. App Bar
      appBar: AppBar(
        // Màu nền App Bar
        backgroundColor: Colors.green[700], // Màu xanh đậm
        // Icon bên trái
        leading: Icon(
          Icons.color_lens, // Icon giống như trong hình
          color: Colors.white,
        ),
        // Tiêu đề
        title: Text(
          'Ứng dụng Đổi màu nền',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 4.0, // Thêm bóng mờ cho App Bar
      ),

      // 2. Thân ứng dụng
      body: Container(
        // Màu nền cho toàn bộ body, lấy từ state
        color: _backgroundColor,
        // Căn giữa toàn bộ nội dung
        child: Center(
          child: Column(
            // Căn giữa theo chiều dọc
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 3. Văn bản "Màu hiện tại"
              Text(
                'Màu hiện tại',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28, // Kích thước lớn hơn
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 10.0,
                      color: Colors.black.withOpacity(0.3),
                      offset: Offset(2.0, 2.0),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10), // Khoảng cách

              // 4. Văn bản tên màu
              Text(
                _colorName, // Lấy tên màu từ state
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20, // Kích thước nhỏ hơn
                ),
              ),
              SizedBox(height: 40), // Khoảng cách lớn hơn

              // 5. Hàng chứa 2 nút bấm
              Row(
                // Căn giữa 2 nút bấm theo chiều ngang
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 6. Nút "Đổi màu"
                  ElevatedButton.icon(
                    onPressed: _changeColor, // Gọi hàm _changeColor khi nhấn
                    icon: Icon(Icons.color_lens_outlined, color: Colors.white),
                    label: Text(
                      'Đổi màu',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[600], // Màu nền nút
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      // Bo tròn các góc
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                  ),

                  SizedBox(width: 20), // Khoảng cách giữa 2 nút

                  // 7. Nút "Đặt lại"
                  ElevatedButton.icon(
                    onPressed: _resetColor, // Gọi hàm _resetColor khi nhấn
                    icon: Icon(Icons.refresh, color: Colors.white),
                    label: Text(
                      'Đặt lại',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black54, // Màu nền nút (xám đen)
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      // Bo tròn các góc
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}