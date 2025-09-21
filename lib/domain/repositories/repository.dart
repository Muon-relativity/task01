import '../entities/product.dart';
import '../entities/qrcode.dart';

abstract class Repository {
  Future<Product> scanProduct();
  Future<QRCode> scanQRCode(String code);
}