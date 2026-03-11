import 'package:get/get.dart';
import 'package:tstore/common/widgets/loaders/circular_loader.dart';
import 'package:tstore/data/repositories/banners/banner_repository.dart';
import 'package:tstore/features/shop/models/banner_model.dart';

class BannerController extends GetxController {
  final carouseCurrntIndex = 0.obs;
  final isLoading = false.obs;
  final RxList<BannerModel> banners = <BannerModel>[].obs;

  get carousalCurrentIndex => null;
  void onInit() {
    fetchBanners();
    super.onInit();
  }

  void updatePageIndicator(index) {
    carouseCurrntIndex.value = index;
  }

  Future<void> fetchBanners() async {
    try {
      isLoading.value = true;
      final bannerRepo = Get.put(BannerRepository());
      final banners = await bannerRepo.getAllBanners();
      this.banners.assignAll(banners);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
