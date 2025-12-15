import 'package:flutter/material.dart';

//void main() {
//  runApp(const MyApp());
//}

// Widget chính của ứng dụng
class Bai6App extends StatelessWidget {
  const Bai6App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt banner debug
      title: 'Counter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CounterScreen(),
    );
  }
}

// Màn hình chính (StatefulWidget vì giao diện cần thay đổi khi số đếm thay đổi)
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // Biến trạng thái lưu trữ giá trị đếm hiện tại
  int _counter = 0;

  final List<Color> _colors = [
    Colors.black87,    // Cho số 0, 10, -10, ...
    Colors.blue,       // Cho số 1, -1, 11, -11, ...
    Colors.green,      // Cho số 2, -2, 12, -12, ...
    Colors.red,        // Cho số 3, -3, 13, -13, ...
    Colors.orange,     // Cho số 4, -4, 14, -14, ...
    Colors.purple,     // Cho số 5, -5, 15, -15, ...
    Colors.teal,       // Cho số 6, -6, 16, -16, ...
    Colors.pink,       // Cho số 7, -7, 17, -17, ...
    Colors.indigo,     // Cho số 8, -8, 18, -18, ...
    Colors.brown,      // Cho số 9, -9, 19, -19, ...
  ];
  // Hàm tăng giá trị
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // Hàm giảm giá trị
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  // Hàm đặt lại giá trị về 0
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  // Hàm xác định màu chữ dựa trên giá trị hiện tại
  Color _getNumberColor() {
    // Lấy giá trị tuyệt đối (luôn là số dương)
    int value = _counter.abs(); 

    // Dùng phép chia lấy dư (%) để chọn một màu trong danh sách
    // Ví dụ:
    //  - Số 0: 0 % 10 = 0 -> index 0 (Black)
    //  - Số 1: 1 % 10 = 1 -> index 1 (Blue)
    //  - Số -1: |-1| % 10 = 1 % 10 = 1 -> index 1 (Blue)
    //  - Số 3: 3 % 10 = 3 -> index 3 (Red)
    //  - Số -3: |-3| % 10 = 3 % 10 = 3 -> index 3 (Red)
    //  - Số 10: 10 % 10 = 0 -> index 0 (Black - lặp lại)
    //  - Số -10: |-10| % 10 = 10 % 10 = 0 -> index 0 (Black - lặp lại)
    int index = value % _colors.length;
    
    return _colors[index];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // === Phần tiêu đề (AppBar) ===
      appBar: AppBar(
        title: const Text('Ứng dụng Đếm số'),
        centerTitle: true, // Căn giữa tiêu đề giống hình
        backgroundColor: Colors.blue[600], // Màu xanh dương
        foregroundColor: Colors.white, // Màu chữ trắng
        elevation: 4,
      ),

      // === Phần thân (Body) ===
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Căn giữa theo chiều dọc
          children: <Widget>[
            // Dòng chữ "Giá trị hiện tại:"
            const Text(
              'Giá trị hiện tại:',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20), // Khoảng cách

            // Hiển thị số đếm
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 100, // Kích thước chữ lớn
                fontWeight: FontWeight.bold,
                color: _getNumberColor(), // Màu thay đổi theo giá trị
              ),
            ),
            const SizedBox(height: 60), // Khoảng cách lớn trước các nút bấm

            // Hàng chứa 3 nút bấm
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Chia đều khoảng cách
              children: [
                // --- Nút Giảm ---
                _buildCustomButton(
                  label: 'Giảm',
                  icon: Icons.remove,
                  color: Colors.red[700]!,
                  onPressed: _decrementCounter,
                ),

                // --- Nút Đặt lại ---
                 _buildCustomButton(
                  label: 'Đặt lại',
                  icon: Icons.refresh,
                  color: Colors.blueGrey[700]!,
                  onPressed: _resetCounter,
                ),

                // --- Nút Tăng ---
                 _buildCustomButton(
                  label: 'Tăng',
                  icon: Icons.add,
                  color: Colors.green[700]!,
                  onPressed: _incrementCounter,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Hàm hỗ trợ để tạo nút bấm nhất quán (tránh lặp lại code)
  Widget _buildCustomButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white), // Icon màu trắng
      label: Text(
        label,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color, // Màu nền của nút
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30), // Bo tròn góc
        ),
        elevation: 5, // Đổ bóng cho nút
      ),
    );
  }
}