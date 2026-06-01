import 'package:flutter/material.dart';
import 'pbb_page5.dart';

class PBBPage extends StatefulWidget {
  const PBBPage({super.key});

  @override
  State<PBBPage> createState() => _PBBPageState();
}

class _PBBPageState extends State<PBBPage> {
  final TextEditingController _nopController = TextEditingController();

  void _searchNOP() {
    if (_nopController.text.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PBBResultPage(nop: _nopController.text),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan NOP terlebih dahulu'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
                controller: _nopController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Masukan NOP...",
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => _searchNOP(),
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(height: 80),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xff0d3b66),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Masukan NOP untuk melihat\nrincian pajak.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _searchNOP,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0d3b66),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Cari NOP'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}