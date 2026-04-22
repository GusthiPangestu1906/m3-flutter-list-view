class TourismPlace {
  String name;
  String location;
  String description;
  String openDays;
  String openTime;
  String ticketPrice;
  String imageAsset;
  List<String> galleryImages;

  TourismPlace({
    required this.name,
    required this.location,
    required this.description,
    required this.openDays,
    required this.openTime,
    required this.ticketPrice,
    required this.imageAsset,
    required this.galleryImages,
  });
}

// Data tempat wisata diubah menjadi New Zealand
var tourismPlaceList = [
  TourismPlace(
    name: 'Hobbiton Movie Set',
    location: 'Matamata, Waikato',
    description:
        'Desa Hobbiton adalah lokasi syuting film The Lord of the Rings dan The Hobbit. Nikmati pemandangan padang rumput hijau dan rumah-rumah Hobbit yang ikonik persis seperti di filmnya.',
    openDays: 'Buka Setiap Hari',
    openTime: '09:00 - 17:00',
    ticketPrice: '\$89 NZD',
    imageAsset: 'images/hobbiton_main.jpg',
    galleryImages: [
      'images/hobbiton_gallery1.jpg',
      'images/hobbiton_gallery2.jpg',
      'images/hobbiton_gallery3.jpg',
    ],
  ),
  TourismPlace(
    name: 'Milford Sound',
    location: 'Fiordland National Park',
    description:
        'Sebuah fiord menakjubkan di Pulau Selatan yang terkenal dengan tebing curam (Mitre Peak), air terjun deras, dan pemandangan alam yang luar biasa indah. Sering disebut sebagai keajaiban dunia ke-8.',
    openDays: 'Buka Setiap Hari',
    openTime: '24 Jam (Tur Kapal Terjadwal)',
    ticketPrice: 'Mulai \$50 NZD',
    imageAsset: 'images/milford_main.jpg',
    galleryImages: [
      'images/milford_gallery1.jpg',
      'images/milford_gallery2.jpg',
      'images/milford_gallery3.jpg',
    ],
  ),
  TourismPlace(
    name: 'Waitomo Glowworm Caves',
    location: 'Waitomo, King Country',
    description:
        'Gua Waitomo terkenal dengan populasi cacing pendar (glowworm) langka bernama Arachnocampa luminosa yang hanya dapat ditemukan di Selandia Baru, menciptakan pemandangan seperti langit bertabur bintang di dalam gua.',
    openDays: 'Buka Setiap Hari',
    openTime: '09:00 - 17:00',
    ticketPrice: '\$55 NZD',
    imageAsset: 'images/waitomo_main.jpg',
    galleryImages: [
      'images/waitomo_gallery1.jpg',
      'images/waitomo_gallery2.jpg',
      'images/waitomo_gallery3.jpg',
    ],
  ),
  TourismPlace(
    name: 'Aoraki / Mount Cook',
    location: 'Canterbury',
    description:
        'Gunung tertinggi di Selandia Baru. Tempat ini menawarkan pemandangan pegunungan alpine yang menakjubkan, danau glasier biru yang jernih, dan jalur pendakian kelas dunia seperti Hooker Valley Track.',
    openDays: 'Buka Setiap Hari',
    openTime: '24 Jam',
    ticketPrice: 'Gratis',
    imageAsset: 'images/mtcook_main.jpg',
    galleryImages: [
      'images/mtcook_gallery1.jpg',
      'images/mtcook_gallery2.jpg',
      'images/mtcook_gallery3.jpg',
    ],
  ),
  TourismPlace(
    name: 'Sky Tower',
    location: 'Auckland CBD',
    description:
        'Menara ikonik setinggi 328 meter di pusat kota Auckland. Menawarkan pemandangan panorama kota 360 derajat, restoran berputar, hingga aktivitas ekstrem seperti SkyJump.',
    openDays: 'Buka Setiap Hari',
    openTime: '09:30 - 20:00',
    ticketPrice: '\$32 NZD',
    imageAsset: 'images/skytower_main.jpg',
    galleryImages: [
      'images/skytower_gallery1.jpg',
      'images/skytower_gallery2.jpg',
      'images/skytower_gallery3.jpg',
    ],
  ),
];