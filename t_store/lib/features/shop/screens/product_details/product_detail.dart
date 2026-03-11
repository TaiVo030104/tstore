import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:tstore/common/widgets/texts/section_heading.dart';
import 'package:tstore/features/shop/models/product_model.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:tstore/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:tstore/utils/constants/sizes.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: TBottomAddToCart(),
        body: SingleChildScrollView(
            child: Column(children: [
          TProductImageSlider(),
          Padding(
              padding: EdgeInsets.only(
                  right: TSizes.defaultSpace,
                  left: TSizes.defaultSpace,
                  bottom: TSizes.defaultSpace),
              child: Column(
                children: [
                  TRatingAndShare(),
                  TProductMetaData(),
                  TProductAttributes(),
                  const SizedBox(height: TSizes.spaceBtwSections),
                  SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                          onPressed: () {}, child: Text('Checkout'))),
                  TSectionHeading(title: 'Description'),
                  SizedBox(height: TSizes.spaceBtwItems),
                  ReadMoreText(
                    'This is a Product description for Blue Nike Sleeve less vest. There are more things to add but i dont know what to add',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'Show more',
                    trimExpandedText: 'Less',
                    moreStyle:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                    lessStyle:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwSections),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TSectionHeading(
                          title: 'Review(199)', showActionButton: false),
                      IconButton(
                          icon: Icon(Iconsax.arrow_right_3, size: 18),
                          onPressed: () async {
                            await Get.to(() => const ProductReviewsScreen());
                          }),
                    ],
                  ),
                  SizedBox(height: TSizes.spaceBtwSections),
                ],
              ))
        ])));
  }
}
