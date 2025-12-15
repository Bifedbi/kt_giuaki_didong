import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

//void main() {
//  runApp(const MyApp());
//}

class Bai7App extends StatelessWidget {
  const Bai7App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Countdown Timer',
      theme: ThemeData(
        // Đặt theme nền trắng để giống ảnh
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto', // Font chữ phổ biến, sạch sẽ
      ),
      home: const CountdownTimerPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CountdownTimerPage extends StatefulWidget {
  const CountdownTimerPage({super.key});

  @override
  State<CountdownTimerPage> createState() => _CountdownTimerPageState();
}

class _CountdownTimerPageState extends State<CountdownTimerPage> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _currentSeconds = 0;
  bool _isTimerRunning = false;

  // Trạng thái hiển thị chính (ví dụ: 01:24)
  String _displayString = "00:00";
  // Thông báo phụ (ví dụ: Nhập số giây cần đếm)
  String _statusMessage = "Nhập số giây cần đếm";

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Hàm format thời gian giống hệt trong ảnh (84 -> 01:24)
  String _formatDuration(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    String minutesStr = minutes.toString().padLeft(2, '0');
    String secondsStr = seconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  void _startTimer() {
    final input = _controller.text;
    final seconds = int.tryParse(input);

    if (seconds == null || seconds <= 0) {
      setState(() {
        _statusMessage = "Hãy nhập số giây hợp lệ!";
        _displayString = "00:00";
      });
      return;
    }

    if (_isTimerRunning) return;

    setState(() {
      _currentSeconds = seconds;
      _isTimerRunning = true;
      _displayString = _formatDuration(_currentSeconds);
      _statusMessage = "Đang đếm ngược..."; // Thông báo khi đang chạy
      _controller.clear(); // Xoá ô input
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSeconds > 0) {
        setState(() {
          _currentSeconds--;
          _displayString = _formatDuration(_currentSeconds);
        });
      } else {
        _timer?.cancel();
        setState(() {
          _isTimerRunning = false;
          _displayString = "Hết giờ!";
          _statusMessage = "Nhập số giây cần đếm"; // Reset thông báo
        });
      }
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    setState(() {
      _currentSeconds = 0;
      _isTimerRunning = false;
      _displayString = "00:00";
      _statusMessage = "Nhập số giây cần đếm";
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // 1. Header (Giống trong ảnh)
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.black54),
                    onPressed: () {
                      // Thêm hành động đóng (ví dụ: Navigator.pop) nếu đây là modal
                      // Hoặc huỷ timer nếu ở màn hình chính
                      _cancelTimer();
                    },
                  ),
                  const Text(
                    "Bộ đếm thời gian",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              // Dãn ra để đẩy nội dung xuống giữa
              const Spacer(),

              // 2. Ô nhập liệu
              // Ẩn ô nhập liệu khi timer đang chạy để ưu tiên hiển thị
              if (!_isTimerRunning)
                TextField(
                  controller: _controller,
                  textAlign: TextAlign.center, // Căn giữa text
                  style: const TextStyle(fontSize: 20),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  enabled: !_isTimerRunning,
                  decoration: InputDecoration(
                    hintText: "Nhập tổng số giây (ví dụ: 84)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              if (!_isTimerRunning) const SizedBox(height: 20),


              // 3. Thông báo phụ (Giống trong ảnh)
              Text(
                _statusMessage,
                style: const TextStyle(
                  color: Colors.black54, // Màu xám mờ
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),

              // 4. Đồng hồ đếm ngược (Giống trong ảnh)
              Text(
                _displayString,
                style: const TextStyle(
                  fontSize: 72, // Cỡ chữ lớn
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Màu đen rõ
                ),
              ),
              const SizedBox(height: 30),

              // 5. Hai nút bấm (Giống trong ảnh)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Nút Huỷ (Màu xám)
                  SizedBox(
                    width: 130, // Đặt chiều rộng cố định
                    height: 50,
                    child: ElevatedButton(
                      // Chỉ bật khi timer đang chạy
                      onPressed: _isTimerRunning ? _cancelTimer : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300], // Màu xám nhạt
                        foregroundColor: Colors.black, // Chữ màu đen
                        disabledBackgroundColor: Colors.grey[200], // Màu khi bị vô hiệu hoá
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Huỷ", style: TextStyle(fontSize: 16)),
                    ),
                  ),
                  const SizedBox(width: 20),
                  
                  // Nút Bắt đầu (Màu đen)
                  SizedBox(
                    width: 130, // Đặt chiều rộng cố định
                    height: 50,
                    child: ElevatedButton(
                      // Chỉ bật khi timer KHÔNG chạy
                      onPressed: _isTimerRunning ? null : _startTimer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black, // Màu đen
                        foregroundColor: Colors.white, // Chữ màu trắng
                        disabledBackgroundColor: Colors.grey[700], // Màu khi bị vô hiệu hoá
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Bắt đầu", style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),

              // Dãn ra
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}