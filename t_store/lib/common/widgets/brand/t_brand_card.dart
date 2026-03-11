import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/images/t_circular_image.dart';
import 'package:tstore/common/widgets/products/product_cards/rounded_container.dart';
import 'package:tstore/common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TBrandCard extends StatelessWidget {
  const TBrandCard({
    super.key,
    required this.showBorder,
    this.onTap,
  });
  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {},
      child: TRoundedContainer(
        padding: const EdgeInsets.all(TSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        radius: 0.0,
        borderColor: Colors.transparent,
        child: Row(
          children: [
            Flexible(
              child: TCircularImage(
                isNetworkImage: false,
                image: TImages.vehicleIcon,
                backgroundColor: Colors.transparent,
                overlayColor: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(width: TSizes.spaceBtwItems / 2),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TBrandTitleWithVerifiedIcon(
                    title: 'Nike',
                    maxLines: 1,
                    textColor: Theme.of(context).textTheme.headlineSmall!.color,
                    iconColor: TColors.primary,
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: TSizes.xs),
                  Text(
                    '256 products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
