import '../entities/qrcode.dart';
import '../repositories/repository.dart';

class ValidateAndScanQRCodeUseCase {
  final Repository repository;

  ValidateAndScanQRCodeUseCase(this.repository);

  Future<QRCode> execute(String qrCode) async {
    if (qrCode.isEmpty) throw Exception("QR 코드가 비어있습니다.");
    return await repository.scanQRCode(qrCode);
  }
}
