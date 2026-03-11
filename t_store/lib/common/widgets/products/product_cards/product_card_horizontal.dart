import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tstore/common/widgets/icons/t_circular_icon.dart';
import 'package:tstore/common/widgets/images/t_rounded_image.dart';
import 'package:tstore/common/widgets/products/product_cards/rounded_container.dart';
import 'package:tstore/common/widgets/texts/product_title_text.dart';
import 'package:tstore/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:tstore/core/utils/constants/shadow_styles.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_price_text.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TProductCardHorizontal extends StatelessWidget {
  const TProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Container(
        width: 310,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [TShadowStyle.verticalProductCardShadow],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark ? TColors.darkGrey : TColors.softGrey,
        ),
        child: Row(
          children: [
            TRoundedContainer(
                height: 120,
                backgroundColor: dark ? TColors.dark : TColors.light,
                showBorder: false,
                child: Stack(
                  children: [
                    TRoundedImage(
                      imageUrl: TImages.productImage11,
                      applyImageRadius: true,
                    ),
                    Positioned(
                        top: 12,
                        child: TRoundedContainer(
                            radius: TSizes.sm,
                            padding:
                                EdgeInsets.symmetric(horizontal: TSizes.sm),
                            backgroundColor: TColors.secondary.withOpacity(0.8),
                            showBorder: false,
                            child: Text('25%',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .apply(color: TColors.black)))),
                    Positioned(
                        top: 0,
                        right: 0,
                        child: TCircularIcon(
                            icon: Iconsax.heart5, color: Colors.red))
                  ],
                )),
            SizedBox(
              width: 172,
              child: Padding(
                padding: const EdgeInsets.only(top: TSizes.sm, left: TSizes.sm),
                child: Column(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TProductTitleText(
                          title: 'Green Nike Half Sleeves Shirt',
                          smallSize: true,
                        ),
                        SizedBox(height: TSizes.spaceBtwItems / 2),
                        TBrandTitleWithVerifiedIcon(title: 'Nike'),
                      ],
                    ),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                            child: const TProductPriceText(
                                price: '256.0 -  25689.6')),
                        Container(
                          decoration: const BoxDecoration(
                            color: TColors.dark,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(TSizes.cardRadiusMd),
                              bottomRight:
                                  Radius.circular(TSizes.productImageRadius),
                            ),
                          ),
                          child: const SizedBox(
                            width: TSizes.iconLg * 1.2,
                            height: TSizes.iconLg * 1.2,
                            child: Center(
                              child: Icon(Iconsax.add, color: TColors.white),
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ));
  }
}
