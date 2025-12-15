import 'package:flutter/material.dart';

//void main() {
//  runApp(const MyApp());
//}

class Bai2App extends StatelessWidget {
  const Bai2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          // Padding được đề cập trong 
          padding: const EdgeInsets.all(16.0),
          child: Column(
            // Column là widget bố cục chính 
            crossAxisAlignment: CrossAxisAlignment.start, // 
            children: [
              // Hàng chứa các icon ở trên cùng
              Row( // 
                mainAxisAlignment: MainAxisAlignment.end, // 
                children: [
                  IconButton( // 
                    icon: const Icon(Icons.notifications_none),
                    onPressed: () {
                      // Xử lý khi nhấn vào icon chuông
                    },
                  ),
                  IconButton( // 
                    icon: const Icon(Icons.extension_outlined),
                    onPressed: () {
                      // Xử lý khi nhấn vào icon puzzle
                    },
                  ),
                ],
              ),
              
              // Thêm một khoảng trống nhỏ
              const SizedBox(height: 16),

              // Văn bản chào mừng
              // Văn bản chào mừng
              RichText(
                text: TextSpan(
                  // Thêm style này vào TextSpan gốc
                  style: DefaultTextStyle.of(context).style.copyWith(
                        fontSize: 32,
                        color: Colors.black, // Đảm bảo màu cơ sở được đặt
                        decoration: TextDecoration.none, // <-- XÓA GẠCH CHÂN
                      ),
                  children: const [
                    TextSpan(
                      text: 'Welcome,\n',
                      // Style này sẽ kế thừa TextDecoration.none từ cha
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: 'Charlie',
                      // Style này cũng kế thừa TextDecoration.none từ cha
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),

              // Khoảng trống giữa văn bản và thanh tìm kiếm
              const SizedBox(height: 24), // 

              // Thanh tìm kiếm
              TextField( // 
                decoration: InputDecoration(
                  hintText: 'Search', // 
                  prefixIcon: const Icon(Icons.search), // 
                  border: OutlineInputBorder( // 
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),

              // Khoảng trống
              const SizedBox(height: 80), //  (ám chỉ SizedBox giữa Search và Saved Places)

              // Tiêu đề "Saved Places"
              Text(
                'Saved Places', // 
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Khoảng trống
              const SizedBox(height: 16),

              // Lưới hiển thị các địa điểm
              Expanded(
                child: GridView.count( // 
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    // Đây là các placeholder.
                    // Bạn cần thay thế 'assets/image1.png' bằng đường dẫn thực tế 
                    // đến các tệp tài sản (assets) của bạn.
                    _buildPlaceCard('assets/image1.png'),
                    _buildPlaceCard('assets/image2.png'),
                    _buildPlaceCard('assets/image3.png'),
                    _buildPlaceCard('assets/image4.png'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget trợ giúp để tạo thẻ địa điểm
  Widget _buildPlaceCard(String imagePath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        // Hiển thị placeholder nếu ảnh không tải được
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey.shade300,
            child: const Center(
              child: Icon(Icons.image_not_supported, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}