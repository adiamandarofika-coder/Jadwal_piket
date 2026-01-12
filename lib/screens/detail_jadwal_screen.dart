import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/jadwal_model.dart';
import '../providers/jadwal_provider.dart';
import 'add_edit_jadwal_screen.dart';

class DetailJadwalScreen extends StatelessWidget {
  final Jadwal jadwal;

  const DetailJadwalScreen({super.key, required this.jadwal});

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus Jadwal'),
          content: const Text('Apakah Anda yakin ingin menghapus jadwal ini?'),
          actions: [
            TextButton(
              child: const Text('Batal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
              onPressed: () async {
                final provider = Provider.of<JadwalProvider>(context, listen: false);
                try {
                  await provider.deleteJadwal(jadwal.id!);
                  if (!context.mounted) return;
                  Navigator.of(context).pop(); // Close dialog
                  Navigator.of(context).pop(); // Go back to Home
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Jadwal berhasil dihapus')),
                  );
                } catch (e) {
                  if (!context.mounted) return;
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Gagal menghapus: $e')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Jadwal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddEditJadwalScreen(jadwal: jadwal),
                ),
              ).then((_) {
                 if (context.mounted) {
                   Navigator.pop(context);
                 } 
              });
            },

          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailRow(Icons.person, 'Nama Petugas', jadwal.namaPetugas),
                const Divider(),
                _buildDetailRow(Icons.calendar_today, 'Hari', jadwal.hari),
                const Divider(),
                _buildDetailRow(Icons.date_range, 'Tanggal', jadwal.tanggal),
                const Divider(),
                _buildDetailRow(Icons.description, 'Keterangan', jadwal.keterangan),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
