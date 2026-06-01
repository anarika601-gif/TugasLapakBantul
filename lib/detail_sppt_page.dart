import 'package:flutter/material.dart';

class DetailSpptPage extends StatelessWidget {
  const DetailSpptPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    
    final String nop = args?['nop'] ?? '378429749820294337';
    final String tahun = args?['tahun'] ?? '2024';
    final String nama = args?['nama'] ?? 'AHMAD NABIL BAHROIN ROGER SUMATRA';
    final String status = args?['status'] ?? 'Lunas';
    
    final bool isLunas = status.toLowerCase() == 'lunas';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'detail-sppt',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('No. NOP', nop),
            const SizedBox(height: 16),
            _buildSection(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                      children: [
                        TextSpan(text: 'Alamat Lengkap WP : '),
                        TextSpan(
                          text: 'Kab Bantul, Kec. Sewon, DS Ngireng-ireng, RT01/RW01',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _buildLabelCard(
              label: 'Lokasi',
              value: 'DS. Ngireng-ireng, RT01/RW01',
              valueBold: true,
            ),
            const SizedBox(height: 12),
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isLunas ? const Color(0xFF2ECC71) : Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'Denda', value: isLunas ? 'Rp. 0' : 'Rp. 50,000'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'NJOP Bumi', value: 'Rp. 300,000'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'NJOP Bangunan', value: 'Rp. 0'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'Luas Bumi', value: '227m²'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'Luas Bangunan', value: '0m²'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'Kelas Bumi', value: 'A045'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'Kelas Bangunan', value: '-'),
            const SizedBox(height: 12),
            _buildLabelCard(label: 'Tahun', value: tahun),
            const SizedBox(height: 12),
            _buildLabelCard(
              label: 'PBB Terhutang', 
              value: isLunas ? 'Rp. 7,500' : 'Rp. 7,500 + Denda',
            ),
            const SizedBox(height: 24),
            if (!isLunas)
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur pembayaran akan segera hadir')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0d3b66),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Bayar Sekarang'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          '$label ',
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSection({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildLabelCard({
    required String label,
    required String value,
    bool valueBold = false,
  }) {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              color: Colors.black87,
              fontWeight: valueBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}