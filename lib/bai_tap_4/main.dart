import 'package:flutter/material.dart';

//void main() {
//  runApp(const MyApp());
//}

class Bai4App extends StatelessWidget {
  const Bai4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Feedback Form UI',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        // Màu nền chung hơi hồng nhạt giống ảnh
        scaffoldBackgroundColor: const Color(0xFFFFF5F5),
      ),
      home: const FeedbackScreen(),
    );
  }
}

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  // Biến lưu giá trị dropdown, mặc định là '4 sao' giống ảnh
  String? _selectedRating = '4 sao';
  
  // Danh sách các lựa chọn đánh giá
  final List<String> _ratings = ['1 sao', '2 sao', '3 sao', '4 sao', '5 sao'];

  @override
  Widget build(BuildContext context) {
    // Định nghĩa màu cam chủ đạo giống ảnh
    const Color primaryOrange = Color(0xFFFF5722);
    // Định nghĩa màu viền nâu/xám nhạt
    final Color borderColor = Colors.brown.shade300;

    return Scaffold(
      // 1. Header
      appBar: AppBar(
        title: const Text(
          "Gửi phản hồi",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 2. Ô nhập Họ tên
            TextField(
              decoration: InputDecoration(
                hintText: "Họ tên",
                hintStyle: TextStyle(color: Colors.grey[700]),
                prefixIcon: Icon(Icons.person, color: Colors.grey[800]),
                // Nền hơi trắng/trong suốt
                filled: true,
                fillColor: Colors.transparent,
                // Viền bo tròn
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primaryOrange, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),

            const SizedBox(height: 20),

            // 3. Dropdown chọn đánh giá (Sao)
            DropdownButtonFormField<String>(
              value: _selectedRating,
              decoration: InputDecoration(
                labelText: "Đánh giá (1 - 5 sao)", // Nhãn nằm trên viền
                labelStyle: TextStyle(color: Colors.grey[700], fontSize: 14),
                prefixIcon: Icon(Icons.star, color: Colors.grey[800]),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primaryOrange, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              ),
              icon: const Icon(Icons.arrow_drop_down),
              items: _ratings.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedRating = newValue;
                });
              },
            ),

            const SizedBox(height: 20),

            // 4. Ô nhập Nội dung góp ý (Nhiều dòng)
            TextField(
              maxLines: 6, // Độ cao khoảng 6 dòng
              decoration: InputDecoration(
                hintText: "Nội dung góp ý",
                hintStyle: TextStyle(color: Colors.grey[700]),
                // Icon nằm ở góc trên cùng bên trái
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(bottom: 90), // Đẩy icon lên trên
                  child: Icon(Icons.feedback_outlined, color: Colors.grey[800]),
                ),
                filled: true,
                fillColor: Colors.transparent,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primaryOrange, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
              ),
            ),

            const SizedBox(height: 40),

            // 5. Nút Gửi phản hồi
            SizedBox(
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  // Xử lý gửi phản hồi tại đây
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Đã gửi phản hồi thành công!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryOrange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30), // Bo tròn nhiều (Stadium)
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  elevation: 2,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min, // Độ rộng vừa đủ nội dung
                  children: [
                    Icon(Icons.send, size: 20),
                    SizedBox(width: 10),
                    Text(
                      "Gửi phản hồi",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}