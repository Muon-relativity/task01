import 'dart:math';
import '../../domain/entities/product.dart';
import '../../domain/repositories/repository.dart';
import '../domain/entities/qrcode.dart';

class MockRepository implements Repository {
  final _random = Random();
  final _products = [
    Product(name: "콜라 500ml", category: "음료", price: 1500),
    Product(name: "감자칩", category: "과자", price: 2000),
    Product(name: "초코바", category: "간식", price: 1200),
    Product(name: "라면", category: "식품", price: 900),
    Product(name: "샌드위치", category: "간식", price: 3000),
    Product(name: "아이스크림", category: "디저트", price: 2500),
    Product(name: "커피", category: "음료", price: 3500),
    Product(name: "주스", category: "음료", price: 2800),
    Product(name: "과일", category: "식품", price: 4000),
    Product(name: "요거트", category: "디저트", price: 1800),
  ];

  final _qrCodes = [
    QRCode(code: "QR001", data: "https://m.gsshop.com"),
    QRCode(code: "QR002", data: "http://gs25.gsretail.com"),
    QRCode(code: "QR003", data: "http://www.gsretail.com"),
    QRCode(code: "QR004", data: "https://www.ssg.com"),
    QRCode(code: "QR005", data: "https://www.lotteon.com"),
    QRCode(code: "QR006", data: "https://www.gmarket.co.kr"),
    QRCode(code: "QR007", data: "https://www.auction.co.kr"),
    QRCode(code: "QR008", data: "https://www.cjmall.com"),
    QRCode(code: "QR009", data: "https://www.hyundaihmall.com"),
    QRCode(code: "QR010", data: "https://www.lgmall.com"),
  ];

  @override
  Future<Product> scanProduct() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _products[_random.nextInt(_products.length)];
  }

  @override
  Future<QRCode> scanQRCode(String code) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final qrCode = _qrCodes.firstWhere(
      (qr) => qr.code == code,
      orElse: () => QRCode(code: code, data: "Unknown QR Code"),
    );
    return Future.value(qrCode);
  }
}
