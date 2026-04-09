// lib/screens/login_screen.dart
// Login → Bearer token alır → EvaluationListScreen'e yönlendirir

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_theme.dart';
import 'clinical_evaluation/evaluation_list_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey    = GlobalKey<FormState>();
  final _epostaCtrl = TextEditingController(text: 'dr.ayse@hospital.com');
  final _sifreCtrl  = TextEditingController(text: 'Test1234');
  final _registerAdCtrl = TextEditingController();
  final _registerSoyadCtrl = TextEditingController();
  final _registerEpostaCtrl = TextEditingController();
  final _registerSifreCtrl = TextEditingController();
  bool  _obscure    = true;

  @override
  void dispose() {
    _epostaCtrl.dispose();
    _sifreCtrl.dispose();
    _registerAdCtrl.dispose();
    _registerSoyadCtrl.dispose();
    _registerEpostaCtrl.dispose();
    _registerSifreCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<AuthProvider>();
    final success  = await provider.login(
      eposta: _epostaCtrl.text.trim(),
      sifre:  _sifreCtrl.text,
    );

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EvaluationListScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content:         Text(provider.error ?? 'Giriş başarısız'),
        backgroundColor: NC.error,
        behavior:        SnackBarBehavior.floating,
        shape:           RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ));
    }
  }

  Future<void> _register() async {
    final provider = context.read<AuthProvider>();
    final success = await provider.register(
      ad: _registerAdCtrl.text.trim(),
      soyad: _registerSoyadCtrl.text.trim(),
      eposta: _registerEpostaCtrl.text.trim(),
      sifre: _registerSifreCtrl.text,
      rolAdi: 'Klinisyen',
    );

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EvaluationListScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(provider.error ?? 'Kayıt başarısız'),
        backgroundColor: NC.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ));
    }
  }

  void _openRegisterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: NC.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kayıt Ol',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: NC.textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Clinical evaluation modülü için yeni kullanıcı oluşturun.',
                    style: TextStyle(color: NC.textLight),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _registerAdCtrl,
                    decoration: ncInputDecoration(
                      label: 'Ad',
                      hint: 'Ayşe',
                      icon: Icons.person_outline,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _registerSoyadCtrl,
                    decoration: ncInputDecoration(
                      label: 'Soyad',
                      hint: 'Kaya',
                      icon: Icons.badge_outlined,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _registerEpostaCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: ncInputDecoration(
                      label: 'E-posta',
                      hint: 'dr.ayse@hospital.com',
                      icon: Icons.email_outlined,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _registerSifreCtrl,
                    obscureText: true,
                    decoration: ncInputDecoration(
                      label: 'Şifre',
                      hint: 'En az 6 karakter',
                      icon: Icons.lock_outline,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Consumer<AuthProvider>(
                    builder: (_, p, __) => NCButton(
                      label: 'Kayıt Oluştur',
                      loading: p.isLoading,
                      icon: Icons.person_add_alt_1,
                      onPressed: () {
                        if (_registerAdCtrl.text.trim().isEmpty ||
                            _registerSoyadCtrl.text.trim().isEmpty ||
                            _registerEpostaCtrl.text.trim().isEmpty ||
                            _registerSifreCtrl.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: const Text('Lütfen tüm alanları doldurun'),
                            backgroundColor: NC.error,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ));
                          return;
                        }
                        _register();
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NC.bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo
                  Center(
                    child: Container(
                      width: 64, height: 64,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [NC.primary, NC.accent],
                          begin: Alignment.topLeft,
                          end:   Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Center(
                        child: Text('N',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Center(
                    child: Text('NeuraApp', style: NT.h1),
                  ),
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 4, bottom: 36),
                      child: Text('Klinik Değerlendirme Sistemi',
                          style: TextStyle(color: NC.textLight, fontSize: 13)),
                    ),
                  ),

                  // E-posta
                  TextFormField(
                    controller: _epostaCtrl,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        v == null || !v.contains('@') ? 'Geçerli e-posta giriniz' : null,
                    decoration: ncInputDecoration(
                      label: 'E-posta',
                      hint:  'ornek@hospital.com',
                      icon:  Icons.email_outlined,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Şifre
                  TextFormField(
                    controller: _sifreCtrl,
                    obscureText: _obscure,
                    validator: (v) =>
                        v == null || v.length < 4 ? 'Şifre çok kısa' : null,
                    decoration: ncInputDecoration(
                      label:  'Şifre',
                      icon:   Icons.lock_outline,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: NC.textLight, size: 20,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Button
                  Consumer<AuthProvider>(
                    builder: (_, p, __) => NCButton(
                      label:     'Giriş Yap',
                      loading:   p.isLoading,
                      icon:      Icons.login,
                      onPressed: _login,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: TextButton(
                      onPressed: _openRegisterSheet,
                      child: const Text(
                        'Kayıt Ol',
                        style: TextStyle(
                          color: NC.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
