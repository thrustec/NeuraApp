// lib/views/patient_agenda_screen.dart


import 'package:flutter/material.dart';
import '../../app_theme_sila.dart';
import '../../models/agenda_item.dart';
import '../../models/patient.dart';
import '../../services/mock_data.dart';

class PatientAgendaScreen extends StatefulWidget {
  final Patient patient;

  const PatientAgendaScreen({super.key, required this.patient});

  @override
  State<PatientAgendaScreen> createState() => _PatientAgendaScreenState();
}

class _PatientAgendaScreenState extends State<PatientAgendaScreen> {
  int _selectedDayIndex = 0;

  List<AgendaItem> _getFilteredItems() {
    return patientAgendaMock.where((item) {
      // dayIndex: weekday - 1
      return item.hastaId == widget.patient.hastaId &&
          item.dayIndex == _selectedDayIndex;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<AgendaItem> currentItems = _getFilteredItems();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildHorizontalCalendar(),
          Expanded(
            child: currentItems.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: currentItems.length,
              itemBuilder: (context, index) =>
                  _buildFullAgendaCard(currentItems[index]),
            ),
          ),
        ],
      ),
    );
  }

  // --- ÜST BAŞLIK ---

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 16, left: 20),
      decoration: AppTheme.headerDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Günlük Programım", style: AppTheme.pageTitle),
          const SizedBox(height: 4),
          Text(
            widget.patient.tamAd,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // --- YATAY TAKVİM ---
  // dayIndex → weekday - 1 ile eşleşir
  Widget _buildHorizontalCalendar() {
    const List<String> gunler = ["Pzt", "Sal", "Çar", "Per", "Cum", "Cmt", "Paz"];
    return Container(
      height: 90,
      decoration: const BoxDecoration(color: AppTheme.surface),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: gunler.length,
        itemBuilder: (context, index) {
          final bool isSelected = _selectedDayIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedDayIndex = index),
            child: Container(
              width: 60,
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    gunler[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    "${index + 5}",
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- RANDEVU KARTI ---
  // baslik, notlar, durum
  Widget _buildFullAgendaCard(AgendaItem item) {
    return Opacity(
      opacity: item.tamamlandiMi ? 0.6 : 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // baslangicZamani → "HH:mm"
                    Text(
                      item.saat,
                      style: const TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(width: 10),
                    _buildBadge(item.kategori, AppTheme.primaryLight, AppTheme.primary),
                  ],
                ),
                // durum veya "TAMAMLANDI"
                _buildBadge(
                  item.tamamlandiMi ? "TAMAMLANDI" : item.durum,
                  item.tamamlandiMi
                      ? AppTheme.success.withValues(alpha: 0.1)
                      : AppTheme.surface,
                  item.tamamlandiMi ? AppTheme.success : AppTheme.textSecondary,
                ),
              ],
            ),
            const Divider(height: 24, color: AppTheme.divider),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.baslik, style: AppTheme.cardTitle),
                      const SizedBox(height: 4),
                      // hastalikAdi → patient.tani
                      Text(
                        "Tanı: ${widget.patient.tani}",
                        style: const TextStyle(
                          color: AppTheme.accent,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    _buildIconButton(
                      item.tamamlandiMi ? Icons.undo : Icons.check,
                      AppTheme.success,
                          () => setState(() => item.tamamlandiMi = !item.tamamlandiMi),
                    ),
                    const SizedBox(width: 8),
                    _buildIconButton(Icons.close, AppTheme.danger, () {
                      _showCancelDialog(item);
                    }),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(item.aciklama, style: AppTheme.bodyText),
          ],
        ),
      ),
    );
  }

  // --- İPTAL DİYALOGU ---
  // Gerçek implementasyonda: guncellemeTarihi güncellenir
  // durum = 'İptal' yapılır
  void _showCancelDialog(AgendaItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("İptal Et"),
        content: Text(
          "${item.baslik} randevusunu iptal etmek istediğinize emin misiniz?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Vazgeç"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Evet", style: TextStyle(color: AppTheme.danger)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calendar_today_outlined, size: 60, color: AppTheme.textHint),
          const SizedBox(height: 16),
          const Text("Bugün için planlanan program yok.", style: AppTheme.bodyText),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}