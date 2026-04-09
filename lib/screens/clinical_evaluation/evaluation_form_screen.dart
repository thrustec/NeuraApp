import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/evaluation_model.dart';
import '../../providers/evaluation_provider.dart';

class EvaluationFormScreen extends StatefulWidget {
  final bool isEdit;

  const EvaluationFormScreen({
    super.key,
    this.isEdit = false,
  });

  @override
  State<EvaluationFormScreen> createState() => _EvaluationFormScreenState();
}

class _EvaluationFormScreenState extends State<EvaluationFormScreen> {
  static const _bg = Color(0xFFF5F7FB);
  static const _surface = Colors.white;
  static const _primary = Color(0xFF2563F6);
  static const _primarySoft = Color(0xFFEFF4FF);
  static const _border = Color(0xFFDDE3EE);
  static const _textDark = Color(0xFF253043);
  static const _textMid = Color(0xFF6E778B);
  static const _textLight = Color(0xFF98A1B3);
  static const _successBg = Color(0xFFE9F7EE);
  static const _successText = Color(0xFF0A8C3B);

  final _formKey = GlobalKey<FormState>();

  int _currentStep = 0;
  int? _hastaId;
  int? _sigaraDurumId;

  final _hastaSearchCtrl = TextEditingController();
  final _patientQueryCtrl = TextEditingController();
  final _newPatientFirstNameCtrl = TextEditingController();
  final _newPatientLastNameCtrl = TextEditingController();
  final _newPatientEmailCtrl = TextEditingController();

  final _birthDateCtrl = TextEditingController();
  final _diagnosisCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();
  final _weightCtrl = TextEditingController();
  final _educationCtrl = TextEditingController();
  final _maritalCtrl = TextEditingController();
  final _occupationCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _complaintDateCtrl = TextEditingController();
  final _caregiverCtrl = TextEditingController();
  final _medicalHistoryCtrl = TextEditingController();
  String? _dominantSide;

  final _motorExtraCtrl = TextEditingController();
  final _sensoryExtraCtrl = TextEditingController();
  final _emotionalExtraCtrl = TextEditingController();
  final _cognitiveExtraCtrl = TextEditingController();
  final _pulmonaryExtraCtrl = TextEditingController();
  final _otherExtraCtrl = TextEditingController();

  final _diseaseNoteCtrl = TextEditingController();
  final _functionalsNoteCtrl = TextEditingController();
  final _clinicTypeCtrl = TextEditingController();

  final _miniMentalScoreCtrl = TextEditingController();
  final _updrsEngineScoreCtrl = TextEditingController();
  final _alsfrsScoreCtrl = TextEditingController();
  final _totalAttackCountCtrl = TextEditingController();
  final _saraScoreCtrl = TextEditingController();

  final _chairStandCtrl = TextEditingController();
  final _timedUpGoCtrl = TextEditingController();
  final _pegRightCtrl = TextEditingController();
  final _pegLeftCtrl = TextEditingController();

  final _ctsibFirmOpenCtrl = TextEditingController();
  final _ctsibFirmClosedCtrl = TextEditingController();
  final _ctsibSoftOpenCtrl = TextEditingController();
  final _ctsibSoftClosedCtrl = TextEditingController();

  final _pstAnteriorPosteriorCtrl = TextEditingController();
  final _pstMedialLateralCtrl = TextEditingController();
  final _pstOverallCtrl = TextEditingController();

  final _trailPartACtrl = TextEditingController();
  final _trailPartBCtrl = TextEditingController();
  final _stroopCtrl = TextEditingController();

  bool _motorOpen = true;
  bool _sensoryOpen = false;
  bool _emotionalOpen = false;
  bool _cognitiveOpen = false;
  bool _pulmonaryOpen = false;
  bool _otherOpen = false;

  bool _alzOpen = true;
  bool _pdOpen = true;
  bool _alsOpen = false;
  bool _msOpen = false;
  bool _ataxiaOpen = false;

  bool _generalTestOpen = true;
  bool _ctsibOpen = true;
  bool _pstOpen = true;
  bool _trailOpen = true;
  bool _stroopOpen = true;

  final Set<String> _motorSymptoms = {};
  final Set<String> _sensorySymptoms = {};
  final Set<String> _emotionalSymptoms = {};
  final Set<String> _cognitiveSymptoms = {};
  final Set<String> _pulmonarySymptoms = {};
  final Set<String> _otherSymptoms = {};

  final Set<String> _alzSymptoms = {};
  final Set<String> _pdSymptoms = {};
  final Set<String> _alsSymptoms = {};
  final Set<String> _msSymptoms = {};
  final Set<String> _ataxiaSymptoms = {};

  final List<_StepItem> _steps = const [
    _StepItem('Demographics', Icons.person_outline),
    _StepItem('Symptoms', Icons.monitor_heart_outlined),
    _StepItem('Disease', Icons.psychology_outlined),
    _StepItem('Functional', Icons.bolt_outlined),
  ];

