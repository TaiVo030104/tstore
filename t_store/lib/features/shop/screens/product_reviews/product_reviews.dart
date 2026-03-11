import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/appbar/appbar.dart';
import 'package:tstore/common/widgets/products/ratings/rating_indicator.dart';
import 'package:tstore/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';
import 'package:tstore/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:tstore/utils/constants/sizes.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const TAppBar(
          title: Text('Reviews & Ratings'),
        ),
        body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                      'Ratings and reviews are verified and are from people who use the ame type of device that you use'),
                  const SizedBox(height: TSizes.spaceBtwItems),
                  TOverallProductRating(),
                  TRatingBarIndicator(rating: 3.5),
                  Text('12.611', style: Theme.of(context).textTheme.bodySmall),
                  SizedBox(height: TSizes.spaceBtwSections),
                  UserReviewCard(),
                  UserReviewCard(),
                  UserReviewCard(),
                  UserReviewCard(),
                ],
              )),
        ));
  }
}
