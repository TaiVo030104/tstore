import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/products/cart/add_remove_button.dart';
import 'package:tstore/common/widgets/products/cart/cart_item.dart';
import 'package:tstore/features/shop/screens/product_details/widgets/product_price_text.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TCartItems extends StatelessWidget {
  const TCartItems(
      {super.key,
      this.showAddRemoveButton = true,
      required bool showAddRemoveButtons});
  final bool showAddRemoveButton;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (_, __) =>
          const SizedBox(height: TSizes.spaceBtwSections),
      itemCount: 10,
      shrinkWrap: true,
      itemBuilder: (_, index) => Column(
        children: [
          TCartItem(),
          if (showAddRemoveButton) SizedBox(height: TSizes.spaceBtwItems),
          if (showAddRemoveButton)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const SizedBox(width: 70),
                    TProductQuantityWithAddRemove(),
                  ],
                ),
                TProductPriceText(price: '256'),
              ],
            )
        ],
      ),
    );
  }
}