  bool get _isLastStep => _currentStep == _steps.length - 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _populateEditData());
  }

  @override
  void dispose() {
    _hastaSearchCtrl.dispose();
    _patientQueryCtrl.dispose();
    _newPatientFirstNameCtrl.dispose();
    _newPatientLastNameCtrl.dispose();
    _newPatientEmailCtrl.dispose();

    _birthDateCtrl.dispose();
    _diagnosisCtrl.dispose();
    _heightCtrl.dispose();
    _weightCtrl.dispose();
    _educationCtrl.dispose();
    _maritalCtrl.dispose();
    _occupationCtrl.dispose();
    _locationCtrl.dispose();
    _complaintDateCtrl.dispose();
    _caregiverCtrl.dispose();
    _medicalHistoryCtrl.dispose();

    _motorExtraCtrl.dispose();
    _sensoryExtraCtrl.dispose();
    _emotionalExtraCtrl.dispose();
    _cognitiveExtraCtrl.dispose();
    _pulmonaryExtraCtrl.dispose();
    _otherExtraCtrl.dispose();

    _diseaseNoteCtrl.dispose();
    _functionalsNoteCtrl.dispose();
    _clinicTypeCtrl.dispose();

    _miniMentalScoreCtrl.dispose();
    _updrsEngineScoreCtrl.dispose();
    _alsfrsScoreCtrl.dispose();
    _totalAttackCountCtrl.dispose();
    _saraScoreCtrl.dispose();

    _chairStandCtrl.dispose();
    _timedUpGoCtrl.dispose();
    _pegRightCtrl.dispose();
    _pegLeftCtrl.dispose();

    _ctsibFirmOpenCtrl.dispose();
    _ctsibFirmClosedCtrl.dispose();
    _ctsibSoftOpenCtrl.dispose();
    _ctsibSoftClosedCtrl.dispose();

    _pstAnteriorPosteriorCtrl.dispose();
    _pstMedialLateralCtrl.dispose();
    _pstOverallCtrl.dispose();

    _trailPartACtrl.dispose();
    _trailPartBCtrl.dispose();
    _stroopCtrl.dispose();
    super.dispose();
  }

  void _populateEditData() {
    if (!widget.isEdit) return;

    final provider = context.read<EvaluationProvider>();
    final ev = provider.selected;
    if (ev == null) return;

    _hastaId = ev.hastaId;
    _hastaSearchCtrl.text = ev.hastaAdSoyad;
    _sigaraDurumId = ev.sigaraDurumId;
    _diagnosisCtrl.text = ev.diagnosis;
    _clinicTypeCtrl.text = ev.clinicType;

    final profile = provider.getProfile(ev.hastaId);
    if (profile != null) {
      _birthDateCtrl.text = profile.birthDate;
      _heightCtrl.text = profile.height;
      _weightCtrl.text = profile.weight;
      _educationCtrl.text = profile.education;
      _maritalCtrl.text = profile.maritalStatus;
      _occupationCtrl.text = profile.occupation;
      _locationCtrl.text = profile.location;
      _complaintDateCtrl.text = profile.complaintDate;
      _caregiverCtrl.text = profile.caregiver;
      _dominantSide = profile.dominantSide;
      _medicalHistoryCtrl.text = profile.medicalHistory;
    }

    setState(() {});
  }

  Patient? _findSelectedPatient(EvaluationProvider provider) {
    if (_hastaId == null) return null;
    for (final p in provider.doctorPatients) {
      if (p.id == _hastaId) return p;
    }
    return null;
  }

  void _fillPatientProfile(Patient patient) {
    final provider = context.read<EvaluationProvider>();
    final profile = provider.getProfile(patient.id);
    if (profile == null) return;

    _hastaId = patient.id;
    _hastaSearchCtrl.text = patient.adSoyad;
    _diagnosisCtrl.text = profile.diagnosis;
    _heightCtrl.text = profile.height;
    _weightCtrl.text = profile.weight;
    _birthDateCtrl.text = profile.birthDate;
    _educationCtrl.text = profile.education;
    _maritalCtrl.text = profile.maritalStatus;
    _occupationCtrl.text = profile.occupation;
    _locationCtrl.text = profile.location;
    _medicalHistoryCtrl.text = profile.medicalHistory;
    _caregiverCtrl.text = profile.caregiver;
    _dominantSide = profile.dominantSide;
    _complaintDateCtrl.text = profile.complaintDate;
    _sigaraDurumId = profile.smokingId;

    setState(() {});
  }

  Future<void> _openPatientSelector() async {
    final provider = context.read<EvaluationProvider>();
    _patientQueryCtrl.clear();

    final selectedPatient = await showModalBottomSheet<Patient>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final results =
            provider.searchDoctorPatients(_patientQueryCtrl.text);

            return Container(
              height: MediaQuery.of(context).size.height * 0.82,
              decoration: const BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 18,
                    bottom: 20 + MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 48,
                          height: 5,
                          decoration: BoxDecoration(
                            color: const Color(0xFFD9DFEA),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Select Patient',
                        style: TextStyle(
                          color: _textDark,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Search existing patients or add a new one.',
                        style: TextStyle(
                          color: _textMid,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _patientQueryCtrl,
                        onChanged: (_) => setSheetState(() {}),
                        decoration: _inputDecoration(
                          'Search by patient name or email',
                          suffixIcon: const Icon(
                            Icons.search_rounded,
                            color: _textLight,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final created = await _openCreatePatientSheet();
                            if (!mounted) return;
                            if (created != null) {
                              Navigator.pop(sheetContext, created);
                            } else {
                              setSheetState(() {});
                            }
                          },
                          icon: const Icon(Icons.person_add_alt_1_rounded),
                          label: const Text('Add New Patient'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _primary,
                            side: const BorderSide(color: _primary),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Expanded(
                        child: results.isEmpty
                            ? const Center(
                          child: Text(
                            'No patient found for this search.',
                            style: TextStyle(
                              color: _textMid,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                            : ListView.separated(
                          itemCount: results.length,
                          separatorBuilder: (_, __) =>
                          const SizedBox(height: 12),
                          itemBuilder: (_, index) {
                            final patient = results[index];
                            return InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () =>
                                  Navigator.pop(sheetContext, patient),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF7F9FD),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: _border),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8F0FF),
                                        borderRadius:
                                        BorderRadius.circular(16),
                                      ),
                                      child: Center(
                                        child: Text(
                                          patient.adSoyad
                                              .split(' ')
                                              .where((e) => e.isNotEmpty)
                                              .take(2)
                                              .map((e) => e[0])
                                              .join()
                                              .toUpperCase(),
                                          style: const TextStyle(
                                            color: _primary,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            patient.adSoyad,
                                            style: const TextStyle(
                                              color: _textDark,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            patient.eposta ??
                                                'No email address',
                                            style: const TextStyle(
                                              color: _textMid,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 16,
                                      color: _textLight,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    if (!mounted || selectedPatient == null) return;
    _fillPatientProfile(selectedPatient);
  }

  Future<Patient?> _openCreatePatientSheet() async {
    final provider = context.read<EvaluationProvider>();

    _newPatientFirstNameCtrl.clear();
    _newPatientLastNameCtrl.clear();
    _newPatientEmailCtrl.clear();

    final created = await showModalBottomSheet<Patient>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.9,
              decoration: const BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 18,
                    bottom: 20 + MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 48,
                          height: 5,
                          decoration: BoxDecoration(
                            color: const Color(0xFFD9DFEA),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Add New Patient',
                        style: TextStyle(
                          color: _textDark,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Expanded(
                        child: ListView(
                          children: [
                            _label('First Name'),
                            _field(
                              controller: _newPatientFirstNameCtrl,
                              hint: 'Enter first name',
                            ),
                            const SizedBox(height: 18),
                            _label('Last Name'),
                            _field(
                              controller: _newPatientLastNameCtrl,
                              hint: 'Enter last name',
                            ),
                            const SizedBox(height: 18),
                            _label('Email'),
                            _field(
                              controller: _newPatientEmailCtrl,
                              hint: 'Enter email (optional)',
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 18),
                            _label('Diagnosis'),
                            _field(controller: _diagnosisCtrl, hint: 'Diagnosis'),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Height (cm)'),
                                      _field(
                                        controller: _heightCtrl,
                                        hint: 'e.g. 170',
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Weight (kg)'),
                                      _field(
                                        controller: _weightCtrl,
                                        hint: 'e.g. 70',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Date of Birth'),
                                      _field(
                                        controller: _birthDateCtrl,
                                        hint: 'dd.mm.yyyy',
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Education'),
                                      _field(
                                        controller: _educationCtrl,
                                        hint: 'Education',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Marital Status'),
                                      _field(
                                        controller: _maritalCtrl,
                                        hint: 'Marital status',
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Occupation'),
                                      _field(
                                        controller: _occupationCtrl,
                                        hint: 'Occupation',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            _label('Location'),
                            _field(
                              controller: _locationCtrl,
                              hint: 'City / District',
                            ),
                            const SizedBox(height: 18),
                            _label('Date of Initial Complaint'),
                            _field(
                              controller: _complaintDateCtrl,
                              hint: 'dd.mm.yyyy',
                            ),
                            const SizedBox(height: 18),
                            _label('Medical History'),
                            _field(
                              controller: _medicalHistoryCtrl,
                              hint: 'Describe patient medical history...',
                              maxLines: 5,
                            ),
                            const SizedBox(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Smoking'),
                                      DropdownButtonFormField<int>(
                                        value: _sigaraDurumId,
                                        decoration:
                                        _inputDecoration('— Select —'),
                                        items: SigaraDurum.defaults
                                            .map(
                                              (s) => DropdownMenuItem<int>(
                                            value: s.id,
                                            child: Text(s.ad),
                                          ),
                                        )
                                            .toList(),
                                        onChanged: (v) {
                                          setSheetState(
                                                () => _sigaraDurumId = v,
                                          );
                                          setState(() => _sigaraDurumId = v);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _label('Caregiver'),
                                      _field(
                                        controller: _caregiverCtrl,
                                        hint: 'Caregiver',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            _label('Dominant Side'),
                            DropdownButtonFormField<String>(
                              value: _dominantSide,
                              decoration: _inputDecoration('— Select —'),
                              items: const [
                                DropdownMenuItem(
                                  value: 'Right',
                                  child: Text('Right'),
                                ),
                                DropdownMenuItem(
                                  value: 'Left',
                                  child: Text('Left'),
                                ),
                                DropdownMenuItem(
                                  value: 'Both',
                                  child: Text('Both'),
                                ),
                              ],
                              onChanged: (v) {
                                setSheetState(() => _dominantSide = v);
                                setState(() => _dominantSide = v);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: provider.isFormLoading
                              ? null
                              : () async {
                            if (_newPatientFirstNameCtrl.text
                                .trim()
                                .isEmpty ||
                                _newPatientLastNameCtrl.text
                                    .trim()
                                    .isEmpty ||
                                _medicalHistoryCtrl.text
                                    .trim()
                                    .isEmpty) {
                              _showSnack(
                                'First name, last name and medical history are required.',
                                isError: true,
                              );
                              return;
                            }

                            final patient =
                            await provider.addPatientWithProfile(
                              ad: _newPatientFirstNameCtrl.text,
                              soyad: _newPatientLastNameCtrl.text,
                              eposta: _newPatientEmailCtrl.text,
                              diagnosis: _diagnosisCtrl.text,
                              height: _heightCtrl.text,
                              weight: _weightCtrl.text,
                              birthDate: _birthDateCtrl.text,
                              education: _educationCtrl.text,
                              maritalStatus: _maritalCtrl.text,
                              occupation: _occupationCtrl.text,
                              location: _locationCtrl.text,
                              medicalHistory: _medicalHistoryCtrl.text,
                              caregiver: _caregiverCtrl.text,
                              dominantSide: _dominantSide ?? '',
                              complaintDate: _complaintDateCtrl.text,
                              smokingId: _sigaraDurumId,
                            );

                            if (!mounted) return;
                            if (patient == null) {
                              _showSnack(
                                provider.formError ??
                                    'Patient save failed.',
                                isError: true,
                              );
                              return;
                            }

                            _fillPatientProfile(patient);
                            Navigator.pop(sheetContext, patient);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primary,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: provider.isFormLoading
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                              : const Text(
                            'Save Patient',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    return created;
  }

  Future<void> _handleContinue() async {
    if (_currentStep == 0) {
      if (_hastaId == null) {
        _showSnack('Please select a patient.', isError: true);
        return;
      }
      if (_medicalHistoryCtrl.text.trim().isEmpty) {
        _showSnack('Medical history is required.', isError: true);
        return;
      }
    }

    if (!_isLastStep) {
      setState(() => _currentStep++);
      return;
    }

    await _saveEvaluation();
  }

  String _joinSelected(Set<String> values, TextEditingController extraCtrl) {
    final items = [...values];
    if (extraCtrl.text.trim().isNotEmpty) {
      items.add('Yeni bulgu: ${extraCtrl.text.trim()}');
    }
    return items.join(', ');
  }

  String _composeSymptomsNote() {
    final lines = <String>[
      'Motor: ${_joinSelected(_motorSymptoms, _motorExtraCtrl)}',
      'Sensory: ${_joinSelected(_sensorySymptoms, _sensoryExtraCtrl)}',
      'Emotional: ${_joinSelected(_emotionalSymptoms, _emotionalExtraCtrl)}',
      'Cognitive: ${_joinSelected(_cognitiveSymptoms, _cognitiveExtraCtrl)}',
      'Pulmonary: ${_joinSelected(_pulmonarySymptoms, _pulmonaryExtraCtrl)}',
      'Other: ${_joinSelected(_otherSymptoms, _otherExtraCtrl)}',
    ];

    return lines.join('\n');
  }

  String _composeDiseaseNote() {
    final sections = <String>[];

    final alz = _joinSelected(_alzSymptoms, TextEditingController());
    if (alz.isNotEmpty) {
      sections.add("Hafif Kognitif Bozukluk / Alzheimer Hastalığı\n$alz");
    }

    final pd = _joinSelected(_pdSymptoms, TextEditingController());
    if (pd.isNotEmpty) {
      sections.add("Parkinson\n$pd");
    }

    final als = _joinSelected(_alsSymptoms, TextEditingController());
    if (als.isNotEmpty) {
      sections.add("ALS\n$als");
    }

    final ms = _joinSelected(_msSymptoms, TextEditingController());
    if (ms.isNotEmpty) {
      sections.add("MS\n$ms");
    }

    final ataxia = _joinSelected(_ataxiaSymptoms, TextEditingController());
    if (ataxia.isNotEmpty) {
      sections.add("Ataksi\n$ataxia");
    }

    if (_diseaseNoteCtrl.text.trim().isNotEmpty) {
      sections.add('Klinisyen Notları\n${_diseaseNoteCtrl.text.trim()}');
    }

    return sections.join('\n\n');
  }

  String _composeFunctionalNote() {
    final sections = <String>[];

    final scores = <String>[];
    if (_miniMentalScoreCtrl.text.trim().isNotEmpty) {
      scores.add('Mini Mental Test Score: ${_miniMentalScoreCtrl.text.trim()}');
    }
    if (_updrsEngineScoreCtrl.text.trim().isNotEmpty) {
      scores.add('UPDRS Engine Score: ${_updrsEngineScoreCtrl.text.trim()}');
    }
    if (_alsfrsScoreCtrl.text.trim().isNotEmpty) {
      scores.add('ALSFRS-R Score: ${_alsfrsScoreCtrl.text.trim()}');
    }
    if (_totalAttackCountCtrl.text.trim().isNotEmpty) {
      scores.add('Total Number of Attacks: ${_totalAttackCountCtrl.text.trim()}');
    }
    if (_saraScoreCtrl.text.trim().isNotEmpty) {
      scores.add('SARA Score: ${_saraScoreCtrl.text.trim()}');
    }
    if (scores.isNotEmpty) {
      sections.add('Clinical Scores\n${scores.join('\n')}');
    }

    final general = <String>[];
    if (_chairStandCtrl.text.trim().isNotEmpty) {
      general.add('30-sec Chair Stand Test (Reps): ${_chairStandCtrl.text.trim()}');
    }
    if (_timedUpGoCtrl.text.trim().isNotEmpty) {
      general.add('Timed Up & Go Test (Sec): ${_timedUpGoCtrl.text.trim()}');
    }
    if (_pegRightCtrl.text.trim().isNotEmpty) {
      general.add('9-Hole Peg – Right Hand (Sec): ${_pegRightCtrl.text.trim()}');
    }
    if (_pegLeftCtrl.text.trim().isNotEmpty) {
      general.add('9-Hole Peg – Left Hand (Sec): ${_pegLeftCtrl.text.trim()}');
    }
    if (general.isNotEmpty) {
      sections.add('General Test\n${general.join('\n')}');
    }

    final ctsib = <String>[];
    if (_ctsibFirmOpenCtrl.text.trim().isNotEmpty) {
      ctsib.add('Eyes Open – Firm Surface (Sec): ${_ctsibFirmOpenCtrl.text.trim()}');
    }
    if (_ctsibFirmClosedCtrl.text.trim().isNotEmpty) {
      ctsib.add('Eyes Closed – Firm Surface (Sec): ${_ctsibFirmClosedCtrl.text.trim()}');
    }
    if (_ctsibSoftOpenCtrl.text.trim().isNotEmpty) {
      ctsib.add('Eyes Open – Soft Surface (Sec): ${_ctsibSoftOpenCtrl.text.trim()}');
    }
    if (_ctsibSoftClosedCtrl.text.trim().isNotEmpty) {
      ctsib.add('Eyes Closed – Soft Surface (Sec): ${_ctsibSoftClosedCtrl.text.trim()}');
    }
    if (ctsib.isNotEmpty) {
      sections.add('CTSIB Test\n${ctsib.join('\n')}');
    }

    final pst = <String>[];
    if (_pstAnteriorPosteriorCtrl.text.trim().isNotEmpty) {
      pst.add('Anterior – Posterior: ${_pstAnteriorPosteriorCtrl.text.trim()}');
    }
    if (_pstMedialLateralCtrl.text.trim().isNotEmpty) {
      pst.add('Medial – Lateral: ${_pstMedialLateralCtrl.text.trim()}');
    }
    if (_pstOverallCtrl.text.trim().isNotEmpty) {
      pst.add('Overall Score: ${_pstOverallCtrl.text.trim()}');
    }
    if (pst.isNotEmpty) {
      sections.add('PST – Postural Stability Test\n${pst.join('\n')}');
    }

    final trail = <String>[];
    if (_trailPartACtrl.text.trim().isNotEmpty) {
      trail.add('Part A (Sec): ${_trailPartACtrl.text.trim()}');
    }
    if (_trailPartBCtrl.text.trim().isNotEmpty) {
      trail.add('Part B (Sec): ${_trailPartBCtrl.text.trim()}');
    }
    if (trail.isNotEmpty) {
      sections.add('Trail Making Test\n${trail.join('\n')}');
    }

    if (_stroopCtrl.text.trim().isNotEmpty) {
      sections.add('Stroop Test\nStroop: ${_stroopCtrl.text.trim()}');
    }

    if (_functionalsNoteCtrl.text.trim().isNotEmpty) {
      sections.add('Klinisyen Notları\n${_functionalsNoteCtrl.text.trim()}');
    }

    return sections.join('\n\n');
  }

  Future<void> _saveEvaluation() async {
    if (!_formKey.currentState!.validate()) return;
    if (_hastaId == null) {
      _showSnack('Please select a patient.', isError: true);
      return;
    }

    final provider = context.read<EvaluationProvider>();
    final patient = provider.doctorPatients.firstWhere((p) => p.id == _hastaId);

    final allSymptoms = <String>{
      ..._motorSymptoms,
      ..._sensorySymptoms,
      ..._emotionalSymptoms,
      ..._cognitiveSymptoms,
      ..._pulmonarySymptoms,
      ..._otherSymptoms,
      ..._alzSymptoms,
      ..._pdSymptoms,
      ..._alsSymptoms,
      ..._msSymptoms,
      ..._ataxiaSymptoms,
    }.toList();

    final evaluation = Evaluation(
      id: widget.isEdit ? provider.selected?.id : null,
      doctorId: provider.currentDoctorId,
      hastaId: patient.id,
      hastaAdSoyad: patient.adSoyad,
      sigaraDurumId: _sigaraDurumId,
      diagnosis: _diagnosisCtrl.text.trim(),
      demographicsNote: _medicalHistoryCtrl.text.trim(),
      symptoms: allSymptoms,
      symptomsNote: _composeSymptomsNote(),
      diseaseNote: _composeDiseaseNote(),
      functionalsNote: _composeFunctionalNote(),
      clinicType: _clinicTypeCtrl.text.trim(),
      olusturmaTarihi: widget.isEdit && provider.selected != null
          ? provider.selected!.olusturmaTarihi
          : DateTime.now(),
    );

    final success = widget.isEdit && provider.selected?.id != null
        ? await provider.update(provider.selected!.id!, evaluation)
        : await provider.create(evaluation);

    if (!mounted) return;

    if (success) {
      _showSnack(widget.isEdit ? 'Evaluation updated.' : 'Evaluation saved.');
      Navigator.pop(context);
    } else {
      _showSnack(provider.formError ?? 'Operation failed.', isError: true);
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.redAccent : _successText,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, {Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: _textLight,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      filled: true,
      fillColor: _surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: _primary, width: 1.35),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.35),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: _textMid,
          fontSize: 13,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.45,
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    bool readOnly = false,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      readOnly: readOnly,
      style: const TextStyle(
        color: _textDark,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      decoration: _inputDecoration(hint, suffixIcon: suffixIcon),
    );
  }

  PreferredSizeWidget _topAppBar() {
    return AppBar(
      backgroundColor: _surface,
      elevation: 0,
      centerTitle: false,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back_ios_new, color: _textDark, size: 22),
      ),
      title: const Text(
        'Clinical Evaluation',
        style: TextStyle(
          color: _textDark,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: _border),
      ),
    );
  }

  Widget _headerBand() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: const BoxDecoration(
        color: _surface,
        border: Border(bottom: BorderSide(color: _border)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.health_and_safety_outlined,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'Clinical Evaluations',
              style: TextStyle(
                color: _textDark,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepTabs() {
    return Container(
      color: _surface,
      child: Row(
        children: List.generate(_steps.length, (index) {
          final item = _steps[index];
          final selected = index == _currentStep;

          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _currentStep = index),
              child: Container(
                padding: const EdgeInsets.only(top: 14, bottom: 12),
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFFF8FAFF) : _surface,
                  border: Border(
                    bottom: BorderSide(
                      color: selected ? _primary : _border,
                      width: selected ? 2.2 : 1,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      item.icon,
                      color: selected ? _primary : _textLight,
                      size: 22,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.label,
                      style: TextStyle(
                        color: selected ? _primary : _textLight,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _sectionIntro() {
    final step = _steps[_currentStep];
    final sectionTitle = switch (_currentStep) {
      0 => 'Demographics',
      1 => 'Bulgular / Semptomlar',
      2 => 'Hastalığa Özgü Bilgiler',
      _ => 'Fonksiyonel Değerlendirmeler',
    };

    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFFDCE8FF),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(step.icon, color: _primary, size: 28),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sectionTitle,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Section ${_currentStep + 1} of ${_steps.length}',
                style: const TextStyle(
                  color: _textLight,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionCard({
    required Widget child,
    Color color = _surface,
    EdgeInsets padding = const EdgeInsets.all(18),
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _expandCard({
    required String title,
    required bool open,
    required VoidCallback onTap,
    required Widget child,
    Color titleColor = _primary,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Icon(
                    open
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: _textMid,
                  ),
                ],
              ),
            ),
          ),
          if (open) ...[
            const Divider(height: 1, color: _border),
            Padding(
              padding: const EdgeInsets.all(18),
              child: child,
            ),
          ],
        ],
      ),
    );
  }

  Widget _symptomChecklist({
    required List<String> options,
    required Set<String> selected,
    required TextEditingController extraCtrl,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: options.map((item) {
            final isSelected = selected.contains(item);
            return FilterChip(
              selected: isSelected,
              label: Text(item),
              onSelected: (value) {
                setState(() {
                  if (value) {
                    selected.add(item);
                  } else {
                    selected.remove(item);
                  }
                });
              },
              selectedColor: const Color(0xFFDCE8FF),
              checkmarkColor: _primary,
              labelStyle: TextStyle(
                color: isSelected ? _primary : _textDark,
                fontWeight: FontWeight.w600,
              ),
              side: BorderSide(color: isSelected ? _primary : _border),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        _field(
          controller: extraCtrl,
          hint: 'Yeni bulgu ekle...',
          maxLines: 2,
        ),
      ],
    );
  }

  Widget _buildDemographics() {
    final provider = context.watch<EvaluationProvider>();
    final selectedPatient = _findSelectedPatient(provider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionCard(
          color: _primarySoft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Patient Selection',
                style: TextStyle(
                  color: _primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: _openPatientSelector,
                child: InputDecorator(
                  decoration: _inputDecoration(
                    'Search or select patient',
                    suffixIcon: const Icon(
                      Icons.search_rounded,
                      color: _textLight,
                    ),
                  ),
                  child: Text(
                    _hastaId == null
                        ? 'Tap to search patients or add a new one'
                        : _hastaSearchCtrl.text,
                    style: TextStyle(
                      color: _hastaId == null ? _textLight : _textDark,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (selectedPatient != null) ...[
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: _successBg,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              'Showing record for ${selectedPatient.adSoyad}',
              style: const TextStyle(
                color: _successText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
        const SizedBox(height: 22),
        _label('Full Name'),
        _field(
          controller: _hastaSearchCtrl,
          hint: 'Patient name',
          readOnly: true,
        ),
        const SizedBox(height: 18),
        _label('Diagnosis'),
        _field(controller: _diagnosisCtrl, hint: 'Diagnosis'),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Height (cm)'),
                  _field(controller: _heightCtrl, hint: 'e.g. 170'),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Weight (kg)'),
                  _field(controller: _weightCtrl, hint: 'e.g. 70'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Date of Birth'),
                  _field(
                    controller: _birthDateCtrl,
                    hint: 'dd.mm.yyyy',
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Education'),
                  _field(controller: _educationCtrl, hint: 'Education'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Marital Status'),
                  _field(controller: _maritalCtrl, hint: 'Marital status'),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Occupation'),
                  _field(controller: _occupationCtrl, hint: 'Occupation'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _label('Location'),
        _field(controller: _locationCtrl, hint: 'City / District'),
        const SizedBox(height: 18),
        _label('Date of Initial Complaint'),
        _field(controller: _complaintDateCtrl, hint: 'dd.mm.yyyy'),
        const SizedBox(height: 18),
        _label('Medical History'),
        _field(
          controller: _medicalHistoryCtrl,
          hint: "Describe the patient's medical history...",
          maxLines: 5,
          validator: (v) =>
          v == null || v.trim().isEmpty ? 'Medical history required' : null,
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Smoking'),
                  DropdownButtonFormField<int>(
                    value: _sigaraDurumId,
                    decoration: _inputDecoration('— Select —'),
                    items: SigaraDurum.defaults
                        .map(
                          (s) => DropdownMenuItem<int>(
                        value: s.id,
                        child: Text(s.ad),
                      ),
                    )
                        .toList(),
                    onChanged: (v) => setState(() => _sigaraDurumId = v),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Caregiver'),
                  _field(controller: _caregiverCtrl, hint: 'Caregiver'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _label('Dominant Side'),
        DropdownButtonFormField<String>(
          value: _dominantSide,
          decoration: _inputDecoration('— Select —'),
          items: const [
            DropdownMenuItem(value: 'Right', child: Text('Right')),
            DropdownMenuItem(value: 'Left', child: Text('Left')),
            DropdownMenuItem(value: 'Both', child: Text('Both')),
          ],
          onChanged: (v) => setState(() => _dominantSide = v),
        ),
      ],
    );
  }

  Widget _buildSymptoms() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _expandCard(
          title: 'Motor semptomlar',
          open: _motorOpen,
          onTap: () => setState(() => _motorOpen = !_motorOpen),
          child: _symptomChecklist(
            options: const [
              'Kas güçsüzlüğü',
              'Denge bozukluğu',
              'Yürüme problemleri',
              'Kas spazmı',
              'Spastisite',
              'Kavrama kuvvetinde azalma',
              'Eklem hareket açıklığında kısıtlılıklar',
              'Konuşma bozukluğu',
              'Yutma problemleri',
              'Günlük yaşam aktivitelerinde etkilenim',
              'Aerobik kapasitede azalma',
              'Yürüme hızında azalma',
            ],
            selected: _motorSymptoms,
            extraCtrl: _motorExtraCtrl,
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Duyusal semptomlar',
          open: _sensoryOpen,
          onTap: () => setState(() => _sensoryOpen = !_sensoryOpen),
          child: _symptomChecklist(
            options: const [
              'Ağrı',
              'Uyuşukluk',
              'Bulanık görme',
              'Çift görme',
              'Görme keskinliğinin azalması',
              'İşitme problemleri',
            ],
            selected: _sensorySymptoms,
            extraCtrl: _sensoryExtraCtrl,
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Emosyonel semptomlar',
          open: _emotionalOpen,
          onTap: () => setState(() => _emotionalOpen = !_emotionalOpen),
          child: _symptomChecklist(
            options: const [
              'Depresyon',
              'Anksiyete',
              'Emosyonel labilite',
            ],
            selected: _emotionalSymptoms,
            extraCtrl: _emotionalExtraCtrl,
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Kognitif semptomlar',
          open: _cognitiveOpen,
          onTap: () => setState(() => _cognitiveOpen = !_cognitiveOpen),
          child: _symptomChecklist(
            options: const [
              'Dikkat problemleri',
              'Hafıza problemleri',
            ],
            selected: _cognitiveSymptoms,
            extraCtrl: _cognitiveExtraCtrl,
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Pulmoner semptomlar',
          open: _pulmonaryOpen,
          onTap: () => setState(() => _pulmonaryOpen = !_pulmonaryOpen),
          child: _symptomChecklist(
            options: const [
              'Dispne',
              'Eforla dispne',
              'Balgam',
              'Göğüs ağrısı',
              'Hırıltılı nefes alma',
              'Horlama',
              'Uykuda solunum problemleri',
              'Öksürük kuvvetinde azalma',
              'Eforla desaturasyon',
            ],
            selected: _pulmonarySymptoms,
            extraCtrl: _pulmonaryExtraCtrl,
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Diğer semptomlar',
          open: _otherOpen,
          onTap: () => setState(() => _otherOpen = !_otherOpen),
          child: _symptomChecklist(
            options: const [
              'Yorgunluk',
              'Uyku problemleri',
              'Üriner inkontinans',
              'Seksüel disfonksiyon',
            ],
            selected: _otherSymptoms,
            extraCtrl: _otherExtraCtrl,
          ),
        ),
      ],
    );
  }

  Widget _buildDisease() {
    return Column(
      children: [
        _expandCard(
          title: 'Hafif Kognitif Bozukluk / Alzheimer Hastalığı',
          open: _alzOpen,
          onTap: () => setState(() => _alzOpen = !_alzOpen),
          titleColor: _primary,
          child: _symptomChecklist(
            options: const [],
            selected: _alzSymptoms,
            extraCtrl: _diseaseNoteCtrl,
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Parkinson',
          open: _pdOpen,
          onTap: () => setState(() => _pdOpen = !_pdOpen),
          titleColor: const Color(0xFF0BAA3A),
          child: _symptomChecklist(
            options: const [
              'Tremor',
              'Rijidite',
              'Bradikinezi',
              'Donma fenomeni',
              'Kas krampları',
              'Postüral instabilite',
              'Fleksör postür',
            ],
            selected: _pdSymptoms,
            extraCtrl: TextEditingController(),
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'ALS',
          open: _alsOpen,
          onTap: () => setState(() => _alsOpen = !_alsOpen),
          titleColor: const Color(0xFFFF5A00),
          child: _symptomChecklist(
            options: const [
              'Kas seyirmesi',
              'Dilde atrofi',
              'Tenar-hipotenar atrofi',
              'Aktif çene refleksi',
              'Düşük ayak',
              'Klonus',
              'Azalmış derin tendon refleksleri',
            ],
            selected: _alsSymptoms,
            extraCtrl: TextEditingController(),
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'MS',
          open: _msOpen,
          onTap: () => setState(() => _msOpen = !_msOpen),
          titleColor: const Color(0xFF8B19FF),
          child: _symptomChecklist(
            options: const [
              'Vertigo',
              'Optik nörit',
              'Ataksi',
              'Lhermitte bulgusu',
              'Fasiyal uyuşukluk',
              'Aşırı aktif mesane',
              'Hemiparezi',
            ],
            selected: _msSymptoms,
            extraCtrl: TextEditingController(),
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Ataksi',
          open: _ataxiaOpen,
          onTap: () => setState(() => _ataxiaOpen = !_ataxiaOpen),
          titleColor: Colors.redAccent,
          child: _symptomChecklist(
            options: const [
              'Dismetri',
              'Disdiadokokinezi',
              'İntansiyonel tremor',
              'Gövde ataksisi',
              'Nistagmus',
              'Postüral instabilite',
            ],
            selected: _ataxiaSymptoms,
            extraCtrl: TextEditingController(),
          ),
        ),
        const SizedBox(height: 18),
        _field(
          controller: _diseaseNoteCtrl,
          hint: 'Klinisyen notları...',
          maxLines: 5,
        ),
      ],
    );
  }

  Widget _scoreBox({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label),
        _field(
          controller: controller,
          hint: hint,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }

  Widget _buildFunctional() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionCard(
          color: _primarySoft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'CLINICAL SCORES',
                style: TextStyle(
                  color: _primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _scoreBox(
                      label: 'Mini Mental Test Score',
                      hint: '0 – 20',
                      controller: _miniMentalScoreCtrl,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _scoreBox(
                      label: 'UPDRS Engine Score',
                      hint: '0 – 100',
                      controller: _updrsEngineScoreCtrl,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'ALSFRS-R Score',
                hint: '0 – 48',
                controller: _alsfrsScoreCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Total Number of Attacks',
                hint: 'Enter number',
                controller: _totalAttackCountCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'SARA Score',
                hint: 'Enter number',
                controller: _saraScoreCtrl,
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        _label('Clinic Type'),
        _field(controller: _clinicTypeCtrl, hint: 'Select clinic type'),
        const SizedBox(height: 16),
        _expandCard(
          title: 'General Test',
          open: _generalTestOpen,
          onTap: () => setState(() => _generalTestOpen = !_generalTestOpen),
          titleColor: _primary,
          child: Column(
            children: [
              _scoreBox(
                label: '30 Saniye Otur Kalk Testi',
                hint: 'Tekrar sayısı',
                controller: _chairStandCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Zamanlı Kalk ve Yürü Testi',
                hint: 'Saniye',
                controller: _timedUpGoCtrl,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _scoreBox(
                      label: '9-Delikli Peg Testi Sağ',
                      hint: 'Saniye',
                      controller: _pegRightCtrl,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _scoreBox(
                      label: '9-Delikli Peg Testi Sol',
                      hint: 'Saniye',
                      controller: _pegLeftCtrl,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'CTSIB',
          open: _ctsibOpen,
          onTap: () => setState(() => _ctsibOpen = !_ctsibOpen),
          titleColor: const Color(0xFF8B19FF),
          child: Column(
            children: [
              _scoreBox(
                label: 'Gözler Açık - Sert Zemin',
                hint: 'Sayı',
                controller: _ctsibFirmOpenCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Gözler Kapalı - Sert Zemin',
                hint: 'Sayı',
                controller: _ctsibFirmClosedCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Gözler Açık - Yumuşak Zemin',
                hint: 'Sayı',
                controller: _ctsibSoftOpenCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Gözler Kapalı - Yumuşak Zemin',
                hint: 'Sayı',
                controller: _ctsibSoftClosedCtrl,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'PST',
          open: _pstOpen,
          onTap: () => setState(() => _pstOpen = !_pstOpen),
          titleColor: const Color(0xFF0BAA3A),
          child: Column(
            children: [
              _scoreBox(
                label: 'Anterior-Posterior Salınım',
                hint: 'Sayı',
                controller: _pstAnteriorPosteriorCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Medio-Lateral Salınım',
                hint: 'Sayı',
                controller: _pstMedialLateralCtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'Total Salınım',
                hint: 'Sayı',
                controller: _pstOverallCtrl,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Trail-making Test',
          open: _trailOpen,
          onTap: () => setState(() => _trailOpen = !_trailOpen),
          titleColor: const Color(0xFFFF5A00),
          child: Column(
            children: [
              _scoreBox(
                label: 'TEST A',
                hint: 'Saniye',
                controller: _trailPartACtrl,
              ),
              const SizedBox(height: 18),
              _scoreBox(
                label: 'TEST B',
                hint: 'Saniye',
                controller: _trailPartBCtrl,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _expandCard(
          title: 'Stroop Testi',
          open: _stroopOpen,
          onTap: () => setState(() => _stroopOpen = !_stroopOpen),
          titleColor: Colors.red,
          child: _scoreBox(
            label: 'Stroop Testi',
            hint: 'Sonuç',
            controller: _stroopCtrl,
          ),
        ),
        const SizedBox(height: 18),
        _field(
          controller: _functionalsNoteCtrl,
          hint: 'Klinisyen notları...',
          maxLines: 5,
        ),
      ],
    );
  }

  Widget _currentStepBody() {
    switch (_currentStep) {
      case 0:
        return _buildDemographics();
      case 1:
        return _buildSymptoms();
      case 2:
        return _buildDisease();
      case 3:
        return _buildFunctional();
      default:
        return _buildDemographics();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: _topAppBar(),
      body: Consumer<EvaluationProvider>(
        builder: (context, provider, _) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                _headerBand(),
                _stepTabs(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
                    children: [
                      _sectionIntro(),
                      const SizedBox(height: 20),
                      _currentStepBody(),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed:
                          provider.isFormLoading ? null : _handleContinue,
                          icon: provider.isFormLoading
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                              : const Icon(
                            Icons.save_outlined,
                            color: Colors.white,
                          ),
                          label: Text(
                            _isLastStep ? 'Save Evaluation' : 'Save & Continue',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primary,
                            disabledBackgroundColor: const Color(0xFF94B0FF),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      if (_currentStep > 0) ...[
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: () => setState(() => _currentStep--),
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Previous Section'),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StepItem {
  final String label;
  final IconData icon;

  const _StepItem(this.label, this.icon);
}