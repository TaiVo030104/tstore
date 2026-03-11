import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/brand/t_brand_card.dart';
import 'package:tstore/common/widgets/products/product_cards/rounded_container.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TBrandShowcase extends StatelessWidget {
  const TBrandShowcase({
    super.key,
    required this.images,
  });
  final List<String> images;
  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
        backgroundColor: Colors.transparent,
        borderColor: TColors.darkGrey,
        showBorder: true,
        margin: const EdgeInsets.only(bottom: TSizes.spaceBtwItems),
        radius: 0.0,
        child: Column(
          children: [
            TBrandCard(showBorder: false),
            const SizedBox(height: TSizes.spaceBtwItems),
            Row(
              children: images
                  .map((image) => brandTopProductImageWidget(image, context))
                  .toList(),
            )
          ],
        ));
  }

  Widget brandTopProductImageWidget(String image, context) {
    return Expanded(
      child: TRoundedContainer(
          height: 100,
          backgroundColor: THelperFunctions.isDarkMode(context)
              ? TColors.darkGrey
              : TColors.light,
          margin: const EdgeInsets.only(right: TSizes.sm),
          padding: const EdgeInsets.all(TSizes.md),
          showBorder: false,
          child: Image(
              fit: BoxFit.contain, image: AssetImage(TImages.productImage13))),
    );
  }
}
