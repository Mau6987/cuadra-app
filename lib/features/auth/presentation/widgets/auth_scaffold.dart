import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/top_toast.dart';

/// Layout of the sign-up screens (mockups 02 to 04): an optional header on
/// top and the content centered in the rest, with 26 px between blocks. It
/// scrolls when the text is large and stays 440 px wide on tablets.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    required this.children,
    this.header,
    this.toast,
    super.key,
  });

  final Widget? header;
  final List<Widget> children;

  /// Shown over the content near the top ("Link reenviado").
  final String? toast;

  @override
  Widget build(BuildContext context) {
    final header = this.header;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                if (header != null) header else const SizedBox(height: 68),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, viewport) => SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: viewport.maxHeight - 24,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 440),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                for (var i = 0; i < children.length; i++) ...[
                                  if (i > 0) const SizedBox(height: 26),
                                  children[i],
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 20,
              right: 20,
              top: 54,
              child: TopToast(message: toast),
            ),
          ],
        ),
      ),
    );
  }
}

/// The centered title block under a hero: 28 px title, 15 px muted line.
class AuthTitle extends StatelessWidget {
  const AuthTitle({
    required this.title,
    required this.subtitle,
    this.hero,
    this.footer,
    super.key,
  });

  final Widget? hero;
  final String title;
  final String subtitle;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final hero = this.hero;
    final footer = this.footer;
    final muted = context.moneyMapColors.mutedText;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          if (hero != null) ...[hero, const SizedBox(height: 24)],
          Semantics(
            header: true,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: muted),
          ),
          if (footer != null) ...[const SizedBox(height: 16), footer],
        ],
      ),
    );
  }
}
