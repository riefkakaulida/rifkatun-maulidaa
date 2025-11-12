import 'package:flutter/material.dart';

class PenilaianPage extends StatefulWidget {
  const PenilaianPage({super.key});

  @override
  PenilaianPageState createState() => PenilaianPageState();
}

class PenilaianPageState extends State<PenilaianPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _kreativitasController = TextEditingController();
  final TextEditingController _kerapianController = TextEditingController();

  // optional: menyimpan hasil setelah submit
  String? _namaTersimpan;
  double _nilaiKreativitasTersimpan = 0;
  double _nilaiKerapianTersimpan = 0;

  @override
  void dispose() {
    _namaController.dispose();
    _kreativitasController.dispose();
    _kerapianController.dispose();
    super.dispose();
  }

  void _simpanPenilaian() {
    if (!_formKey.currentState!.validate()) return;

    final nama = _namaController.text.trim();
    final kreatif = double.tryParse(_kreativitasController.text.replaceAll(',', '.')) ?? 0;
    final kerapian = double.tryParse(_kerapianController.text.replaceAll(',', '.')) ?? 0;

    setState(() {
      _namaTersimpan = nama;
      _nilaiKreativitasTersimpan = kreatif;
      _nilaiKerapianTersimpan = kerapian;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Penilaian $nama berhasil disimpan!')),
    );

    // Jika mau, reset field (opsional)
    // _formKey.currentState!.reset();
    // _namaController.clear();
    // _kreativitasController.clear();
    // _kerapianController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Penilaian Juri'),
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey[50],
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Colors.indigo,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Form Penilaian Juri',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _namaController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Peserta',
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) => (value == null || value.trim().isEmpty) ? 'Masukkan nama peserta' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _kreativitasController,
                        decoration: const InputDecoration(
                          labelText: 'Nilai Kreativitas (0-100)',
                          prefixIcon: Icon(Icons.lightbulb),
                        ),
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'Masukkan nilai kreativitas';
                          final v = double.tryParse(value.replaceAll(',', '.'));
                          if (v == null) return 'Masukkan angka yang valid';
                          if (v < 0 || v > 100) return 'Nilai harus antara 0 - 100';
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _kerapianController,
                        decoration: const InputDecoration(
                          labelText: 'Nilai Kerapian (0-100)',
                          prefixIcon: Icon(Icons.format_paint),
                        ),
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'Masukkan nilai kerapian';
                          final v = double.tryParse(value.replaceAll(',', '.'));
                          if (v == null) return 'Masukkan angka yang valid';
                          if (v < 0 || v > 100) return 'Nilai harus antara 0 - 100';
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _simpanPenilaian,
                          icon: const Icon(Icons.save),
                          label: const Text('Simpan Penilaian'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Menampilkan hasil yang tersimpan sebagai konfirmasi
                if (_namaTersimpan != null)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.assignment_turned_in,
                              color: Colors.green,
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Hasil Penilaian: $_namaTersimpan',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildScoreCard(
                                'Kreativitas',
                                _nilaiKreativitasTersimpan,
                                Colors.orange,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildScoreCard(
                                'Kerapian',
                                _nilaiKerapianTersimpan,
                                Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScoreCard(String label, double score, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            score.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
