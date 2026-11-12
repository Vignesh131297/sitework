import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// The COLLET VENTURES logo on a white tile, so its dark outlines stay visible
/// in the dark theme too.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 88});

  final double size;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.lg)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Image.asset('assets/branding/logo.png', width: size, height: size, semanticLabel: 'COLLET VENTURES'),
      ),
    );
  }
}
