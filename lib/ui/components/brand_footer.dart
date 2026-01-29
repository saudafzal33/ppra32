import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Persistent branding shown on every screen.
///
/// Required by the human who pays the bills: "Crafted for Compliance by Struc-Arch"
/// with Struc-Arch in dark red and tappable.
class BrandFooter extends StatelessWidget {
  const BrandFooter({super.key});

  static const _url = 'https://strucarchpakistan.com';

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // IMPORTANT:
    // This must *float* above the UI without stealing layout space.
    // Also: it needs to actually be tappable (previous build accidentally
    // wrapped it in IgnorePointer(true) which kills all taps).
    return Align(
      alignment: Alignment.bottomCenter,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: cs.surface.withOpacity(0.82),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: cs.outlineVariant.withOpacity(0.45)),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    spreadRadius: 0,
                    offset: const Offset(0, 3),
                    color: Colors.black.withOpacity(0.10),
                  ),
                ],
              ),
              child: RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                  children: [
                    const TextSpan(text: 'Crafted for Compliance by '),
                    TextSpan(
                      text: 'Struc-Arch',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF7A0B0B),
                            fontWeight: FontWeight.w900,
                            decoration: TextDecoration.underline,
                          ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () async {
                          final uri = Uri.parse(_url);
                          // External browser. No in-app webview weirdness.
                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                        },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
