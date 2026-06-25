import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../bloc/ocr_bloc.dart';
import '../bloc/ocr_event.dart';
import '../bloc/ocr_state.dart';

class OcrProcessingPage extends StatefulWidget {
  final Uint8List imageBytes;
  final String barcodeValue;

  const OcrProcessingPage({
    super.key,
    required this.imageBytes,
    required this.barcodeValue,
  });

  @override
  State<OcrProcessingPage> createState() => _OcrProcessingPageState();
}

class _OcrProcessingPageState extends State<OcrProcessingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    context.read<OcrBloc>().add(OcrProcessingStarted(
          imageBytes: widget.imageBytes,
          barcodeValue: widget.barcodeValue,
        ));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OcrBloc, OcrState>(
      listener: (context, state) {
        switch (state) {
          case OcrSuccess(:final record):
            context.pushReplacement('/scan-detail', extra: record);
          case OcrFailure(:final message):
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
            final router = GoRouter.of(context);
            Future.delayed(const Duration(seconds: 2), () {
              if (mounted) router.go('/');
            });
          default:
            break;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                const Spacer(),
                // Image preview
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.memory(
                    widget.imageBytes,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 48),
                // Animated processing indicator
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) => Transform.scale(
                    scale: _pulseAnimation.value,
                    child: child,
                  ),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.gradientStart, AppColors.gradientEnd],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.document_scanner_outlined,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text('Processing Label', style: AppTextStyles.headlineLarge),
                const SizedBox(height: 10),
                Text(
                  'Extracting text from package label…',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  'Barcode: ${widget.barcodeValue}',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 36),
                _StepIndicator(),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OcrBloc, OcrState>(
      builder: (context, state) {
        final steps = [
          (label: 'Image saved', done: state is! OcrInitial),
          (label: 'Running OCR', done: state is OcrSuccess),
          (label: 'Saving record', done: state is OcrSuccess),
        ];

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < steps.length; i++) ...[
              _Step(label: steps[i].label, done: steps[i].done),
              if (i < steps.length - 1)
                Container(
                  width: 28,
                  height: 1.5,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  color: steps[i].done ? AppColors.success : AppColors.divider,
                ),
            ],
          ],
        );
      },
    );
  }
}

class _Step extends StatelessWidget {
  final String label;
  final bool done;

  const _Step({required this.label, required this.done});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: done ? AppColors.success : AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: Icon(
            done ? Icons.check : Icons.circle,
            size: done ? 14 : 8,
            color: done ? Colors.white : AppColors.primary.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
