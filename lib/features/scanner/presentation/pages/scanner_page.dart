import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../bloc/scanner_bloc.dart';
import '../bloc/scanner_event.dart';
import '../bloc/scanner_state.dart';
import '../widgets/scanner_overlay.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  late final MobileScannerController _controller;
  bool _isProcessing = false;
  bool _torchOn = false;

  @override
  void initState() {
    super.initState();
    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
      facing: CameraFacing.back,
      returnImage: true,
    );
    context.read<ScannerBloc>().add(const ScannerStarted());
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
    ));
    super.dispose();
  }

  Future<void> _onBarcodeDetected(BarcodeCapture capture) async {
    if (_isProcessing) return;
    final barcode = capture.barcodes.firstOrNull;
    if (barcode?.rawValue == null) return;

    final imageBytes = capture.image;
    if (imageBytes == null) return;

    _isProcessing = true;
    HapticFeedback.mediumImpact();

    if (!mounted) return;
    context.read<ScannerBloc>().add(const ScannerBarcodeDetecting());

    await Future.delayed(const Duration(milliseconds: 350));
    await _controller.stop();

    if (!mounted) return;
    context.read<ScannerBloc>().add(ScannerCaptureCompleted(
          barcodeValue: barcode!.rawValue!,
          imageBytes: imageBytes,
        ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScannerBloc, ScannerState>(
      listener: (context, state) {
        switch (state) {
          case ScannerCaptureSuccess(:final barcodeValue, :final imageBytes):
            context.push('/ocr-processing', extra: {
              'barcodeValue': barcodeValue,
              'imageBytes': imageBytes,
            });
          case ScannerErrorState(:final message):
            _isProcessing = false;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
                action: SnackBarAction(
                  label: 'Retry',
                  textColor: Colors.white,
                  onPressed: () {
                    _isProcessing = false;
                    _controller.start();
                    context.read<ScannerBloc>().add(const ScannerReset());
                  },
                ),
              ),
            );
          default:
            break;
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            MobileScanner(
              controller: _controller,
              onDetect: _onBarcodeDetected,
              errorBuilder: (context, error) => _ErrorView(error: error),
            ),
            BlocBuilder<ScannerBloc, ScannerState>(
              builder: (context, state) => ScannerOverlay(
                isDetected: state is ScannerDetecting || state is ScannerCaptureSuccess,
              ),
            ),
            _TopBar(
              torchOn: _torchOn,
              onClose: () => context.pop(),
              onToggleTorch: () {
                _controller.toggleTorch();
                setState(() => _torchOn = !_torchOn);
              },
              onFlipCamera: () => _controller.switchCamera(),
            ),
            _BottomHint(
              onRetry: () {
                _isProcessing = false;
                _controller.start();
                context.read<ScannerBloc>().add(const ScannerReset());
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final bool torchOn;
  final VoidCallback onClose;
  final VoidCallback onToggleTorch;
  final VoidCallback onFlipCamera;

  const _TopBar({
    required this.torchOn,
    required this.onClose,
    required this.onToggleTorch,
    required this.onFlipCamera,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            _IconBtn(icon: Icons.close, onTap: onClose),
            const Spacer(),
            _IconBtn(
              icon: torchOn ? Icons.flash_on : Icons.flash_off,
              onTap: onToggleTorch,
            ),
            const SizedBox(width: 8),
            _IconBtn(icon: Icons.flip_camera_ios_outlined, onTap: onFlipCamera),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.4),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

class _BottomHint extends StatelessWidget {
  final VoidCallback onRetry;

  const _BottomHint({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withValues(alpha: 0.7),
              Colors.transparent,
            ],
          ),
        ),
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          bottom: MediaQuery.of(context).padding.bottom + 40,
          top: 40,
        ),
        child: BlocBuilder<ScannerBloc, ScannerState>(
          builder: (context, state) {
            final (label, color) = switch (state) {
              ScannerDetecting() => ('Barcode detected! Capturing…', AppColors.success),
              ScannerCaptureSuccess() => ('Captured! Processing…', AppColors.success),
              ScannerErrorState() => ('Scan failed. Tap retry.', AppColors.error),
              _ => ('Align barcode or QR code within the frame', Colors.white70),
            };
            return Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(color: color),
              textAlign: TextAlign.center,
            );
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final MobileScannerException error;

  const _ErrorView({required this.error});

  @override
  Widget build(BuildContext context) {
    final message = switch (error.errorCode) {
      MobileScannerErrorCode.permissionDenied =>
        'Camera permission denied.\nPlease enable it in Settings.',
      MobileScannerErrorCode.unsupported => 'Camera not supported on this device.',
      _ => 'Camera error: ${error.errorDetails?.message ?? 'Unknown error'}',
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 64),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
