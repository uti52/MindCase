/// Data kasus. Tambah kasus baru dengan membuat daftar serupa.
class Clue {
  const Clue(this.id, this.title, this.kind, this.icon, this.detail,
      {this.cipher, this.hint, this.answer});
  final String id, title, kind, icon, detail;
  final String? cipher, hint, answer; // diisi untuk petunjuk berkode
}

class Witness {
  const Witness(this.name, this.statement, this.unlockClue);
  final String name, statement, unlockClue;
}

const caseTitle = 'Kematian di Galeri Senja';
const caseIntro =
    'Pukul 21.25, kolektor seni Hartono Wijaya ditemukan tewas di ruang pamer '
    'lantai 2 Galeri Senja. Pintu dikunci dari dalam. Tiga orang berada di gedung malam itu.';

const suspects = {
  'rina': 'Rina Maheswari, kurator',
  'dimas': 'Dimas Pratama, satpam',
  'laras': 'Laras Wijaya, istri korban',
};
const motifs = {
  'm1': 'Rebutan warisan koleksi',
  'm2': 'Menutupi pemalsuan lukisan',
  'm3': 'Dendam karena dipecat',
};

const correctSuspect = 'rina';
const correctMotif = 'm2';
const keyEvidence = ['c1', 'c2', 'c4', 'c7'];
const initialClues = ['c1', 'c2', 'c3', 'c5'];

const clues = <Clue>[
  Clue('c1', 'Log CCTV', 'Dokumen', '📄',
      'Kamera lantai 2 mati pukul 21.10–21.40. Log panel akses mencatat kartu KRT-01 dipakai pukul 21.09.'),
  Clue('c2', 'Daftar kartu akses', 'Dokumen', '🪪',
      'KRT-01 milik Rina. SEC-02 milik Dimas. Laras tidak memegang kartu.'),
  Clue('c3', 'Rekaman Rina', 'Rekaman', '🎙️',
      '“Saya pulang pukul 20.30. Setelah itu saya tidak kembali ke galeri.”'),
  Clue('c4', 'Log gerbang parkir', 'Dokumen', '🚗',
      'Mobil Rina keluar dari parkir pukul 21.55, bukan 20.30.'),
  Clue('c5', 'Rekaman Dimas', 'Rekaman', '🎙️',
      '“Saya patroli di sisi belakang. Pukul 21.25 saya dengar teriakan, lalu lari ke atas.”'),
  Clue('c6', 'Sarung tangan bernoda biru', 'Foto', '🧤',
      'Ditemukan di tempat sampah ruang kurator. Noda cat ultramarine, jenis yang dipakai untuk restorasi.'),
  Clue('c7', 'Catatan berkode', 'Kode', '🔐',
      'Buku inventaris: lukisan “Senja Merah” (bernilai Rp2 miliar) sudah diganti replika. Hartono menjadwalkan audit besok pagi.',
      cipher: 'LQYHQWDULV',
      hint: 'Geser setiap huruf 3 langkah mundur dalam alfabet.',
      answer: 'INVENTARIS'),
];

const witnesses = <Witness>[
  Witness('Laras Wijaya',
      '“Suami saya menelepon pukul 20.50. Katanya ada yang ingin ia tanyakan pada kurator sebelum audit.”',
      'c4'),
  Witness('Dimas Pratama',
      '“Bu Rina sering menyimpan cat di ruang kerjanya. Malam itu lampunya menyala sampai larut.”',
      'c6'),
];

/// Pasangan bukti (urutan bebas) -> temuan.
const links = {
  'c1-c2': 'Kartu KRT-01 menghidupkan panel yang mematikan kamera. Pemiliknya Rina.',
  'c3-c4': 'Rina berbohong soal jam pulang. Ia masih di gedung saat kejadian.',
  'c6-c7': 'Cat restorasi dan pemalsuan lukisan menunjuk ke orang yang menangani koleksi.',
  'c2-c7': 'Hanya kurator yang punya akses inventaris dan penggantian lukisan.',
  'c1-c5': 'Teriakan pukul 21.25 jatuh di tengah kamera mati. Tidak ada rekaman pelaku.',
};

const bots = [
  ['Nadia', 'Ada yang aneh dengan kamera mati itu.'],
  ['Bayu', 'Cek siapa yang punya kartu akses.'],
  ['Citra', 'Jam pulang Rina belum terkonfirmasi, kita cari bukti lain.'],
];
