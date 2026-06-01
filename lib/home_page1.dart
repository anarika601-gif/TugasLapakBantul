import 'package:flutter/material.dart';
import 'pbb_page4.dart';
import 'layanan_keliling3.dart';

class HomePage1 extends StatelessWidget {
  const HomePage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // Header dengan nama "Beranda"
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Beranda',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Klik tab Profil di bagian bawah'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.grey[400],
                      child: const Icon(Icons.person, size: 20, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            
            // Banner LaPak Bantul
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E4D7B), Color(0xFF0D3B66)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LaPak Bantul',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Pusat layanan pajak terpadu',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(Icons.receipt_long, size: 30, color: Color(0xFF1E4D7B)),
                  ),
                ],
              ),
            ),
            
            // Grid Menu - 2 Kolom
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.1,
                  children: [
                    _buildMenuItem(
                      icon: Icons.description,
                      label: 'PBB',
                      color: const Color(0xFF1B4B7F),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PBBPage()),
                        );
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.description,
                      label: 'BPHTB',
                      color: const Color(0xFF2ECC71),
                      onTap: () {
                        _showDevelopmentToast(context, 'BPHTB');
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.description,
                      label: 'Rekap',
                      color: const Color(0xFFF39C12),
                      onTap: () {
                        _showDevelopmentToast(context, 'Rekap');
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.local_shipping,
                      label: 'Layanan Keliling',
                      color: const Color(0xFFE74C3C),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LayananKelilingPage()),
                        );
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.directions_car,
                      label: 'Kendaraan',
                      color: const Color(0xFF9B59B6),
                      onTap: () {
                        _showDevelopmentToast(context, 'Kendaraan');
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.store,
                      label: 'Usaha',
                      color: const Color(0xFF3498DB),
                      onTap: () {
                        _showDevelopmentToast(context, 'Usaha');
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.info,
                      label: 'Informasi',
                      color: const Color(0xFF1ABC9C),
                      onTap: () {
                        _showDevelopmentToast(context, 'Informasi');
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.apps,
                      label: 'Lainnya',
                      color: const Color(0xFF95A5A6),
                      onTap: () {
                        _showDevelopmentToast(context, 'Lainnya');
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.api,
                      label: 'API Demo',
                      color: const Color(0xFFE67E22),
                      onTap: () {
                        _showDevelopmentToast(context, 'API Demo');
                      },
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

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                size: 40,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDevelopmentToast(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Fitur $feature sedang dikembangkan'),
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}