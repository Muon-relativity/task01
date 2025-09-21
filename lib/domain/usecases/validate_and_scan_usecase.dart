import '../repositories/repository.dart';
import '../entities/product.dart';

class ValidateAndScanUseCase {
  final Repository repository;

  ValidateAndScanUseCase(this.repository);

  Future<Product> execute(String input) async {
    if (input.isEmpty) throw Exception("입력값이 비어있습니다.");
    if (!input.startsWith("QR:")) throw Exception("QR:로 시작해야 합니다.");
    return await repository.scanProduct();
  }
}
