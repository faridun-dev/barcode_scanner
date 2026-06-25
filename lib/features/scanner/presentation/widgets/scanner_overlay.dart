import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

class ScannerOverlay extends StatefulWidget {
  final bool isDetected;

  const ScannerOverlay({super.key, this.isDetected = false});

  @override
  State<ScannerOverlay> createState() => _ScannerOverlayState();
}

class _ScannerOverlayState extends State<ScannerOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _lineController;
  late Animation<double> _lineAnimation;

  @override
  void initState() {
    super.initState();
    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _lineAnimation = CurvedAnimation(
      parent: _lineController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _lineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final size = constraints.biggest;
      final windowSize = size.width * 0.72;
      final left = (size.width - windowSize) / 2;
      final top = (size.height - windowSize) / 2 - 40;

      return AnimatedBuilder(
        animation: _lineAnimation,
        builder: (context, _) {
          return CustomPaint(
            painter: _OverlayPainter(
              left: left,
              top: top,
              windowSize: windowSize,
              scanProgress: _lineAnimation.value,
              isDetected: widget.isDetected,
            ),
            size: size,
          );
        },
      );
    });
  }
}

class _OverlayPainter extends CustomPainter {
  final double left;
  final double top;
  final double windowSize;
  final double scanProgress;
  final bool isDetected;

  const _OverlayPainter({
    required this.left,
    required this.top,
    required this.windowSize,
    required this.scanProgress,
    required this.isDetected,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final right = left + windowSize;
    final bottom = top + windowSize;

    // Dark overlay with cutout
    final overlayPaint = Paint()..color = AppColors.scannerOverlay;
    final overlayPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromLTRBR(left, top, right, bottom, const Radius.circular(16)))
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(overlayPath, overlayPaint);

    // Corner brackets
    final bracketColor = isDetected ? AppColors.success : AppColors.scannerBracket;
    final bracketPaint = Paint()
      ..color = bracketColor
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const cornerLen = 28.0;
    const r = 8.0;

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(left + r, top)
        ..lineTo(left + cornerLen, top)
        ..moveTo(left, top + r)
        ..lineTo(left, top + cornerLen),
      bracketPaint,
    );
    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(right - cornerLen, top)
        ..lineTo(right - r, top)
        ..moveTo(right, top + r)
        ..lineTo(right, top + cornerLen),
      bracketPaint,
    );
    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(left, bottom - cornerLen)
        ..lineTo(left, bottom - r)
        ..moveTo(left + r, bottom)
        ..lineTo(left + cornerLen, bottom),
      bracketPaint,
    );
    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(right, bottom - cornerLen)
        ..lineTo(right, bottom - r)
        ..moveTo(right - cornerLen, bottom)
        ..lineTo(right - r, bottom),
      bracketPaint,
    );

    // Scan line (animated)
    if (!isDetected) {
      final scanY = top + 4 + (windowSize - 8) * scanProgress;
      final linePaint = Paint()
        ..shader = LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.scanLine.withValues(alpha: 0.8),
            AppColors.scanLine,
            AppColors.scanLine.withValues(alpha: 0.8),
            Colors.transparent,
          ],
        ).createShader(Rect.fromLTRB(left, scanY, right, scanY + 2))
        ..strokeWidth = 2;
      canvas.drawLine(Offset(left + 4, scanY), Offset(right - 4, scanY), linePaint);
    }
  }

  @override
  bool shouldRepaint(_OverlayPainter old) =>
      old.scanProgress != scanProgress || old.isDetected != isDetected;
}
