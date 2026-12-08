import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../theme/app_theme.dart';

/// White square holding a QR code drawn in near-black, as on every pass in the designs.
class QrBox extends StatelessWidget {
  const QrBox({
    super.key,
    required this.data,
    this.size = 70,
    this.padding = 6,
  });
  final String data;
  final double size;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: t.qr,
        borderRadius: BorderRadius.circular(size * .17),
      ),
      child: QrImageView(
        data: data,
        padding: EdgeInsets.zero,
        eyeStyle: QrEyeStyle(eyeShape: QrEyeShape.square, color: t.onG),
        dataModuleStyle: QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: t.onG,
        ),
      ),
    );
  }
}

/// Small green pass card: "Entry pass", the member's name and a QR. Tilt with [angle].
class MiniPassCard extends StatelessWidget {
  const MiniPassCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.badge,
    required this.qrData,
    this.angle = 0,
    this.onTap,
  });
  final String name;
  final String subtitle;
  final String badge;
  final String qrData;
  final double angle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: onTap != null,
      label: 'Entry pass for $name. $subtitle. Open pass',
      onTap: onTap,
      excludeSemantics: true,
      child: Transform.rotate(
        angle: angle,
        child: Material(
          color: t.g,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Entry pass',
                          style: AppText.smallStrong(t.onG),
                        ),
                      ),
                      Text(badge, style: AppText.smallStrong(t.onG, 12)),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: AppText.display(26, t.onG)),
                            const SizedBox(height: 4),
                            Text(subtitle, style: AppText.small(t.onG)),
                          ],
                        ),
                      ),
                      QrBox(data: qrData),
                    ],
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
