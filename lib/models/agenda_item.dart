// lib/models/agenda_item.dart

// Bir hastanın takvim görünümündeki tek bir program öğesi.

class AgendaItem {
  final int toplantiId;
  final int hastaId;
  final int dayIndex;           // Haftanın günü (0=Pazartesi … 6=Pazar)
  final String saat;            //  "HH:mm" formatı
  final String baslik;
  final String durum;           // ("Planlandı", "Beklemede" vb.)
  final String kategori;
  final String aciklama;
  bool tamamlandiMi;

  AgendaItem({
    required this.toplantiId,
    required this.hastaId,
    required this.dayIndex,
    required this.saat,
    required this.baslik,
    required this.durum,
    required this.kategori,
    required this.aciklama,
    this.tamamlandiMi = false,
  });


  factory AgendaItem.fromMap(Map<String, dynamic> map) {
    final DateTime baslangic = map['baslangicZamani'] is DateTime
        ? map['baslangicZamani'] as DateTime
        : DateTime.parse(map['baslangicZamani'] as String);

    // weekday: 1=Pazartesi … 7=Pazar → dayIndex: 0=Pazartesi … 6=Pazar
    final int dayIndex = baslangic.weekday - 1;

    return AgendaItem(
      toplantiId: map['toplantiId'] as int,
      hastaId: map['hastaId'] as int,
      dayIndex: dayIndex,
      saat: "${baslangic.hour.toString().padLeft(2, '0')}:"
          "${baslangic.minute.toString().padLeft(2, '0')}",
      baslik: map['baslik'] as String? ?? 'Toplantı',
      durum: map['durum'] as String? ?? 'Planlandı',
      kategori: map['kategori'] as String? ?? 'Randevu',
      aciklama: map['notlar'] as String? ?? '',
      tamamlandiMi: map['tamamlandiMi'] as bool? ?? false,
    );
  }
}