import 'package:flutter/material.dart';
import 'package:latihankuis/models/datagame.dart';

class DetailPage extends StatefulWidget {
  final Game game;

  const DetailPage({super.key, required this.game});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isLiked = false; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. BAGIAN ATAS: Gambar & Tombol Melayang
            Stack(
              children: [
                // Menampilkan Gambar Game
                Image.network(
                  widget.game.gambar,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    Container(height: 300, color: Colors.grey),
                ),
                
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Tombol Back Melayang (5 Poin)
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.black),
                            onPressed: () {
                              Navigator.pop(context); // Berfungsi untuk kembali
                            },
                          ),
                        ),
                        
                        // Tombol Like Interaktif (10 Poin)
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(
                            icon: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              color: isLiked ? Colors.red : Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                isLiked = !isLiked; // Mengubah state like
                              });
                              
                              // Munculkan pop-up kecil di bawah
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(isLiked ? "Ditambahkan ke Favorit" : "Dihapus dari Favorit"),
                                  duration: const Duration(milliseconds: 800),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // 2. BAGIAN BAWAH: Detail Informasi (15 Poin)
            Container(
              // Efek overlap (menimpa gambar sedikit) agar terlihat rapi seperti desain modern
              transform: Matrix4.translationValues(0.0, -15.0, 0.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Column(
                  children: [
                    // Judul Game (Posisi Tengah sesuai gambar)
                    Text(
                      widget.game.judul,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    // Tanggal Rilis & Publisher (Posisi Tengah, warna Abu-abu)
                    Text(
                      widget.game.TanggalRilis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Garis Pemisah (Divider)
                    const Divider(thickness: 1),
                    const SizedBox(height: 16),
                    
                    // Deskripsi Game
                    Text(
                      widget.game.deskripsi,
                      textAlign: TextAlign.justify, // Teks rata kanan kiri
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5, // Jarak antar baris agar nyaman dibaca
                      ),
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
}