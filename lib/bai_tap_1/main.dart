import 'package:flutter/material.dart';

//void main() {
//  runApp(const MyApp());
//}

class Bai1App extends StatelessWidget {
  const Bai1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ClassroomListOnly(),
    );
  }
}

// 1. Model dữ liệu
class Course {
  final String title;
  final String code;
  final String studentCount;
  final String imagePath; // Đổi tên biến cho rõ nghĩa

  Course({
    required this.title,
    required this.code,
    required this.studentCount,
    required this.imagePath,
  });
}

class ClassroomListOnly extends StatelessWidget {
  const ClassroomListOnly({super.key});

  @override
  Widget build(BuildContext context) {
    // Đường dẫn file ảnh trong thư mục assets
    const String imgHonors = "assets/Honors.jpg";
    const String imgRead = "assets/img_read.jpg";
    const String imgGraduation = "assets/img_graduation.jpg";

    final List<Course> courses = [
      Course(
        title: "XML và ứng dụng - Nhóm 1",
        code: "2025-2026.1.TIN4583.001",
        studentCount: "58 học viên",
        imagePath: imgHonors, // Ảnh xám
      ),
      Course(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.006",
        studentCount: "55 học viên",
        imagePath: imgRead, // Ảnh cam
      ),
      Course(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.005",
        studentCount: "52 học viên",
        imagePath: imgRead, // Ảnh cam
      ),
      Course(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.004",
        studentCount: "50 học viên",
        imagePath: imgGraduation, // Ảnh xanh
      ),
      Course(
        title: "Lập trình ứng dụng cho các thiết bị di động",
        code: "2025-2026.1.TIN4403.003",
        studentCount: "52 học viên",
        imagePath: imgHonors, // Ảnh xám
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            return CourseCard(course: courses[index]);
          },
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,
      margin: const EdgeInsets.only(bottom: 10),
      child: Card(
        semanticContainer: true,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        elevation: 0,
        color: Colors.transparent,
        child: Stack(
          children: [
            // Lớp 1: Ảnh nền từ Assets
            Positioned.fill(
              child: Image.asset(
                course.imagePath,
                fit: BoxFit.cover, // Cắt ảnh vừa khung
                errorBuilder: (context, error, stackTrace) {
                  // Nếu quên cấu hình pubspec hoặc sai tên file thì hiện màu xám
                  return Container(
                    color: Colors.grey,
                    child: const Center(
                      child: Text("Lỗi ảnh", style: TextStyle(color: Colors.white)),
                    ),
                  );
                },
              ),
            ),
            
            // Lớp phủ đen mờ nhẹ (để chữ dễ đọc hơn)
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.1)), 
            ),

            // Lớp 2: Nội dung chữ
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              course.code,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.more_horiz, color: Colors.white, size: 28),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  Text(
                    course.studentCount,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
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
}