import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tstore/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:tstore/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:tstore/common/widgets/layouts/grid_layout.dart';
import 'package:tstore/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:tstore/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:tstore/common/widgets/texts/section_heading.dart';
import 'package:tstore/features/authentication/screens/all_products/all_products.dart';
import 'package:tstore/features/shop/controllers/product_controller.dart';
import 'package:tstore/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:tstore/features/shop/screens/home/widgets/home_categories.dart';
import 'package:tstore/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            TPrimaryHeaderContainer(
                child: Column(children: [
              THomeAppBar(),
              SizedBox(height: TSizes.spaceBtwItems),
              TSearchContainer(text: 'Search in Store'),
              SizedBox(height: TSizes.spaceBtwItems),
              Padding(
                  padding: const EdgeInsets.only(left: TSizes.defaultSpace),
                  child: Column(
                    children: [
                      TSectionHeading(
                        title: 'Popular Categories',
                        showActionButton: false,
                        textColor: TColors.white,
                      ),
                      const SizedBox(height: TSizes.spaceBtwItems),
                      THomeCategories(),
                      SizedBox(height: TSizes.spaceBtwSections),
                    ],
                  ))
            ])),
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                children: [
                  TPromoSlider(),
                  TSectionHeading(
                      title: 'Popular Products',
                      onPressed: () => Get.to(() => const AllProducts())),
                  SizedBox(height: TSizes.spaceBtwSections),
                  Obx(() {
                    if (controller.isLoading.value) {
                      return const TVerticalProductShimmer();
                    }
                    if (controller.featuredProducts.isEmpty) {
                      return Center(
                        child: Text(
                          'No Data Found!',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      );
                    }

                    return TGridLayout(
                      itemCount: controller.featuredProducts.length,
                      itemBuilder: (context, index) => TProductCardVertical(
                        product: controller.featuredProducts[index],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
