import 'dart:io';

List<Map<String, dynamic>> database = [];

Future<void> main() async {
  while (true) {
    print("\n===========================================");
    print("        SISTEM DATA MAHASISWA DART");
    print("===========================================");
    print("1. Tambah Data Mahasiswa");
    print("2. Lihat Data Mahasiswa");
    print("3. Keluar");
    stdout.write("Pilih menu (1/2/3): ");
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        await tambahData();
        break;
      case '2':
        await lihatData();
        break;
      case '3':
        print("\nTerima kasih telah menggunakan program ini!");
        return; // keluar program
      default:
        print("Pilihan tidak valid. Coba lagi.");
    }
  }
}

// ===== Fungsi Tambah Data =====
Future<void> tambahData() async {
  stdout.write("\nMasukkan Nama: ");
  String nama = stdin.readLineSync()!.trim();

  stdout.write("Masukkan NIM: ");
  String nim = stdin.readLineSync()!.trim();

  List<String> semuaMatkul = [
    "Sistem Mikroprosesor",
    "Pemrograman Mobile 2",
    "Pemrograman Web 1",
    "Keamanan Informasi",
    "Bahasa Indonesia",
    "Keamanan Jaringan",
    "Pengembangan Diri",
    "Sistem Informasi Enterprise",
  ];

  print("\n===========================================");
  print("DAFTAR MATA KULIAH YANG TERSEDIA:");
  for (int i = 0; i < semuaMatkul.length; i++) {
    print("${i + 1}. ${semuaMatkul[i]}");
  }
  print("===========================================\n");

  // ===== PILIH MATA KULIAH YANG DIAMPU =====
  stdout.write(
    "Masukkan nomor mata kuliah yang diambil (pisahkan dengan koma): ",
  );
  String inputMatkul = stdin.readLineSync()!.trim();
  List<String> indexMatkul = inputMatkul
      .split(',')
      .map((e) => e.trim())
      .toList();

  List<String> mataKuliahDiambil = [];
  for (String idx in indexMatkul) {
    int? index = int.tryParse(idx);
    if (index != null && index > 0 && index <= semuaMatkul.length) {
      mataKuliahDiambil.add(semuaMatkul[index - 1]);
    }
  }

  if (mataKuliahDiambil.isEmpty) {
    print(
      "\n⚠️  Tidak ada mata kuliah yang valid dipilih. Kembali ke menu utama.\n",
    );
    return;
  }

  // ===== INPUT HARAPAN NILAI UNTUK SETIAP MATA KULIAH YANG DIAMBIL =====
  Map<String, String> nilaiHarapan = {};
  print("\nMasukkan harapan nilai untuk mata kuliah yang diambil:");
  for (String matkul in mataKuliahDiambil) {
    stdout.write("Harapan nilai untuk $matkul: ");
    String nilai = stdin.readLineSync()!.trim();
    nilaiHarapan[matkul] = nilai;
  }

  // ===== INPUT ASYNC UNTUK MOTIVASI =====
  stdout.write("\nMasukkan kata motivasi kamu: ");
  String motivasi = await Future(() async {
    return stdin.readLineSync()!.trim();
  });

  // Simpan ke database sementara
  database.add({
    'nama': nama,
    'nim': nim,
    'mataKuliah': mataKuliahDiambil,
    'nilaiHarapan': nilaiHarapan,
    'motivasi': motivasi,
  });

  print("\n✅ Data berhasil ditambahkan!\n");
}

// ===== Fungsi Lihat Data =====
Future<void> lihatData() async {
  if (database.isEmpty) {
    print("\n⚠️  Belum ada data yang tersimpan.\n");
    return;
  }

  print("\n===========================================");
  print("1. Lihat Semua Data");
  print("2. Cari Berdasarkan Nama / NIM");
  stdout.write("Pilih opsi (1/2): ");
  String? opsi = stdin.readLineSync();

  if (opsi == '1') {
    for (int i = 0; i < database.length; i++) {
      tampilkanData(database[i], i + 1);
    }
  } else if (opsi == '2') {
    stdout.write("\nMasukkan Nama atau NIM yang ingin dicari: ");
    String keyword = stdin.readLineSync()!.trim().toLowerCase();
    var hasil = database.where(
      (data) =>
          data['nama'].toLowerCase() == keyword ||
          data['nim'].toLowerCase() == keyword,
    );
    if (hasil.isEmpty) {
      print("\n❌ Data tidak ditemukan.\n");
    } else {
      int i = 1;
      for (var d in hasil) {
        tampilkanData(d, i++);
      }
    }
  } else {
    print("\nPilihan tidak valid.");
  }
}

// ===== Fungsi Cetak Data Mahasiswa =====
void tampilkanData(Map<String, dynamic> data, int index) {
  print("\n-------------------------------------------");
  print("DATA MAHASISWA KE-$index");
  print("Nama: ${data['nama']}");
  print("NIM : ${data['nim']}");
  print("-------------------------------------------");
  print("MATA KULIAH YANG DIAMPU:");
  for (int i = 0; i < data['mataKuliah'].length; i++) {
    print("${i + 1}. ${data['mataKuliah'][i]}");
  }
  print("\nHASIL HARAPAN NILAI:");
  (data['nilaiHarapan'] as Map<String, String>).forEach((matkul, nilai) {
    print("$matkul: $nilai");
  });
  print("\nKata Motivasi:");
  print("\"${data['motivasi']}\"");
  print("-------------------------------------------");
}
