import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

//void main() {
//  runApp(const MyApp());
//}

// ---------------------------------------------------------
// 1. MODEL USER: Để hứng dữ liệu từ API
// ---------------------------------------------------------
class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final String accessToken;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.accessToken,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      gender: json['gender'],
      image: json['image'],
      accessToken: json['accessToken'] ?? '',
    );
  }
}

class Bai11App extends StatelessWidget {
  const Bai11App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login API Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F4FA),
      ),
      home: const LoginScreen(),
    );
  }
}

// ---------------------------------------------------------
// 2. MÀN HÌNH LOGIN
// ---------------------------------------------------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isObscure = true;
  bool _isLoading = false; // Trạng thái đang tải

  // Mặc định điền sẵn tài khoản test của DummyJSON cho tiện
  final TextEditingController _userController = TextEditingController(text: "emilys");
  final TextEditingController _passController = TextEditingController(text: "emilyspass");

  // Hàm xử lý gọi API
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final url = Uri.parse('https://dummyjson.com/auth/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': _userController.text,
          'password': _passController.text,
          // 'expiresInMins': 30, // tùy chọn
        }),
      );

      if (!mounted) return; // Kiểm tra xem widget còn tồn tại không

      if (response.statusCode == 200) {
        // 1. Parse dữ liệu JSON thành Object User
        final data = jsonDecode(response.body);
        final user = User.fromJson(data);

        // 2. Thông báo thành công
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đăng nhập thành công!'), backgroundColor: Colors.green),
        );

        // 3. Chuyển sang màn hình Profile và truyền user data theo
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen(user: user)),
        );
      } else {
        // Xử lý lỗi từ API trả về (ví dụ sai pass)
        final errorData = jsonDecode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: ${errorData['message']}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi kết nối: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              height: 120,
              color: const Color(0xFF4285F4),
              alignment: Alignment.center,
              padding: const EdgeInsets.only(top: 40),
              child: const Text(
                "Đăng nhập hệ thống",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            const SizedBox(height: 80),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Username Field
                    TextFormField(
                      controller: _userController,
                      decoration: InputDecoration(
                        labelText: "Tên đăng nhập (ví dụ: emilys)",
                        prefixIcon: Icon(Icons.person, color: Colors.grey[800]),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (value) =>
                          (value == null || value.isEmpty) ? 'Vui lòng nhập username' : null,
                    ),
                    
                    const SizedBox(height: 20),

                    // Password Field
                    TextFormField(
                      controller: _passController,
                      obscureText: _isObscure,
                      decoration: InputDecoration(
                        labelText: "Mật khẩu (ví dụ: emilyspass)",
                        prefixIcon: Icon(Icons.lock, color: Colors.grey[800]),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscure ? Icons.remove_red_eye : Icons.visibility_off,
                            color: Colors.red[900],
                          ),
                          onPressed: () => setState(() => _isObscure = !_isObscure),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (value) =>
                          (value == null || value.length < 6) ? 'Mật khẩu quá ngắn' : null,
                    ),

                    const SizedBox(height: 40),

                    // Login Button
                    SizedBox(
                      width: 200,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin, // Disable khi đang load
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4285F4),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.login, size: 20),
                                  SizedBox(width: 8),
                                  Text("Đăng nhập", style: TextStyle(fontSize: 16)),
                                ],
                              ),
                      ),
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

// ---------------------------------------------------------
// 3. MÀN HÌNH PROFILE
// ---------------------------------------------------------
class ProfileScreen extends StatelessWidget {
  final User user;

  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin cá nhân"),
        backgroundColor: const Color(0xFF4285F4),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Đăng xuất: Quay lại màn hình login
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Avatar
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF4285F4), width: 3),
                  boxShadow: [
                     BoxShadow(color: Colors.grey.withValues(alpha: 0.5), blurRadius: 10, offset: const Offset(0, 5))
                  ]
                ),
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(user.image),
                  backgroundColor: Colors.grey[200],
                ),
              ),
              const SizedBox(height: 20),
              
              // Tên đầy đủ
              Text(
                "${user.firstName} ${user.lastName}",
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
              ),
              const SizedBox(height: 8),
              
              // Username
              Text(
                "@${user.username}",
                style: TextStyle(fontSize: 16, color: Colors.grey[600], fontStyle: FontStyle.italic),
              ),
              
              const SizedBox(height: 30),
              
              // Card thông tin chi tiết
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildInfoRow(Icons.email, "Email", user.email),
                      const Divider(),
                      _buildInfoRow(Icons.person_outline, "Giới tính", user.gender),
                      const Divider(),
                      _buildInfoRow(Icons.vpn_key, "ID", user.id.toString()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4285F4)),
          const SizedBox(width: 15),
          Text(
            "$label:",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}