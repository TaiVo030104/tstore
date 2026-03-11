import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/images/t_rounded_image.dart';
import 'package:tstore/common/widgets/texts/product_title_text.dart';
import 'package:tstore/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TCartItem extends StatelessWidget {
  const TCartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TRoundedImage(
          imageUrl: TImages.productImage11,
          width: 60,
          height: 60,
          padding: EdgeInsets.all(TSizes.sm),
          backgroundColor: THelperFunctions.isDarkMode(context)
              ? TColors.darkerGrey
              : TColors.light,
        ),
        const SizedBox(width: TSizes.spaceBtwItems),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TBrandTitleWithVerifiedIcon(title: 'Nike'),
            Flexible(
              child: const TProductTitleText(title: 'Air Max 270', maxLines: 1),
            ),
            Text.rich(TextSpan(children: [
              TextSpan(
                  text: 'Color: ',
                  style: Theme.of(context).textTheme.bodySmall),
            ]))
          ],
        )
      ],
    );
  }
}
