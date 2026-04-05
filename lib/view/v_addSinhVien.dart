import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../model/sinhvien.dart';

class AddSinhVien extends StatefulWidget {
  const AddSinhVien({super.key});

  @override
  State<AddSinhVien> createState() => _AddSinhVienState();
}

class _AddSinhVienState extends State<AddSinhVien> {
  final TextEditingController _txtTen = TextEditingController();
  final TextEditingController _txtEmail = TextEditingController();
  final DatabaseHelper db = DatabaseHelper();

  Future<void> _saveSinhVien() async {
    String name = _txtTen.text.trim();
    String email = _txtEmail.text.trim();

    if (name.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập đầy đủ thông tin")),
      );
      return;
    }

    SinhVien sv = SinhVien(name: name, email: email);
    await db.insertSinhVien(sv);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Lưu thành công")),
    );

    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _txtTen.dispose();
    _txtEmail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thêm sinh viên"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveSinhVien,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _txtTen,
              decoration: const InputDecoration(
                labelText: "Tên sinh viên",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _txtEmail,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}