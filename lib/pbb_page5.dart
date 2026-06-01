import 'package:flutter/material.dart';
import 'detail_sppt_page.dart';

class PBBResultPage extends StatelessWidget {
  final String nop;
  
  const PBBResultPage({super.key, required this.nop});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> spptList = [
      {
        'tahun': 'SPPT 2021',
        'alamat': 'DS. Ngireng-ireng RT01/RW01',
        'status': 'Belum lunas',
        'statusColor': Colors.red,
        'nominal': '200.000',
        'nop': '378429749820294337',
        'nama': 'AHMAD NABIL BAHROIN ROGER SUMATRA',
      },
      {
        'tahun': 'SPPT 2020',
        'alamat': 'DS. Ngireng-ireng RT01/RW01',
        'status': 'Lunas',
        'statusColor': Colors.green,
        'nominal': '176.000',
        'nop': '378429749820294337',
        'nama': 'AHMAD NABIL BAHROIN ROGER SUMATRA',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff5f6f8),
      appBar: AppBar(
        title: const Text(
          "PBB",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: TextEditingController(text: nop),
                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Masukan NOP...",
                  border: InputBorder.none,
                ),
                readOnly: true,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xff0d3b66).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Color(0xff0d3b66)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Menampilkan hasil untuk NOP: $nop',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xff0d3b66),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: spptList.length,
                itemBuilder: (context, index) {
                  final sppt = spptList[index];
                  return Column(
                    children: [
                      SPPTCard(
                        tahun: sppt['tahun'],
                        alamat: sppt['alamat'],
                        status: sppt['status'],
                        statusColor: sppt['statusColor'],
                        nominal: sppt['nominal'],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailSpptPage(
                                nop: sppt['nop'],
                                tahun: sppt['tahun'].replaceAll('SPPT ', ''),
                                nama: sppt['nama'],
                                status: sppt['status'],
                              ),
                            ),
                          );
                        },
                      ),
                      if (index < spptList.length - 1) const SizedBox(height: 12),
                    ],
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class SPPTCard extends StatelessWidget {
  final String tahun;
  final String alamat;
  final String status;
  final Color statusColor;
  final String nominal;
  final VoidCallback? onTap;

  const SPPTCard({
    super.key,
    required this.tahun,
    required this.alamat,
    required this.status,
    required this.statusColor,
    required this.nominal,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  tahun,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.location_on_outlined,
                    size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    alamat,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "NJOP Bumi dan Bangunan",
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xff0d3b66),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    nominal,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Lihat Detail",
                  style: TextStyle(color: Colors.grey),
                ),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 18, color: Colors.grey),
              ],
            )
          ],
        ),
      ),
    );
  }
}