import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/products/product_cards/rounded_container.dart';
import 'package:tstore/common/widgets/texts/product_title_text.dart';
import 'package:tstore/common/widgets/texts/section_heading.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/common/widgets/chips/choice_chip.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_price_text.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TProductAttributes extends StatelessWidget {
  const TProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Column(children: [
      TRoundedContainer(
          padding: const EdgeInsets.all(TSizes.md),
          backgroundColor: dark ? TColors.darkGrey : TColors.grey,
          showBorder: false,
          child: Column(children: [
            Row(children: [
              TSectionHeading(title: 'Variation', showActionButton: false),
              SizedBox(width: TSizes.spaceBtwItems),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TProductTitleText(
                    title: 'Price',
                    smallSize: true,
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('\$25',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .apply(decoration: TextDecoration.lineThrough)),
                      SizedBox(width: TSizes.spaceBtwItems),
                      TProductPriceText(price: '20'),
                    ],
                  ),
                  Row(
                    children: [
                      TProductTitleText(
                        title: 'Stock: ',
                        smallSize: true,
                      ),
                      Text('In Stock',
                          style: Theme.of(context).textTheme.titleMedium),
                    ],
                  )
                ],
              )
            ]),
            TProductTitleText(
                title:
                    'This is the Description of the product and it can be upto max 4 lines',
                smallSize: true,
                maxLines: 4)
          ])),
      const SizedBox(height: TSizes.spaceBtwItems),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TSectionHeading(title: 'Colors', showActionButton: false),
          SizedBox(height: TSizes.spaceBtwItems / 2),
          Wrap(
            spacing: 0,
            children: [
              TChoiceChip(
                  text: 'Green', selected: true, onSelected: (value) {}),
              TChoiceChip(text: 'Blue', selected: true, onSelected: (value) {}),
              TChoiceChip(
                  text: 'Yellow', selected: true, onSelected: (value) {}),
            ],
          )
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TSectionHeading(title: 'Size', showActionButton: false),
          SizedBox(height: TSizes.spaceBtwItems / 2),
          Wrap(
            spacing: 0,
            children: [
              TChoiceChip(
                  text: 'EU 34', selected: true, onSelected: (value) {}),
              TChoiceChip(
                  text: 'EU 36', selected: true, onSelected: (value) {}),
              TChoiceChip(
                  text: 'EU 38', selected: true, onSelected: (value) {}),
            ],
          )
        ],
      )
    ]);
  }
}
