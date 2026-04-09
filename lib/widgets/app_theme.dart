// lib/widgets/app_theme.dart

import 'package:flutter/material.dart';

// ─── COLORS ───────────────────────────────────────────────────────────────────

class NC {
  // Primary palette — teal/clinical
  static const primary       = Color(0xFF0D7C8F);
  static const primaryLight  = Color(0xFFE0F4F7);
  static const primaryDark   = Color(0xFF095D6B);

  // Accent
  static const accent        = Color(0xFF00BFA5);

  // Semantic
  static const success       = Color(0xFF2ECC71);
  static const error         = Color(0xFFE74C3C);
  static const warning       = Color(0xFFF39C12);

  // Neutral
  static const bg            = Color(0xFFF2F6F8);
  static const surface       = Color(0xFFFFFFFF);
  static const divider       = Color(0xFFE4EBF0);
  static const textDark      = Color(0xFF1C2B36);
  static const textMid       = Color(0xFF546E7A);
  static const textLight     = Color(0xFF90A4AE);
}

// ─── TYPOGRAPHY ───────────────────────────────────────────────────────────────

class NT {
  static const h1 = TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: NC.textDark, letterSpacing: -.3);
  static const h2 = TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: NC.textDark, letterSpacing: -.2);
  static const h3 = TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: NC.textDark);
  static const body = TextStyle(fontSize: 14, color: NC.textMid, height: 1.5);
  static const caption = TextStyle(fontSize: 12, color: NC.textLight);
  static const mono = TextStyle(fontSize: 12, fontFamily: 'monospace', color: NC.textMid);
}

// ─── INPUT DECORATION ─────────────────────────────────────────────────────────

InputDecoration ncInputDecoration({
  required String label,
  String?    hint,
  IconData?  icon,
  Widget?    suffix,
}) {
  return InputDecoration(
    labelText:   label,
    hintText:    hint,
    hintStyle:   const TextStyle(color: NC.textLight, fontSize: 14),
    labelStyle:  const TextStyle(color: NC.textMid, fontSize: 14),
    prefixIcon:  icon != null ? Icon(icon, color: NC.textLight, size: 20) : null,
    suffixIcon:  suffix,
    filled:      true,
    fillColor:   NC.bg,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border:         _border(),
    enabledBorder:  _border(),
    focusedBorder:  _border(color: NC.primary, width: 1.8),
    errorBorder:    _border(color: NC.error),
    focusedErrorBorder: _border(color: NC.error, width: 1.8),
  );
}

OutlineInputBorder _border({Color color = NC.divider, double width = 1.2}) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide:   BorderSide(color: color, width: width),
    );

// ─── SECTION HEADER ───────────────────────────────────────────────────────────

class SectionHeader extends StatelessWidget {
  final String   title;
  final IconData icon;

  const SectionHeader({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: NC.primaryLight,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, color: NC.primary, size: 15),
        ),
        const SizedBox(width: 9),
        Text(title, style: NT.h3),
      ]),
    );
  }
}

// ─── EVALUATION CARD ──────────────────────────────────────────────────────────

class EvaluationCard extends StatelessWidget {
  final String  hastaAd;
  final String? tarih;
  final String  notlar;
  final int?    sigaraDurumId;
  final VoidCallback? onEdit;

  const EvaluationCard({
    super.key,
    required this.hastaAd,
    this.tarih,
    required this.notlar,
    this.sigaraDurumId,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: NC.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: NC.divider),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onEdit,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  // Avatar
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: NC.primaryLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        hastaAd.isNotEmpty ? hastaAd[0].toUpperCase() : '?',
                        style: const TextStyle(
                          color: NC.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(hastaAd, style: NT.h3),
                        if (tarih != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(tarih!, style: NT.caption),
                          ),
                      ],
                    ),
                  ),
                  if (sigaraDurumId != null)
                    _SigaraBadge(id: sigaraDurumId!),
                  if (onEdit != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: GestureDetector(
                        onTap: onEdit,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: NC.primaryLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.edit_outlined,
                              color: NC.primary, size: 15),
                        ),
                      ),
                    ),
                ]),
                if (notlar.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: NC.bg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      notlar,
                      style: NT.body.copyWith(fontSize: 13),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SigaraBadge extends StatelessWidget {
  final int id;
  const _SigaraBadge({required this.id});

  static const _labels = {1: 'Kullanmıyor', 2: 'Eski', 3: 'Aktif'};
  static const _colors = {
    1: Color(0xFF2ECC71),
    2: Color(0xFFF39C12),
    3: Color(0xFFE74C3C),
  };

  @override
  Widget build(BuildContext context) {
    final label = _labels[id] ?? 'Sigara';
    final color = _colors[id] ?? NC.textLight;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
    );
  }
}

// ─── LOADING SHIMMER ──────────────────────────────────────────────────────────

class NCShimmerCard extends StatefulWidget {
  const NCShimmerCard({super.key});
  @override
  State<NCShimmerCard> createState() => _NCShimmerCardState();
}

class _NCShimmerCardState extends State<NCShimmerCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double>   _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))
      ..repeat(reverse: true);
    _anim = Tween(begin: 0.3, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  Widget _box({double? w, double h = 12, double r = 6}) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => Opacity(
      opacity: _anim.value,
      child: Container(
        width: w, height: h,
        decoration: BoxDecoration(
          color: NC.divider,
          borderRadius: BorderRadius.circular(r),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NC.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: NC.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            _box(w: 42, h: 42, r: 12),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _box(w: 130, h: 13),
                const SizedBox(height: 6),
                _box(w: 80, h: 10),
              ],
            ),
          ]),
          const SizedBox(height: 12),
          _box(w: double.infinity, h: 40, r: 10),
        ],
      ),
    );
  }
}

// ─── EMPTY STATE ──────────────────────────────────────────────────────────────

class NCEmptyState extends StatelessWidget {
  final String    message;
  final VoidCallback? onRetry;
  final String?   retryLabel;
  final IconData  icon;

  const NCEmptyState({
    super.key,
    required this.message,
    this.onRetry,
    this.retryLabel,
    this.icon = Icons.assignment_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: NC.primaryLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, size: 38, color: NC.primary),
            ),
            const SizedBox(height: 20),
            Text(message,
                textAlign: TextAlign.center,
                style: NT.body.copyWith(fontSize: 15)),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: NC.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(retryLabel ?? 'Tekrar Dene'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── PRIMARY BUTTON ───────────────────────────────────────────────────────────

class NCButton extends StatelessWidget {
  final String      label;
  final VoidCallback? onPressed;
  final bool        loading;
  final IconData?   icon;

  const NCButton({
    super.key,
    required this.label,
    this.onPressed,
    this.loading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: NC.primary,
          disabledBackgroundColor: NC.primary.withOpacity(0.5),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 18),
                    const SizedBox(width: 8),
                  ],
                  Text(label,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 15)),
                ],
              ),
      ),
    );
  }
}
