import 'package:flutter/material.dart';
import '../../../core/theme_eray.dart';

class ClinicianAgenda extends StatefulWidget {
  const ClinicianAgenda({super.key});

  @override
  State<ClinicianAgenda> createState() => _ClinicianAgendaState();
}

class _ClinicianAgendaState extends State<ClinicianAgenda> {
  static const Color _green = Color(0xFF1DB954);

  final TextEditingController _searchController = TextEditingController();
  String? _selectedPatient;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _repeat = 'Tek Sefer';

  final List<String> _patients = [
    'John Doe',
    'Ayşe Yılmaz',
    'Mehmet Demir',
    'Zeynep Kaya',
  ];

  final List<Map<String, dynamic>> _appointments = [
    {
      'patient': 'John Doe',
      'diagnosis': 'Diyabet',
      'date': '05.02.2025',
      'time': '01:53',
      'status': 'Planlandı',
      'approved': null,
    },
    {
      'patient': 'Ayşe Yılmaz',
      'diagnosis': 'Hipertansiyon',
      'date': '06.02.2025',
      'time': '10:00',
      'status': 'Planlandı',
      'approved': null,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: _green),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: _green),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _createPlan() {
    if (_selectedPatient == null ||
        _selectedDate == null ||
        _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen tüm alanları doldurun')),
      );
      return;
    }

    setState(() {
      _appointments.add({
        'patient': _selectedPatient!,
        'diagnosis': '-',
        'date':
        '${_selectedDate!.day.toString().padLeft(2, '0')}.${_selectedDate!.month.toString().padLeft(2, '0')}.${_selectedDate!.year}',
        'time':
        '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
        'status': 'Planlandı',
        'approved': null,
      });
    });

    setState(() {
      _selectedPatient = null;
      _selectedDate = null;
      _selectedTime = null;
      _searchController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Randevu başarıyla oluşturuldu!'),
        backgroundColor: _green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeuraTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: _green),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Klinisyen Ajandası',
          style: TextStyle(
            color: _green,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hasta Seçimi
              _SectionLabel(icon: Icons.person, label: 'Hasta'),
              const SizedBox(height: 8),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Hasta adı veya ID yazın...',
                  filled: true,
                  fillColor: const Color(0xFFEAF4FB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4FB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedPatient,
                    hint: const Text('Bir hasta seçin'),
                    isExpanded: true,
                    items: _patients
                        .map((p) => DropdownMenuItem(
                      value: p,
                      child: Text(p),
                    ))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedPatient = val),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Tarih
              _SectionLabel(icon: Icons.calendar_today, label: 'Tarih'),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF4FB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined,
                          size: 16, color: _green),
                      const SizedBox(width: 8),
                      Text(
                        _selectedDate == null
                            ? 'Tarih seçin'
                            : '${_selectedDate!.day.toString().padLeft(2, '0')}.${_selectedDate!.month.toString().padLeft(2, '0')}.${_selectedDate!.year}',
                        style: TextStyle(
                          color: _selectedDate == null
                              ? NeuraTheme.textGrey
                              : NeuraTheme.textDark,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Saat
              _SectionLabel(icon: Icons.access_time, label: 'Saat'),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pickTime,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF4FB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time_outlined,
                          size: 16, color: _green),
                      const SizedBox(width: 8),
                      Text(
                        _selectedTime == null
                            ? 'Saat seçin'
                            : '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
                        style: TextStyle(
                          color: _selectedTime == null
                              ? NeuraTheme.textGrey
                              : NeuraTheme.textDark,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Tekrar
              _SectionLabel(icon: Icons.repeat, label: 'Tekrar'),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4FB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _repeat,
                    isExpanded: true,
                    items: ['Tek Sefer', 'Haftalık', 'Aylık']
                        .map((r) => DropdownMenuItem(
                      value: r,
                      child: Text(r),
                    ))
                        .toList(),
                    onChanged: (val) => setState(() => _repeat = val!),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Plan Oluştur Butonu
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _createPlan,
                  icon: const Icon(Icons.save_outlined, size: 18),
                  label: const Text(
                    'Plan Oluştur',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Mevcut Randevular başlık
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: NeuraTheme.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Row(
                      children: [
                        Icon(Icons.calendar_month_outlined,
                            color: _green, size: 18),
                        SizedBox(width: 8),
                        Text(
                          'Mevcut Randevular',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _green,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.add, color: _green),
                  ],
                ),
              ),

              // Randevu kartları
              ..._appointments.asMap().entries.map((entry) {
                final i = entry.key;
                final apt = entry.value;
                return Container(
                  margin: const EdgeInsets.only(bottom: 1),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hasta ve Tanı
                      Row(
                        children: [
                          const Icon(Icons.person_outline,
                              size: 14, color: _green),
                          const SizedBox(width: 4),
                          Text(
                            apt['patient'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              apt['diagnosis'],
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Tarih ve Saat
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined,
                              size: 13, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(apt['date'],
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.grey)),
                          const SizedBox(width: 12),
                          const Icon(Icons.access_time_outlined,
                              size: 13, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(apt['time'],
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.grey)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Durum ve İşlem butonları
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: apt['approved'] == true
                                  ? Colors.green.shade50
                                  : apt['approved'] == false
                                  ? Colors.red.shade50
                                  : Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              apt['approved'] == true
                                  ? 'Onaylandı'
                                  : apt['approved'] == false
                                  ? 'İptal Edildi'
                                  : apt['status'],
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: apt['approved'] == true
                                    ? Colors.green
                                    : apt['approved'] == false
                                    ? Colors.red
                                    : Colors.blue,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => setState(() =>
                                _appointments[i]['approved'] = true),
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.check,
                                      color: Colors.white, size: 18),
                                ),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => setState(() =>
                                _appointments[i]['approved'] = false),
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.close,
                                      color: Colors.white, size: 18),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SectionLabel({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: NeuraTheme.textGrey),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: NeuraTheme.textGrey,
          ),
        ),
      ],
    );
  }
}