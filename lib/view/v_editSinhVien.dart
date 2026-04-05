import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../model/sinhvien.dart';

class EditSinhVien extends StatefulWidget {
  final SinhVien sv;

  const EditSinhVien({super.key, required this.sv});

  @override
  State<EditSinhVien> createState() => _EditSinhVienState();
}

class _EditSinhVienState extends State<EditSinhVien> {
  late TextEditingController _txtTen;
  late TextEditingController _txtEmail;

  final DatabaseHelper db = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _txtTen = TextEditingController(text: widget.sv.name);
    _txtEmail = TextEditingController(text: widget.sv.email);
  }

  Future<void> _updateSinhVien() async {
    String name = _txtTen.text.trim();
    String email = _txtEmail.text.trim();

    if (name.isEmpty || email.isEmpty) return;

    await db.updateSinhVien(
      SinhVien(
        id: widget.sv.id,
        name: name,
        email: email,
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sửa sinh viên"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _updateSinhVien,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _txtTen,
              decoration: const InputDecoration(
                labelText: "Tên",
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