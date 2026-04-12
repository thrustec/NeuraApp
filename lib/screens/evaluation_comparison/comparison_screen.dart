// lib/views/comparison_screen.dart

import 'result_screen.dart';
import 'package:flutter/material.dart';
import '../../models/patient.dart';
import '../../services/mock_data.dart';
import '../../app_theme_sila.dart';

class ComparisonScreen extends StatefulWidget {
  const ComparisonScreen({super.key});

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen> {
  String _searchQuery = "";
  List<Patient> _filteredPatients = [];
  Patient? _selectedPatient;
  EvaluationDate? _selectedStartDate;
  EvaluationDate? _selectedEndDate;

  void _handleSearch() {
    setState(() {
      final query = _searchQuery.trim().toLowerCase();
      if (query.isEmpty) {
        _filteredPatients = [];
        return;
      }
      _filteredPatients = allPatients.where((patient) {
        // ad + soyad
        final adMatch = patient.tamAd.toLowerCase().contains(query);
        final taniMatch = patient.tani.toLowerCase().contains(query);
        final idMatch = patient.hastaId.toString().contains(query);
        return adMatch || taniMatch || idMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_selectedPatient == null) ...[
                    if (_filteredPatients.isNotEmpty) ...[
                      const Text("HASTA LİSTESİ", style: AppTheme.sectionLabel),
                      const SizedBox(height: 10),
                      ..._filteredPatients.map((p) => _buildPatientCard(p)),
                    ] else
                      const SizedBox(height: 10),
                  ] else ...[
                    const Text("SEÇİLİ HASTA", style: AppTheme.sectionLabel),
                    const SizedBox(height: 10),
                    _buildPatientCard(_selectedPatient!),
                  ],

                  const SizedBox(height: 24),
                  Text(
                    "KARŞILAŞTIRILACAK DEĞERLENDİRMELER",
                    style: AppTheme.sectionLabel.copyWith(
                      color: const Color(0xFF2D3A4C),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Dropdown'lar yalnızca hasta seçildiyse aktif
                  if (_selectedPatient != null) ...[
                    _buildDropdown(
                      label: "BAŞLANGIÇ DEĞERLENDİRMESİ",
                      value: _selectedStartDate,
                      onChanged: (val) =>
                          setState(() => _selectedStartDate = val),
                    ),
                    const SizedBox(height: 16),
                    _buildDropdown(
                      label: "BİTİŞ DEĞERLENDİRMESİ",
                      value: _selectedEndDate,
                      onChanged: (val) =>
                          setState(() => _selectedEndDate = val),
                    ),
                  ] else ...[
                    _buildPassiveBox("BAŞLANGIÇ DEĞERLENDİRMESİ"),
                    const SizedBox(height: 16),
                    _buildPassiveBox("BİTİŞ DEĞERLENDİRMESİ"),
                  ],

                  const SizedBox(height: 24),
                  _buildBottomAction(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        bottom: 16,
        left: 16,
        right: 16,
      ),
      decoration: AppTheme.headerDecoration,
      child: Column(
        children: [
          Row(
            children: [
              if (_selectedPatient != null)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPatient = null;
                      _selectedStartDate = null;
                      _selectedEndDate = null;
                      _filteredPatients = [];
                    });
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppTheme.primary,
                      size: 18,
                    ),
                  ),
                )
              else
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.compare_arrows,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  "Değerlendirme Karşılaştırma Raporu",
                  style: AppTheme.pageTitle,
                ),
              ),
            ],
          ),
          if (_selectedPatient == null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (val) => setState(() => _searchQuery = val),
                    onSubmitted: (_) => _handleSearch(),
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textPrimary,
                    ),
                    decoration: AppTheme.inputDecoration(
                      "HASTA ARA",
                      hint: "Kimlik, ad veya tanı girin...",
                      prefix: const Icon(
                        Icons.search,
                        color: AppTheme.textHint,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _handleSearch,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(80, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Bul",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // Hasta kartı
  // ad + soyad, hastalikAdi, aktifMi
  Widget _buildPatientCard(Patient patient) {
    final bool isSelected = _selectedPatient?.hastaId == patient.hastaId;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPatient = patient;
          _filteredPatients = [];
          _searchQuery = "";
          _selectedStartDate = null;
          _selectedEndDate = null;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryLight : AppTheme.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.divider,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.primaryLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.person_outline,
                size: 26,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ad + soyad
                  Text(patient.tamAd, style: AppTheme.cardTitle),
                  const SizedBox(height: 2),
                  // hastalikAdi
                  Text(patient.tani, style: AppTheme.bodyText),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppTheme.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      // aktifMi
                      Text(
                        patient.durum,
                        style: const TextStyle(
                          color: AppTheme.success,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isSelected ? AppTheme.primary : AppTheme.textHint,
            ),
          ],
        ),
      ),
    );
  }

  // Dropdown — degerlendirmeler tablosunun satırlarını listeler

  Widget _buildDropdown({
    required String label,
    required EvaluationDate? value,
    required Function(EvaluationDate?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTheme.sectionLabel),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: value != null ? AppTheme.primary : AppTheme.divider,
              width: value != null ? 1.5 : 1,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButtonFormField<EvaluationDate>(
              initialValue: value,
              hint: const Text(
                "Seçiniz...",
                style: TextStyle(color: AppTheme.textHint, fontSize: 14),
              ),
              isExpanded: true,
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding:
                EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppTheme.primary,
              ),
              // degerlendirmeler tablosundaki muayene kayıtları
              items: _selectedPatient!.degerlendirmeler.map((eval) {
                return DropdownMenuItem(
                  value: eval,
                  child: Text(
                    "${eval.tarih}  —  ${eval.baslik}",
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (val) => onChanged(val),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPassiveBox(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTheme.sectionLabel),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.divider),
          ),
          child: const Text(
            "Önce bir hasta seçin...",
            style: TextStyle(color: AppTheme.textHint, fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomAction() {
    final bool allSelected = _selectedPatient != null &&
        _selectedStartDate != null &&
        _selectedEndDate != null;

    if (allSelected) {
      return ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultsScreen(
                patient: _selectedPatient!,
                startDate: _selectedStartDate!,
                endDate: _selectedEndDate!,
              ),
            ),
          );
        },
        style: AppTheme.primaryButtonStyle,
        icon: const Icon(Icons.bar_chart_rounded, size: 20),
        label: const Text("Analizi Görüntüle"),
      );
    } else {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.primaryLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.primaryBorder),
        ),
        child: const Row(
          children: [
            Icon(Icons.info_outline_rounded, color: AppTheme.primary, size: 20),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                "Analize başlamak için bir hasta ve iki farklı tarih seçmelisiniz.",
                style: TextStyle(
                  color: AppTheme.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}