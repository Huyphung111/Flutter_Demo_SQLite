import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../model/sinhvien.dart';
import 'v_addSinhVien.dart';
import 'v_editSinhVien.dart';

class SinhVienListScreen extends StatefulWidget {
  const SinhVienListScreen({super.key});

  @override
  State<SinhVienListScreen> createState() => _SinhVienListScreenState();
}

class _SinhVienListScreenState extends State<SinhVienListScreen> {
  late Future<List<SinhVien>> svs;
  final DatabaseHelper db = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _loadSinhVien();
  }

  Future<void> _loadSinhVien() async {
    setState(() {
      svs = db.getSinhViens();
    });
  }

  // DELETE
  Future<void> _delete(int id) async {
    await db.deleteSinhVien(id);
    _loadSinhVien();
  }

  // UPDATE đơn giản
  Future<void> _update(SinhVien sv) async {
    await db.updateSinhVien(
      SinhVien(id: sv.id, name: sv.name + " (Updated)", email: sv.email),
    );
    _loadSinhVien();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách sinh viên"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Thêm sinh viên',
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddSinhVien()),
              );

              if (result == true) {
                _loadSinhVien();
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<SinhVien>>(
        future: svs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Chưa có thông tin sinh viên"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              SinhVien sv = snapshot.data![index];

              return Card(
                child: ListTile(
                  title: Text(
                    sv.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(sv.email),

                  // UPDATE khi click
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditSinhVien(sv: sv),
                      ),
                    );

                    if (result == true) {
                      _loadSinhVien();
                    }
                  },

                  // DELETE
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _delete(sv.id!),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
