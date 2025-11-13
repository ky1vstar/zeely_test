import 'package:get/get.dart';
import 'package:zeely_test/data/repos/avatars/avatars_repo_impl.dart';
import 'package:zeely_test/domain/repos/avatars_repo.dart';
import 'package:zeely_test/domain/use_cases/get_avatars_use_case.dart';

class RootBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<AvatarsRepo>(AvatarsRepoImpl(), permanent: true);
    Get.put<GetAvatarsUseCase>(GetAvatarsUseCase(Get.find()));
  }
}
