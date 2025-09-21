import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';


import '../router/app_router.dart';
import 'bloc/scanner_cubit.dart';

@RoutePage()
class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Scanner')),
      body: BlocConsumer<ScannerCubit, ScannerState>(
        listener: (context, state) {
          if (state is ScannerSuccess) {
            // 결과가 나오면 상세 페이지로 이동
            context.router.push(
              DetailRoute(
                name: state.product.name,
                category: state.product.category,
                price: state.product.price,
              ),
            );
          } else if (state is ScannerError) {
            // 에러 발생 시 스낵바 표시
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is ScannerLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: "QR 코드 입력 (예: QR:001)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<ScannerCubit>().scan(controller.text);
                  },
                  child: const Text("스캔하기"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
