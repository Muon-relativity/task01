import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task01/domain/usecases/validate_and_scan_qrcode_usecase.dart';
import 'package:task01/presentation/scanner/scanner_qrcode_page.dart';

import '../../core/di/injection.dart';
import '../../domain/usecases/validate_and_scan_usecase.dart';
import 'bloc/scanner_cubit.dart';

@RoutePage()
class ScannerQrcodePageWrapper extends StatelessWidget {
  final String qrcode;
  const ScannerQrcodePageWrapper(@PathParam('qrcode') this.qrcode, {super.key});

  @override
  Widget build(BuildContext context) {
    final useCase = getIt<ValidateAndScanUseCase>();
    final qrUseCase = getIt<ValidateAndScanQRCodeUseCase>();
    return BlocProvider(
      create: (_) => ScannerCubit(useCase, qrUseCase),
      child: ScannerQrcodePage(qrcode: qrcode),
    );
  }
}
