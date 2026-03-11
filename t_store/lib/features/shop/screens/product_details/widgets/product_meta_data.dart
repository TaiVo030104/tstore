import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/images/t_circular_image.dart';
import 'package:tstore/common/widgets/products/product_cards/rounded_container.dart';
import 'package:tstore/common/widgets/texts/product_title_text.dart';
import 'package:tstore/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_price_text.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/enums.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TProductMetaData extends StatelessWidget {
  const TProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(
        children: [
          TRoundedContainer(
            backgroundColor: TColors.secondary,
            showBorder: false,
            padding: const EdgeInsets.symmetric(
                horizontal: TSizes.sm, vertical: TSizes.xs),
            radius: TSizes.sm,
            child: Text('25%',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .apply(color: TColors.black)),
          ),
          const SizedBox(width: TSizes.spaceBtwItems),
          Text('\$250',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall!
                  .apply(decoration: TextDecoration.lineThrough)),
          const SizedBox(width: TSizes.spaceBtwItems),
          TProductPriceText(
            price: '199',
            isLarge: true,
          ),
        ],
      ),
      const SizedBox(height: TSizes.spaceBtwItems / 1.5),
      const TProductTitleText(title: 'Green Nike Sports Shirt'),
      const SizedBox(height: TSizes.spaceBtwItems / 1.5),
      Row(children: [
        const TProductTitleText(title: 'Status'),
        const SizedBox(width: TSizes.spaceBtwItems),
        Text(
          'In Stock',
          style: Theme.of(context).textTheme.titleMedium,
        )
      ]),
      const SizedBox(height: TSizes.spaceBtwItems / 1.5),
      Row(
        children: [
          TCircularImage(
            image: TImages.beautyIcon,
            width: 32,
            height: 32,
            overlayColor: isDarkMode ? TColors.white : TColors.black,
          ),
          TBrandTitleWithVerifiedIcon(
            title: 'Nike',
            brandTextSize: TextSizes.medium,
          ),
        ],
      )
    ]);
  }
}
