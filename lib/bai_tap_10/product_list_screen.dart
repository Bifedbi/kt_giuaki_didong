import 'package:flutter/material.dart';
import 'api_service.dart';
import 'product_model.dart';
import 'product_item.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // 1. Biến lưu TẤT CẢ sản phẩm (Dữ liệu gốc từ API)
  List<Product> _allProducts = [];
  
  // 2. Biến lưu sản phẩm ĐANG HIỂN THỊ (Sẽ thay đổi khi tìm kiếm)
  List<Product> _foundProducts = [];
  
  bool _isLoading = true; // Để hiển thị vòng xoay khi đang tải

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  // Hàm gọi API và lưu vào biến
  void _fetchProducts() async {
    try {
      ApiService apiService = ApiService();
      var products = await apiService.fetchProducts();
      
      setState(() {
        _allProducts = products;
        _foundProducts = products; // Ban đầu thì danh sách hiển thị = danh sách gốc
        _isLoading = false;
      });
    } catch (e) {
      // Xử lý lỗi đơn giản (bạn có thể show dialog)
      setState(() {
        _isLoading = false;
      });
      print("Lỗi tải dữ liệu: $e");
    }
  }

  // 3. Hàm lọc sản phẩm (Logic tìm kiếm)
  void _runFilter(String enteredKeyword) {
    List<Product> results = [];
    if (enteredKeyword.isEmpty) {
      // Nếu không nhập gì thì hiển thị tất cả
      results = _allProducts;
    } else {
      // Lọc theo tên sản phẩm (không phân biệt hoa thường)
      results = _allProducts
          .where((product) =>
              product.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    // Cập nhật lại giao diện
    setState(() {
      _foundProducts = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Duy Hưng Shopeefake"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          // --- PHẦN THANH TÌM KIẾM MỚI THÊM ---
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              onChanged: (value) => _runFilter(value), // Gọi hàm lọc khi gõ chữ
              decoration: InputDecoration(
                labelText: 'Tìm kiếm sản phẩm...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none, // Bỏ viền
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          
          // --- DANH SÁCH SẢN PHẨM ---
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _foundProducts.isEmpty
                    ? const Center(child: Text("Không tìm thấy sản phẩm nào"))
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: _foundProducts.length, // Dùng danh sách đã lọc
                        itemBuilder: (context, index) {
                          return ProductItem(product: _foundProducts[index]);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}