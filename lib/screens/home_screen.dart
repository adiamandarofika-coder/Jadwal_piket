import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/jadwal_provider.dart';
import '../utils/constants.dart';
import 'add_edit_jadwal_screen.dart';
import 'detail_jadwal_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        Provider.of<JadwalProvider>(context, listen: false).loadJadwal();
      }
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(Constants.isLoggedIn, false);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Jadwal Piket'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
             tooltip: 'Logout',
          ),
        ],
      ),
      body: Consumer<JadwalProvider>(
        builder: (context, provider, child) {
          if (provider.jadwalList.isEmpty) {
            return const Center(child: Text('Belum ada jadwal piket'));
          }
          return ListView.builder(
            itemCount: provider.jadwalList.length,
            itemBuilder: (context, index) {
              final jadwal = provider.jadwalList[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(jadwal.namaPetugas[0].toUpperCase()),
                  ),
                  title: Text(jadwal.namaPetugas),
                  subtitle: Text('${jadwal.hari}, ${jadwal.tanggal}'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailJadwalScreen(jadwal: jadwal),
                      ),
                    ).then((_) {
                       // Refresh list mostly handled by provider, but just in case
                       provider.loadJadwal();
                    });
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddEditJadwalScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
