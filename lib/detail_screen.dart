// detail_screen.dart

import 'package:flutter/material.dart';
import 'tourism_place.dart';

var informationTextStyle = const TextStyle(
  fontFamily: 'Oxygen',
  color: Colors.white70, // Warna teks abu-abu terang agar nyaman dibaca di dark mode
);

class DetailScreen extends StatelessWidget {
  final TourismPlace place;

  const DetailScreen({Key? key, required this.place}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Background gelap pekat (Sangar)
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Tampilan Gambar Utama dengan Gradient
            Stack(
              children: [
                Image.asset(
                  place.imageAsset,
                  fit: BoxFit.cover,
                  height: 350, // Gambar dibikin lebih tinggi
                  width: double.infinity,
                ),
                // Efek gradient hitam di bawah gambar agar menyatu dengan background
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 120,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Color(0xFF121212), // Warna sama dengan background scaffold
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                // Tombol Back transparan
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.black.withOpacity(0.5),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                )
              ],
            ),

            // Bagian Nama Tempat
            Container(
              margin: const EdgeInsets.only(top: 8.0),
              child: Text(
                place.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 34.0,
                  fontFamily: 'Staatliches',
                  color: Colors.white,
                  letterSpacing: 2.0, // Spasi huruf dilebarkan sedikit
                ),
              ),
            ),

            // Kotak Info (Hari, Jam, Harga) dengan efek melayang
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E), // Abu-abu gelap
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 15,
                    offset: const Offset(0, 8), // Bayangan jatuh ke bawah
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  _buildInfoColumn(Icons.calendar_today, place.openDays),
                  _buildInfoColumn(Icons.access_time, place.openTime),
                  _buildInfoColumn(Icons.monetization_on, place.ticketPrice),
                ],
              ),
            ),

            // Bagian Deskripsi
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                place.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontFamily: 'Oxygen',
                  color: Colors.white70,
                  height: 1.5, // Jarak antar baris teks
                ),
              ),
            ),

            // Judul Galeri
            const Padding(
              padding: EdgeInsets.only(left: 24.0, top: 32.0, bottom: 12.0),
              child: Text(
                "Galeri Foto",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Oxygen',
                ),
              ),
            ),

            // Bagian Galeri Foto Dinamis dengan Styling
            SizedBox(
              height: 160,  
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: place.galleryImages.map((image) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12.0, bottom: 16.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 8,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          image,
                          width: 130, // Lebar gambar galeri
                          fit: BoxFit.cover, // Agar gambar tidak penyok
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 30), // Ruang kosong di paling bawah
          ],
        ),
      ),
    );
  }

  // Fungsi tambahan agar kode pembuatan ikon tidak berulang dan lebih rapi
  Widget _buildInfoColumn(IconData icon, String text) {
    return Column(
      children: <Widget>[
        Icon(icon, color: Colors.amberAccent, size: 30), // Warna ikon aksen emas/kuning
        const SizedBox(height: 8.0),
        Text(text, style: informationTextStyle),
      ],
    );
  }
}