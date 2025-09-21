import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task01/domain/usecases/validate_and_scan_qrcode_usecase.dart';

import '../../../domain/entities/product.dart';
import '../../../domain/entities/qrcode.dart';
import '../../../domain/usecases/validate_and_scan_usecase.dart';

part 'scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final ValidateAndScanUseCase useCase;
  final ValidateAndScanQRCodeUseCase useCaseQRCode;

  ScannerCubit(this.useCase, this.useCaseQRCode) : super(ScannerInitial());

  Future<void> scan(String input) async {
    emit(ScannerLoading());
    try {
      final product = await useCase.execute(input);
      emit(ScannerSuccess(product));
    } catch (e) {
      emit(ScannerError(e.toString()));
    }
  }

  Future<void> scanQRCode(String qrcode) async {
    emit(ScannerLoading());
    try {
      final qrCode = await useCaseQRCode.execute(qrcode);
      emit(ScannerQRCodeSuccess(qrCode));
    } catch (e) {
      emit(ScannerError(e.toString()));
    }
  }
}