class Jadwal {
  int? id;
  String namaPetugas;
  String hari;
  String tanggal;
  String keterangan;

  Jadwal({
    this.id,
    required this.namaPetugas,
    required this.hari,
    required this.tanggal,
    required this.keterangan,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'namaPetugas': namaPetugas,
      'hari': hari,
      'tanggal': tanggal,
      'keterangan': keterangan,
    };
  }

  factory Jadwal.fromMap(Map<String, dynamic> map) {
    return Jadwal(
      id: map['id'],
      namaPetugas: map['namaPetugas'],
      hari: map['hari'],
      tanggal: map['tanggal'],
      keterangan: map['keterangan'],
    );
  }
}
