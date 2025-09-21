import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task01/presentation/router/app_router.dart';
import 'package:task01/presentation/scanner/bloc/scanner_cubit.dart';

@RoutePage()
class ScannerQrcodePage extends StatelessWidget {
  final String qrcode;
  const ScannerQrcodePage({super.key, @PathParam.inherit('qrcode') required this.qrcode});

  @override
  Widget build(BuildContext context) {

    String getQrImagePath(String qrcode) {
      if (qrcode == 'QR001') {
        return 'assets/qrcode_gs_shop.png';
      } else if (qrcode == 'QR002') {
        return 'assets/qrcode_gs25.png';
      } else {
        return 'assets/qrcode_gs_retail.png';
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Code Scanner'),
      ),
      body: BlocConsumer<ScannerCubit, ScannerState>(builder: (context, state) {
        if (state is ScannerLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        var imagePath = getQrImagePath(qrcode);

        return Column(
          children: [
            Image.asset(imagePath),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<ScannerCubit>().scanQRCode(qrcode);
                },
                child: const Text('Scan QR Code'),
              ),
            ),
          ],
        );
      }, listener: (context, state){
        if (state is ScannerQRCodeSuccess) {
          // 결과가 나오면 상세 페이지로 이동
          context.router.push(
            WebViewRoute(url: state.qrCode.data)
          );
        } else if (state is ScannerQRCodeError) {
          // 에러 발생 시 스낵바 표시
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      }),
    );
  }
}
