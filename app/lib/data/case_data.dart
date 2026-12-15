import 'package:flutter/material.dart';

/// Tingkat kesulitan. Makin sulit: bukti awal makin sedikit dan makin banyak kode rahasia.
enum Difficulty {
  mudah('Mudah', 1),
  sedang('Sedang', 2),
  susah('Susah', 3);

  const Difficulty(this.label, this.dots);
  final String label;
  final int dots;
}

String caesar(String s, int shift) =>
    String.fromCharCodes(s.codeUnits.map((c) => 65 + (c - 65 + shift) % 26));

class Clue {
  const Clue(
    this.id,
    this.title,
    this.kind,
    this.detail, {
    this.cipher,
    this.hint,
    this.answer,
  });

  /// Bukti terkunci: pemain harus mendekode [cipher] (sandi geser) menjadi [answer].
  factory Clue.locked(
    String id,
    String title,
    String kind,
    String detail,
    String answer,
    int shift,
  ) => Clue(
    id,
    title,
    kind,
    detail,
    cipher: caesar(answer, shift),
    hint: 'Geser setiap huruf $shift langkah mundur dalam alfabet.',
    answer: answer,
  );

  final String id, title, kind, detail;
  final String? cipher, hint, answer;
}

class Witness {
  const Witness(this.name, this.statement, this.unlockClue);
  final String name, statement, unlockClue;
}

class CaseFile {
  const CaseFile({
    required this.id,
    required this.title,
    required this.place,
    required this.level,
    required this.icon,
    required this.minutes,
    required this.intro,
    required this.resolution,
    required this.suspects,
    required this.culprit,
    required this.motifs,
    required this.motif,
    required this.clues,
    required this.witnesses,
    required this.links,
    required this.keyEvidence,
    required this.initial,
  });

  final String id, title, place, intro, resolution, culprit, motif;
  final Difficulty level;
  final IconData icon;
  final int minutes;
  final Map<String, String> suspects, motifs, links;
  final List<Clue> clues;
  final List<Witness> witnesses;
  final List<String> keyEvidence, initial;

  Clue clue(String id) => clues.firstWhere((c) => c.id == id);
  String get culpritName => suspects[culprit]!;
}

const bots = [
  ['Nadia', 'Ada yang janggal dengan waktunya.'],
  ['Bayu', 'Cek siapa yang punya akses.'],
  ['Citra', 'Hubungkan dua bukti di papan, siapa tahu cocok.'],
];

