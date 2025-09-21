part of 'scanner_cubit.dart';

abstract class ScannerState {}

class ScannerInitial extends ScannerState {}

class ScannerLoading extends ScannerState {}

class ScannerSuccess extends ScannerState {
  final Product product;
  ScannerSuccess(this.product);
}

class ScannerError extends ScannerState {
  final String message;
  ScannerError(this.message);
}

class ScannerQRCodeSuccess extends ScannerState {
  final QRCode qrCode;
  ScannerQRCodeSuccess(this.qrCode);
}

class ScannerQRCodeError extends ScannerState {
  final String message;
  ScannerQRCodeError(this.message);
}