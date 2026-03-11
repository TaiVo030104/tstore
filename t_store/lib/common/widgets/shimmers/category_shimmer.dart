import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:tstore/common/widgets/shimmers/shimmer.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TCategoryShimer extends StatelessWidget {
  const TCategoryShimer({
    super.key,
    this.itemCount = 6,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 80,
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: itemCount,
          scrollDirection: Axis.horizontal,
          separatorBuilder: (_, __) =>
              const SizedBox(width: TSizes.spaceBtwItems),
          itemBuilder: (_, __) {
            return const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TShimmerEffect(width: 55, height: 55, radius: 55),
                SizedBox(height: TSizes.spaceBtwItems / 2),
                TShimmerEffect(width: 55, height: 8)
              ],
            );
          },
        ));
  }
}