/// Daftar kasus. Untuk menambah kasus, salin satu CaseFile dan ubah isinya.
final allCases = <CaseFile>[
  CaseFile(
    id: 'k01',
    title: 'Kalung Safir yang Hilang',
    place: 'Gedung pernikahan',
    level: Difficulty.mudah,
    icon: Icons.diamond_outlined,
    minutes: 6,
    intro: 'Kalung safir milik pengantin hilang dari kamar rias saat sesi foto pernikahan. Hanya tiga orang yang berada dekat kamar itu.',
    resolution: 'Ana meminjam kunci cadangan, mengambil kalung untuk menutup utang judi, lalu menyimpannya di tasnya.',
    suspects: {
      'ana': 'Ana, pengiring pengantin',
      'beni': 'Beni, fotografer',
      'citra': 'Citra, pelayan katering',
    },
    culprit: 'ana',
    motifs: {
      'm1': 'Menutup utang judi online',
      'm2': 'Ingin pamer perhiasan',
      'm3': 'Balas dendam pada pengantin',
    },
    motif: 'm1',
    clues: [
      Clue(
        'c1',
        'Jadwal acara',
        'Dokumen',
        'Kalung dilepas pukul 19.30 untuk sesi foto lalu dititipkan di kamar rias yang dikunci.',
      ),
      Clue(
        'c2',
        'Foto kamar rias',
        'Foto',
        'Tas Ana terlihat terbuka di meja rias pukul 19.40, padahal ia bilang sudah di aula.',
      ),
      Clue(
        'c3',
        'Rekaman Beni',
        'Rekaman',
        '“Saya di panggung memotret sampai pukul 20.00.”',
      ),
      Clue(
        'c4',
        'Daftar kunci',
        'Dokumen',
        'Kunci cadangan kamar rias dipinjam Ana pukul 19.35.',
      ),
      Clue(
        'c5',
        'Struk katering',
        'Dokumen',
        'Citra mengantar minuman ke kamar rias pukul 19.20, sebelum kalung dititipkan.',
      ),
      Clue(
        'c6',
        'Pesan di ponsel Ana',
        'Dokumen',
        'Pesan penagih utang: “Tenggat malam ini, jangan mangkir.”',
      ),
    ],
    witnesses: [
      Witness(
        'Citra, pelayan katering',
        '“Pak Dedi pengurus gedung bilang kunci cadangan kamar rias sempat dipinjam seseorang.”',
        'c4',
      ),
      Witness(
        'Beni, fotografer',
        '“Ana gelisah sekali malam itu, ponselnya terus dicek.”',
        'c6',
      ),
    ],
    links: {
      'c1-c4': 'Kalung dititipkan 19.30, kunci dipinjam 19.35: ada kesempatan tepat setelahnya.',
      'c2-c4': 'Tas Ana terbuka di kamar yang kuncinya ia pinjam.',
      'c4-c6': 'Kesempatan dan tekanan utang bertemu pada orang yang sama.',
      'c3-c5': 'Beni dan Citra punya alibi dan tidak memegang kunci.',
    },
    keyEvidence: ['c1', 'c2', 'c4', 'c6'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 'k02',
    title: 'Sabotase di Dapur Restoran',
    place: 'Restoran bintang empat',
    level: Difficulty.mudah,
    icon: Icons.restaurant,
    minutes: 6,
    intro: 'Menu tasting untuk kritikus kuliner rusak: garam di dapur ternyata diganti gula. Pelakunya ada di antara tiga orang yang punya akses.',
    resolution: 'Rudi menukar garam dengan gula supaya chef kepala dicopot dan ia naik jabatan.',
    suspects: {
      'rudi': 'Rudi, sous chef',
      'sinta': 'Sinta, kasir',
      'toni': 'Toni, pemasok sayur',
    },
    culprit: 'rudi',
    motifs: {
      'm1': 'Merebut jabatan kepala koki',
      'm2': 'Menutup utang pada pemasok',
      'm3': 'Membuka restoran saingan',
    },
    motif: 'm1',
    clues: [
      Clue(
        'c1',
        'CCTV dapur',
        'Dokumen',
        'Pukul 16.10 sosok berjaket putih membuka toples garam. Wajahnya tak jelas, tetapi lengan kirinya berplester.',
      ),
      Clue(
        'c2',
        'Catatan P3K',
        'Dokumen',
        'Rudi memakai plester di lengan kiri sejak pagi karena terkena minyak panas.',
      ),
      Clue(
        'c3',
        'Rekaman Sinta',
        'Rekaman',
        '“Saya di kasir sepanjang sore, tidak pernah masuk dapur.”',
      ),
      Clue(
        'c4',
        'Toples garam',
        'Foto',
        'Garam asli ditemukan di tempat sampah dekat stasiun kerja Rudi.',
      ),
      Clue(
        'c5',
        'Daftar kunci rak bumbu',
        'Dokumen',
        'Hanya koki berjaket putih yang memegang kunci rak bumbu. Kasir dan pemasok tidak.',
      ),
      Clue(
        'c6',
        'Pesan Rudi',
        'Dokumen',
        'Rudi menulis ke temannya: “Kalau menu gagal, chef dicopot, aku yang naik.”',
      ),
    ],
    witnesses: [
      Witness(
        'Sinta, kasir',
        '“Saat membuang sampah, saya lihat toples garam asli teronggok dekat stasiun Rudi.”',
        'c4',
      ),
      Witness(
        'Toni, pemasok',
        '“Rudi pernah bilang ia pantas jadi kepala koki menggantikan chef.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Lengan berplester di CCTV cocok dengan Rudi.',
      'c1-c5': 'Jaket putih dan akses rak bumbu hanya dimiliki koki dapur.',
      'c4-c6': 'Garam yang dibuang dan pesan ambisinya saling menguatkan.',
      'c3-c5': 'Sinta tidak punya kunci rak bumbu dan tidak masuk dapur.',
    },
    keyEvidence: ['c1', 'c2', 'c4', 'c6'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 'k03',
    title: 'Laptop Hilang di Kampus',
    place: 'Kampus teknik',
    level: Difficulty.mudah,
    icon: Icons.laptop,
    minutes: 6,
    intro: 'Laptop berisi draf skripsi Dian hilang dari lab komputer saat jam istirahat. Tiga orang berada di gedung itu.',
    resolution: 'Gilang masuk lab dengan kartunya dan menghapus draf Dian karena skripsinya sendiri mirip, lalu menyembunyikan laptop di lokernya.',
    suspects: {
      'gilang': 'Gilang, teman sekelas',
      'hana': 'Hana, asisten lab',
      'ivan': 'Ivan, petugas kebersihan',
    },
    culprit: 'gilang',
    motifs: {
      'm1': 'Menyingkirkan bukti skripsi yang mirip',
      'm2': 'Menjual laptop',
      'm3': 'Iseng semata',
    },
    motif: 'm1',
    clues: [
      Clue(
        'c1',
        'Log pintu lab',
        'Dokumen',
        'Pintu lab dibuka dengan kartu mahasiswa pukul 12.05, tepat saat jam istirahat.',
      ),
      Clue(
        'c2',
        'Daftar kartu',
        'Dokumen',
        'Kartu yang membuka pintu pukul 12.05 milik Gilang.',
      ),
      Clue(
        'c3',
        'Rekaman Hana',
        'Rekaman',
        '“Saya makan siang di kantin pukul 12.00 sampai 12.30.”',
      ),
      Clue(
        'c4',
        'Chat grup kelas',
        'Dokumen',
        'Gilang menulis: “Skripsiku mirip punya Dian. Bahaya kalau dibandingkan.”',
      ),
      Clue(
        'c5',
        'Jadwal kebersihan',
        'Dokumen',
        'Ivan membersihkan lantai 2 pukul 11.30 sampai 12.30, jauh dari lab di lantai 3.',
      ),
      Clue(
        'c6',
        'Laptop ditemukan',
        'Foto',
        'Laptop Dian ditemukan di loker Gilang. Hanya folder skripsinya yang terhapus.',
      ),
    ],
    witnesses: [
      Witness(
        'Hana, asisten lab',
        '“Gilang pernah panik waktu dosen bilang akan membandingkan skripsi.”',
        'c4',
      ),
      Witness(
        'Ivan, petugas kebersihan',
        '“Loker nomor 14 baunya aneh dan tidak terkunci rapat. Itu milik Gilang.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Kartu yang membuka lab pukul 12.05 adalah milik Gilang.',
      'c4-c6': 'Chat panik dan laptop di lokernya menunjuk motif yang sama.',
      'c2-c6': 'Kartu dan loker, keduanya milik Gilang.',
      'c3-c5': 'Hana dan Ivan sama-sama punya alibi lokasi.',
    },
    keyEvidence: ['c1', 'c2', 'c4', 'c6'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 'k04',
    title: 'Pencurian di Toko Jam Antik',
    place: 'Toko jam antik',
    level: Difficulty.mudah,
    icon: Icons.watch,
    minutes: 6,
    intro: 'Jam saku antik seharga Rp40 juta lenyap dari etalase pada sore hari. Tiga orang keluar masuk toko saat itu.',
    resolution: 'Rafi masuk lewat pintu belakang membawa tas perkakas, mengambil jam, dan memakainya untuk menutup tagihan bengkel.',
    suspects: {
      'oscar': 'Oscar, penjaga toko',
      'pia': 'Pia, pelanggan tetap',
      'rafi': 'Rafi, tukang servis jam',
    },
    culprit: 'rafi',
    motifs: {
      'm1': 'Ingin koleksi pribadi',
      'm2': 'Menutup utang bengkel',
      'm3': 'Dendam pada pemilik',
    },
    motif: 'm2',
    clues: [
      Clue(
        'c1',
        'Catatan penjualan',
        'Dokumen',
        'Jam saku 1890 masih tercatat pukul 10.00. Pukul 15.00 etalasenya kosong.',
      ),
      Clue(
        'c2',
        'CCTV pintu belakang',
        'Dokumen',
        'Rafi masuk lewat pintu belakang pukul 14.30 membawa tas perkakas besar.',
      ),
      Clue(
        'c3',
        'Rekaman Oscar',
        'Rekaman',
        '“Saya di depan melayani pembeli, tidak melihat siapa pun ke etalase.”',
      ),
      Clue(
        'c4',
        'Catatan parkir',
        'Dokumen',
        'Penjaga parkir mencatat Rafi keluar pukul 14.50 dengan tas yang tampak lebih berat.',
      ),
      Clue(
        'c5',
        'Jejak Pia',
        'Dokumen',
        'Pia hanya di toko pukul 13.00 sampai 13.20, lalu pergi ke bank.',
      ),
      Clue(
        'c6',
        'Surat tagihan',
        'Dokumen',
        'Rafi menunggak cicilan bengkel dan ditagih akhir bulan.',
      ),
    ],
    witnesses: [
      Witness(
        'Pak Joko, penjaga parkir',
        '“Pak Rafi keluar buru-buru, tasnya kelihatan berat sekali.”',
        'c4',
      ),
      Witness(
        'Pia, pelanggan tetap',
        '“Rafi pernah curhat soal tagihan bengkelnya yang menumpuk.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Jam hilang pukul 15.00, setelah Rafi masuk pukul 14.30.',
      'c2-c4':
          'Rafi masuk lewat belakang dan keluar membawa tas yang lebih berat.',
      'c4-c6': 'Tas berat dan tagihan menunggak menunjuk orang yang sama.',
      'c3-c5': 'Oscar dan Pia tidak berada di dekat etalase saat jam hilang.',
    },
    keyEvidence: ['c1', 'c2', 'c4', 'c6'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 's01',
    title: 'Kematian di Galeri Senja',
    place: 'Galeri seni',
    level: Difficulty.sedang,
    icon: Icons.palette_outlined,
    minutes: 10,
    intro: 'Pukul 21.25, kolektor seni Hartono Wijaya ditemukan tewas di ruang pamer lantai 2 Galeri Senja. Pintu dikunci dari dalam. Tiga orang berada di gedung malam itu.',
    resolution: 'Rina memalsukan lukisan Senja Merah dan membunuh Hartono sebelum audit membongkarnya. Ia mematikan kamera dengan kartu KRT-01.',
    suspects: {
      'rina': 'Rina Maheswari, kurator',
      'dimas': 'Dimas Pratama, satpam',
      'laras': 'Laras Wijaya, istri korban',
    },
    culprit: 'rina',
    motifs: {
      'm1': 'Rebutan warisan koleksi',
      'm2': 'Menutupi pemalsuan lukisan',
      'm3': 'Dendam karena dipecat',
    },
    motif: 'm2',
    clues: [
      Clue(
        'c1',
        'Log CCTV',
        'Dokumen',
        'Kamera lantai 2 mati pukul 21.10 sampai 21.40. Kartu KRT-01 dipakai pukul 21.09.',
      ),
      Clue(
        'c2',
        'Daftar kartu akses',
        'Dokumen',
        'KRT-01 milik Rina. SEC-02 milik Dimas. Laras tidak memegang kartu.',
      ),
      Clue(
        'c3',
        'Rekaman Rina',
        'Rekaman',
        '“Saya pulang pukul 20.30. Setelah itu saya tidak kembali ke galeri.”',
      ),
      Clue(
        'c4',
        'Log gerbang parkir',
        'Dokumen',
        'Mobil Rina keluar dari parkir pukul 21.55, bukan 20.30.',
      ),
      Clue(
        'c5',
        'Rekaman Dimas',
        'Rekaman',
        '“Saya patroli di sisi belakang. Pukul 21.25 saya dengar teriakan, lalu lari ke atas.”',
      ),
      Clue(
        'c6',
        'Sarung tangan bernoda biru',
        'Foto',
        'Ditemukan di tempat sampah ruang kurator. Noda cat ultramarine untuk restorasi.',
      ),
      Clue.locked(
        'c7',
        'Catatan berkode',
        'Kode',
        'Buku inventaris: lukisan Senja Merah (Rp2 miliar) sudah diganti replika. Hartono menjadwalkan audit besok pagi.',
        'INVENTARIS',
        3,
      ),
    ],
    witnesses: [
      Witness(
        'Laras Wijaya, istri korban',
        '“Suami saya menelepon pukul 20.50. Katanya ada yang ingin ia tanyakan pada kurator sebelum audit.”',
        'c4',
      ),
      Witness(
        'Dimas Pratama, satpam',
        '“Bu Rina sering menyimpan cat di ruang kerjanya. Malam itu lampunya menyala sampai larut.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Kartu KRT-01 menghidupkan panel yang mematikan kamera. Pemiliknya Rina.',
      'c3-c4':
          'Rina berbohong soal jam pulang. Ia masih di gedung saat kejadian.',
      'c6-c7': 'Cat restorasi dan pemalsuan lukisan menunjuk ke orang yang menangani koleksi.',
      'c2-c7':
          'Hanya kurator yang punya akses inventaris dan penggantian lukisan.',
      'c1-c5': 'Teriakan 21.25 jatuh di tengah kamera mati. Tidak ada rekaman pelaku.',
    },
    keyEvidence: ['c1', 'c2', 'c4', 'c7'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 's02',
    title: 'Kebakaran di Gudang Arsip',
    place: 'Kantor cabang',
    level: Difficulty.sedang,
    icon: Icons.local_fire_department,
    minutes: 10,
    intro: 'Gudang arsip kantor cabang terbakar pada malam hari. Api melahap rak audit, dan tiga orang punya alasan berada di sana.',
    resolution: 'Yanti membakar rak audit dengan cairan yang ia beli sendiri untuk menghancurkan tanda tangan palsunya sebelum audit hari Selasa.',
    suspects: {
      'yanti': 'Yanti, kepala arsip',
      'zaki': 'Zaki, teknisi listrik',
      'wawan': 'Wawan, satpam malam',
    },
    culprit: 'yanti',
    motifs: {
      'm1': 'Klaim asuransi gudang',
      'm2': 'Menghancurkan arsip sebelum audit',
      'm3': 'Dendam pada atasan',
    },
    motif: 'm2',
    clues: [
      Clue(
        'c1',
        'Laporan pemadam',
        'Dokumen',
        'Api berawal di rak audit, bukan di panel listrik, dan memakai cairan mudah terbakar.',
      ),
      Clue(
        'c2',
        'Cek panel listrik',
        'Dokumen',
        'Panel Zaki bersih. Breaker aktif dan tidak ada tanda korsleting.',
      ),
      Clue(
        'c3',
        'Rekaman Wawan',
        'Rekaman',
        '“Saya patroli pukul 22.00 dan semuanya aman.”',
      ),
      Clue(
        'c4',
        'Log kunci ruang audit',
        'Dokumen',
        'Ruang audit dibuka pukul 21.40 dengan kunci KA-1 milik Yanti.',
      ),
      Clue(
        'c5',
        'CCTV lorong',
        'Dokumen',
        'Seseorang membawa kaleng kecil memasuki gudang pukul 21.35.',
      ),
      Clue(
        'c6',
        'Struk pembelian',
        'Dokumen',
        'Pembelian cairan pembersih mudah terbakar atas nama Yanti pukul 20.50.',
      ),
      Clue.locked(
        'c7',
        'Jadwal audit',
        'Kode',
        'Audit kantor pusat hari Selasa akan mencocokkan arsip dengan buku besar yang memuat tanda tangan palsu Yanti.',
        'SELASA',
        4,
      ),
    ],
    witnesses: [
      Witness(
        'Wawan, satpam malam',
        '“Ruang audit biasanya terkunci. Malam itu saya lihat kuncinya dipakai Bu Yanti.”',
        'c4',
      ),
      Witness(
        'Zaki, teknisi listrik',
        '“Saya lihat Bu Yanti membawa kantong dari toko kimia sore itu.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Api dari rak, bukan listrik: pembakaran disengaja.',
      'c4-c5':
          'Kaleng dibawa masuk lalu ruang audit dibuka dengan kunci Yanti.',
      'c6-c7':
          'Pembelian cairan dan audit yang mendekat membentuk motif mendesak.',
      'c2-c3': 'Zaki dan Wawan tidak terkait dengan penyulut api.',
    },
    keyEvidence: ['c1', 'c4', 'c6', 'c7'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 's03',
    title: 'Skandal Lomba Memasak',
    place: 'Lomba memasak nasional',
    level: Difficulty.sedang,
    icon: Icons.ramen_dining,
    minutes: 10,
    intro: 'Peserta Eko menang lomba dengan tema rahasia yang seharusnya tidak ada yang tahu. Panitia curiga ada kebocoran.',
    resolution: 'Fani membocorkan tema ke Eko karena dibayar sponsor yang menitipkan namanya untuk lolos final.',
    suspects: {
      'dewi': 'Dewi, juri',
      'eko': 'Eko, peserta juara',
      'fani': 'Fani, panitia',
    },
    culprit: 'fani',
    motifs: {
      'm1': 'Dendam pada juri',
      'm2': 'Ingin menang sendiri',
      'm3': 'Menolong peserta titipan sponsor',
    },
    motif: 'm3',
    clues: [
      Clue(
        'c1',
        'Daftar tema rahasia',
        'Dokumen',
        'Tema “Rendang Modern” hanya diketahui juri dan panitia sebelum acara.',
      ),
      Clue(
        'c2',
        'Menu latihan Eko',
        'Dokumen',
        'Eko sudah berlatih rendang modern tiga hari sebelum lomba.',
      ),
      Clue(
        'c3',
        'Rekaman Dewi',
        'Rekaman',
        '“Tema saya simpan di brankas juri sampai pagi hari lomba.”',
      ),
      Clue(
        'c4',
        'Log email',
        'Dokumen',
        'Email berisi tema terkirim dari akun panitia ke Eko pukul 22.10, dua hari sebelumnya.',
      ),
      Clue(
        'c5',
        'Rekaman Eko',
        'Rekaman',
        '“Saya cuma menebak dari tren kuliner.”',
      ),
      Clue(
        'c6',
        'Mutasi sponsor',
        'Dokumen',
        'Fani menerima transfer dari sponsor bumbu pemasok Eko.',
      ),
      Clue.locked(
        'c7',
        'Daftar berkode',
        'Kode',
        'Daftar peserta titipan sponsor yang harus lolos final. Nama Eko urutan pertama.',
        'TITIPAN',
        2,
      ),
    ],
    witnesses: [
      Witness(
        'Dewi, juri',
        '“Brankas juri tidak pernah dibuka. Tapi panitia memegang salinan tema.”',
        'c4',
      ),
      Witness(
        'Gita, peserta lain',
        '“Fani pernah makan malam bersama orang sponsor bumbu itu.”',
        'c6',
      ),
    ],
    links: {
      'c1-c4': 'Tema hanya diketahui juri dan panitia, dan email berasal dari akun panitia.',
      'c4-c6': 'Email bocoran dan transfer sponsor mengarah ke Fani.',
      'c6-c7': 'Transfer sponsor cocok dengan daftar peserta titipan.',
      'c2-c5': 'Latihan Eko hanya membuktikan ia tahu tema, bukan dari mana.',
    },
    keyEvidence: ['c1', 'c4', 'c6', 'c7'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 's04',
    title: 'Naskah Novel yang Raib',
    place: 'Penerbit buku',
    level: Difficulty.sedang,
    icon: Icons.menu_book,
    minutes: 10,
    intro: 'Naskah novel terbaru Rizal muncul di tangan orang lain sebelum terbit. Tiga orang tahu di mana naskah itu disimpan.',
    resolution: 'Mira mengunduh naskah dengan sandi yang bocor lewat Nana, lalu menerbitkannya lebih dulu atas namanya.',
    suspects: {
      'galih': 'Galih, editor',
      'mira': 'Mira, penulis pesaing',
      'nana': 'Nana, asisten penulis',
    },
    culprit: 'mira',
    motifs: {
      'm1': 'Menerbitkan lebih dulu atas namanya',
      'm2': 'Balas dendam pada editor',
      'm3': 'Menjual naskah ke penerbit lain',
    },
    motif: 'm1',
    clues: [
      Clue(
        'c1',
        'Log cloud',
        'Dokumen',
        'Naskah diunduh pukul 02.14 dari alamat IP kafe Kopi Langit.',
      ),
      Clue(
        'c2',
        'Struk kafe',
        'Dokumen',
        'Mira membeli kopi di Kopi Langit pukul 02.05.',
      ),
      Clue(
        'c3',
        'Rekaman Galih',
        'Rekaman',
        '“Saya tidur. Ponsel saya mati sejak pukul 23.00.”',
      ),
      Clue(
        'c4',
        'Draf Mira',
        'Dokumen',
        'Draf novel Mira memuat bab yang identik dengan naskah Rizal.',
      ),
      Clue(
        'c5',
        'Daftar kata sandi',
        'Dokumen',
        'Sandi cloud hanya diketahui Rizal, Galih, dan Nana.',
      ),
      Clue(
        'c6',
        'Pesan Nana',
        'Dokumen',
        'Nana bercerita pernah menyebut sandi itu pada Mira saat makan malam.',
      ),
      Clue.locked(
        'c7',
        'Catatan penerbit',
        'Kode',
        'Dua novel dijadwalkan terbit bersamaan dan akan dibandingkan oleh penerbit.',
        'PLAGIAT',
        3,
      ),
    ],
    witnesses: [
      Witness(
        'Galih, editor',
        '“Draf terbaru Mira anehnya mirip gaya Rizal, bab tiga hampir sama.”',
        'c4',
      ),
      Witness(
        'Nana, asisten penulis',
        '“Saya keceplosan soal sandi waktu ngobrol dengan Mira.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Unduhan 02.14 dari kafe tempat Mira membeli kopi pukul 02.05.',
      'c1-c4': 'Bab identik muncul setelah naskah diunduh.',
      'c5-c6': 'Sandi bocor lewat Nana kepada Mira.',
      'c3-c5': 'Galih tahu sandi, tetapi ponselnya mati sepanjang malam.',
    },
    keyEvidence: ['c1', 'c2', 'c4', 'c6'],
    initial: ['c1', 'c2', 'c3', 'c5'],
  ),
  CaseFile(
    id: 'h01',
    title: 'Kematian di Kapal Pesiar',
    place: 'Kapal pesiar',
    level: Difficulty.susah,
    icon: Icons.directions_boat,
    minutes: 15,
    intro: 'Tuan Hadi, pewaris yang sedang berlayar, ditemukan wafat di kabin 12 pukul 23.00. Mula-mula dikira serangan jantung, lalu muncul kejanggalan.',
    resolution: 'Dr. Elisa memberi penenang berlebih setelah Hadi membatalkan donasi untuk kliniknya yang hampir bangkrut.',
    suspects: {
      'kapten': 'Kapten Bram, nakhoda',
      'elisa': 'Dr. Elisa, dokter kapal',
      'nico': 'Nico, kepala dek',
    },
    culprit: 'elisa',
    motifs: {
      'm1': 'Mewarisi kapal',
      'm2': 'Menyelamatkan klinik dari kebangkrutan',
      'm3': 'Menutupi malpraktik lama',
    },
    motif: 'm2',
    clues: [
      Clue(
        'c1',
        'Catatan medis',
        'Dokumen',
        'Hadi menolak obat jantung baru yang diresepkan Dr. Elisa dua hari sebelumnya.',
      ),
      Clue(
        'c2',
        'Log kabin',
        'Dokumen',
        'Kunci master membuka kabin 12 pukul 22.40. Pemakainya tidak tercatat.',
      ),
      Clue(
        'c3',
        'Rekaman Kapten',
        'Rekaman',
        '“Saya di anjungan sepanjang malam. Tiga perwira melihat saya.”',
      ),
      Clue(
        'c4',
        'Daftar kunci master',
        'Dokumen',
        'Hanya kapten, dokter, dan kepala dek yang memegang kunci master.',
      ),
      Clue(
        'c5',
        'Inventaris apotek',
        'Dokumen',
        'Stok penenang berkurang tiga ampul sore itu, ditandatangani Dr. Elisa.',
      ),
      Clue(
        'c6',
        'Wasiat baru',
        'Dokumen',
        'Dr. Elisa tercantum sebagai penerima donasi klinik Rp5 miliar.',
      ),
      Clue.locked(
        'c7',
        'Radiogram',
        'Kode',
        'Hadi meminta pengacaranya membatalkan donasi klinik. Pesan tiba satu jam sebelum ia wafat.',
        'WASIAT',
        5,
      ),
      Clue.locked(
        'c8',
        'Buku harian dokter',
        'Kode',
        'Catatan Dr. Elisa: klinik bangkrut tanpa donasi Hadi, dan ia gelisah karena pembatalan.',
        'KLINIK',
        7,
      ),
    ],
    witnesses: [
      Witness(
        'Nico, kepala dek',
        '“Kunci master saya titipkan di ruang kontrol pukul 21.00. Hanya dokter yang minta.”',
        'c4',
      ),
      Witness(
        'Lina, perawat kapal',
        '“Dokter mengambil ampul penenang sore itu, tidak biasanya.”',
        'c5',
      ),
      Witness(
        'Anton, pengacara Hadi',
        '“Wasiat baru memberi donasi besar pada klinik Dr. Elisa.”',
        'c6',
      ),
    ],
    links: {
      'c1-c5': 'Hadi menolak obat, sementara dokter justru mengambil penenang.',
      'c2-c4': 'Kunci master hanya dipegang tiga orang. Pemakai pukul 22.40 salah satunya.',
      'c6-c7': 'Wasiat baru dan pembatalan donasi menjadikan Dr. Elisa pihak yang paling dirugikan.',
      'c7-c8':
          'Radiogram dan catatan dokter sama-sama soal klinik: motif keuangan.',
      'c3-c2': 'Kapten di anjungan, tak mungkin membuka kabin 12.',
    },
    keyEvidence: ['c1', 'c4', 'c5', 'c6', 'c7'],
    initial: ['c1', 'c2', 'c3'],
  ),
  CaseFile(
    id: 'h02',
    title: 'Brankas Bank Kota Tua',
    place: 'Bank bersejarah',
    level: Difficulty.susah,
    icon: Icons.account_balance,
    minutes: 15,
    intro: 'Brankas Bank Kota Tua dikosongkan dini hari tanpa alarm berbunyi. Pelaku jelas paham cara kerja sistemnya.',
    resolution: 'Panji mematikan alarm lewat konsol servis, mengambil uang dengan bot oranye khasnya, dan menutup utang sang adik dari sindikat.',
    suspects: {
      'arman': 'Arman, manajer',
      'lisa': 'Lisa, teller senior',
      'panji': 'Panji, teknisi alarm',
    },
    culprit: 'panji',
    motifs: {
      'm1': 'Dendam pada manajer',
      'm2': 'Menjual kode brankas ke saingan',
      'm3': 'Menutup utang adik pada sindikat',
    },
    motif: 'm3',
    clues: [
      Clue(
        'c1',
        'Log alarm',
        'Dokumen',
        'Alarm brankas nonaktif pukul 01.10 sampai 01.50 lewat konsol servis.',
      ),
      Clue(
        'c2',
        'Akses konsol',
        'Dokumen',
        'Konsol servis hanya bisa dibuka dengan token teknisi.',
      ),
      Clue(
        'c3',
        'Rekaman Arman',
        'Rekaman',
        '“Saya tidur sejak pukul 22.00. Istri saya bisa membuktikannya.”',
      ),
      Clue(
        'c4',
        'CCTV pintu belakang',
        'Dokumen',
        'Pria bertopi menurunkan koper pukul 01.20. Sepatu botnya oranye.',
      ),
      Clue(
        'c5',
        'Seragam kerja',
        'Dokumen',
        'Hanya satu karyawan yang memakai bot oranye: Panji.',
      ),
      Clue(
        'c6',
        'Mutasi rekening',
        'Dokumen',
        'Panji menerima Rp300 juta tunai dua hari setelah kejadian dari perusahaan cangkang.',
      ),
      Clue.locked(
        'c7',
        'Pesan terenkripsi',
        'Kode',
        'Pesan dari nomor asing ke Panji: “Koper di pintu belakang, jam satu lewat.”',
        'KOPER',
        4,
      ),
      Clue.locked(
        'c8',
        'Surat tagihan',
        'Kode',
        'Surat penagih utang atas nama adik Panji, Rp300 juta, jatuh tempo sebelum kejadian.',
        'UTANG',
        3,
      ),
    ],
    witnesses: [
      Witness(
        'Lisa, teller senior',
        '“Saya lihat rekaman pagi itu. Orang di pintu belakang bersepatu bot oranye.”',
        'c4',
      ),
      Witness(
        'Doni, satpam',
        '“Bot oranye itu hanya dipakai teknisi alarm.”',
        'c5',
      ),
      Witness(
        'Reni, auditor',
        '“Ada transfer tunai besar ke seorang teknisi, dari perusahaan yang baru berdiri.”',
        'c6',
      ),
    ],
    links: {
      'c1-c2': 'Alarm dimatikan lewat konsol yang hanya dibuka dengan token teknisi.',
      'c4-c5': 'Bot oranye di CCTV hanya dimiliki Panji.',
      'c6-c8': 'Transfer Rp300 juta menutup utang adik Panji.',
      'c7-c4': 'Pesan tentang koper pintu belakang cocok dengan rekaman CCTV.',
      'c3-c1': 'Arman punya alibi dan tidak memegang token teknisi.',
    },
    keyEvidence: ['c2', 'c4', 'c5', 'c6', 'c8'],
    initial: ['c1', 'c2', 'c3'],
  ),
  CaseFile(
    id: 'h03',
    title: 'Hotel Kabut: Kamar 404',
    place: 'Hotel tua di pegunungan',
    level: Difficulty.susah,
    icon: Icons.hotel,
    minutes: 15,
    intro: 'Pengacara Lukas ditemukan pingsan di tangga darurat Hotel Kabut dan dokumen kasusnya hilang. Banyak orang keluar masuk lantai empat.',
    resolution: 'Marlon memakai kunci cadangan atas nama tamu 407 untuk mengambil dokumen yang menyebut dirinya, lalu bersiap kabur.',
    suspects: {
      'vera': 'Vera, resepsionis',
      'marlon': 'Marlon, tamu tetap',
      'sari': 'Sari, petugas kebersihan',
    },
    culprit: 'marlon',
    motifs: {
      'm1': 'Menyembunyikan identitas buronan',
      'm2': 'Menghapus dokumen yang menyebut namanya',
      'm3': 'Merebut kamar tamu',
    },
    motif: 'm2',
    clues: [
      Clue(
        'c1',
        'Buku tamu',
        'Dokumen',
        'Lukas check-in kamar 404 pukul 18.00 dengan catatan “menunggu seseorang”.',
      ),
      Clue(
        'c2',
        'Kunci cadangan',
        'Dokumen',
        'Kunci cadangan 404 dipinjam pukul 20.15 atas nama “tamu 407”.',
      ),
      Clue(
        'c3',
        'Rekaman Vera',
        'Rekaman',
        '“Saya di meja resepsionis sampai pukul 23.00.”',
      ),
      Clue(
        'c4',
        'Logbook kebersihan',
        'Dokumen',
        'Sari membersihkan lantai 4 pukul 19.30 sampai 20.00. Kamar 407 kosong dan tak terkunci.',
      ),
      Clue(
        'c5',
        'Catatan kamar 407',
        'Dokumen',
        'Kamar 407 disewa Marlon untuk dua malam.',
      ),
      Clue(
        'c6',
        'Dokumen tertinggal',
        'Foto',
        'Fotokopi dokumen yang hilang ditemukan di laci kamar 407 dengan paraf Lukas.',
      ),
      Clue.locked(
        'c7',
        'Catatan kasus',
        'Kode',
        'Dokumen Lukas menyebut Marlon sebagai penerima dana pencucian uang.',
        'HALIMUN',
        4,
      ),
      Clue.locked(
        'c8',
        'Tiket pesawat',
        'Kode',
        'Tiket Marlon ke luar negeri pukul 06.00 esok hari, dibeli sore tadi.',
        'BERANGKAT',
        2,
      ),
    ],
    witnesses: [
      Witness(
        'Sari, petugas kebersihan',
        '“Kamar 407 tidak dikunci waktu saya bersihkan, saya heran.”',
        'c4',
      ),
      Witness(
        'Vera, resepsionis',
        '“Kamar 407 itu disewa Pak Marlon, langganan kami.”',
        'c5',
      ),
      Witness(
        'Pak Imam, penjaga tangga',
        '“Sebelum Pak Lukas jatuh, saya lihat orang keluar dari kamar 407 membawa map.”',
        'c6',
      ),
    ],
    links: {
      'c2-c5': '“Tamu 407” adalah Marlon, penyewa kamar 407.',
      'c5-c6': 'Dokumen yang hilang ditemukan di kamar Marlon.',
      'c6-c7':
          'Dokumen itu menyebut Marlon, jadi ia punya alasan menghilangkannya.',
      'c7-c8': 'Setelah dokumen hilang, Marlon bersiap kabur.',
      'c4-c3': 'Sari dan Vera punya jadwal jelas dan tidak terkait kamar 407.',
    },
    keyEvidence: ['c2', 'c5', 'c6', 'c7', 'c8'],
    initial: ['c1', 'c2', 'c3'],
  ),
  CaseFile(
    id: 'h04',
    title: 'Penyusup di Laboratorium',
    place: 'Laboratorium bioteknologi',
    level: Difficulty.susah,
    icon: Icons.science,
    minutes: 15,
    intro: 'Sampel bernilai paten hilang dari pendingin Laboratorium Bioteknologi pukul 03.00. Sistem keamanan mencatat semuanya, tetapi tidak ada yang cocok.',
    resolution: 'Kevin memperpanjang akses malam dengan alasan revisi data, mencuri sampel, dan menjualnya ke PT Genovia.',
    suspects: {
      'ratna': 'Dr. Ratna, peneliti utama',
      'kevin': 'Kevin, mahasiswa magang',
      'ujang': 'Ujang, teknisi gedung',
    },
    culprit: 'kevin',
    motifs: {
      'm1': 'Dendam pada pembimbing',
      'm2': 'Menyelamatkan sampel yang rusak',
      'm3': 'Menjual data ke perusahaan pesaing',
    },
    motif: 'm3',
    clues: [
      Clue(
        'c1',
        'Log pintu lab',
        'Dokumen',
        'Pintu pendingin dibuka pukul 03.12 dengan kartu magang.',
      ),
      Clue(
        'c2',
        'CCTV koridor',
        'Dokumen',
        'Sosok membawa tas pendingin kecil keluar pukul 03.20.',
      ),
      Clue(
        'c3',
        'Rekaman Dr. Ratna',
        'Rekaman',
        '“Saya di Jakarta untuk konferensi. Tiket dan foto panggung ada.”',
      ),
      Clue(
        'c4',
        'Kartu magang A-17',
        'Dokumen',
        'Kartu A-17 milik Kevin. Kartu magang biasanya mati di luar jam kerja.',
      ),
      Clue(
        'c5',
        'Permohonan akses',
        'Dokumen',
        'Perpanjangan akses malam diajukan Kevin dengan alasan “revisi data”.',
      ),
      Clue(
        'c6',
        'Email Kevin',
        'Dokumen',
        'Kevin menghubungi PT Genovia, pesaing, menawarkan “sampel generasi dua”.',
      ),
      Clue.locked(
        'c7',
        'Surat penawaran',
        'Kode',
        'Penawaran sampel ke PT Genovia seharga Rp800 juta, ditandatangani Kevin.',
        'SAMPEL',
        3,
      ),
      Clue.locked(
        'c8',
        'Catatan Ujang',
        'Kode',
        'Ujang tercatat cuti malam itu dan tidak masuk gedung.',
        'BOLOS',
        2,
      ),
    ],
    witnesses: [
      Witness(
        'Ujang, teknisi gedung',
        '“Kartu magang A-17 tiba-tiba aktif malam itu, aneh sekali.”',
        'c4',
      ),
      Witness(
        'Pak Hendra, pembimbing',
        '“Kevin minta akses malam dengan alasan revisi data, padahal belum ada revisi.”',
        'c5',
      ),
      Witness(
        'Salsa, rekan magang',
        '“Kevin pernah pamer tawaran dari perusahaan pesaing.”',
        'c6',
      ),
    ],
    links: {
      'c1-c4': 'Kartu A-17 milik Kevin yang membuka pintu pendingin.',
      'c4-c5':
          'Kartu aktif malam hari karena perpanjangan yang ia ajukan sendiri.',
      'c2-c6':
          'Tas pendingin keluar bersamaan dengan penawaran sampel ke Genovia.',
      'c6-c7':
          'Email dan surat penawaran menunjukkan transaksi dengan pesaing.',
      'c3-c8': 'Dr. Ratna di Jakarta dan Ujang cuti: keduanya tidak di lokasi.',
    },
    keyEvidence: ['c1', 'c4', 'c5', 'c6', 'c7'],
    initial: ['c1', 'c2', 'c3'],
  ),
];
