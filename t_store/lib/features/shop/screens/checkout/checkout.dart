import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tstore/common/widgets/appbar/appbar.dart';
import 'package:tstore/common/widgets/products/cart/coupon_widget.dart';
import 'package:tstore/common/widgets/products/product_cards/rounded_container.dart';
import 'package:tstore/common/widgets/success_screen/success_screen.dart';
import 'package:tstore/core/utils/helpers/helper_functions.dart';
import 'package:tstore/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:tstore/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:tstore/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:tstore/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:tstore/navigation_menu.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/image_strings.dart';
import 'package:tstore/utils/constants/sizes.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
        appBar: TAppBar(
          showBackArrow: true,
          title: Text(
            'Order Review',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                const TCartItems(showAddRemoveButtons: false),
                const SizedBox(height: TSizes.spaceBtwSections),
                TCouponCode(),
                const SizedBox(height: TSizes.spaceBtwSections),
                TRoundedContainer(
                    backgroundColor: dark ? TColors.black : TColors.white,
                    showBorder: true,
                    child: Column(
                      children: [
                        TBillingAmountSection(),
                        const SizedBox(height: TSizes.spaceBtwItems),
                        const Divider(),
                        const SizedBox(height: TSizes.spaceBtwItems),
                        TBillingPaymentSection(),
                        const SizedBox(height: TSizes.spaceBtwItems),
                        TBillingAddressSection(),
                      ],
                    ))
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: ElevatedButton(
              onPressed: () => Get.to(() => SuccessScreen(
                  image: TImages.successfulPaymentIcon,
                  title: 'Payment Successful',
                  subTitle: 'Your order has been placed successfully',
                  onPressed: () => Get.offAll(() => const NavigationMenu()))),
              child: Text('Checkout \$256.0')),
        ));
  }
}
