import 'package:get_it/get_it.dart';

import '../../data/mock_repository.dart';
import '../../domain/repositories/repository.dart';
import '../../domain/usecases/validate_and_scan_qrcode_usecase.dart';
import '../../domain/usecases/validate_and_scan_usecase.dart';


final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerLazySingleton<Repository>(() => MockRepository());
  getIt.registerFactory(() => ValidateAndScanUseCase(getIt<Repository>()));
  getIt.registerFactory(() => ValidateAndScanQRCodeUseCase(getIt<Repository>()));
}