import 'package:flutter/material.dart';
import 'package:tstore/common/widgets/brand/t_brand_card.dart';
import 'package:tstore/common/widgets/layouts/grid_layout.dart';
import 'package:tstore/common/widgets/texts/section_heading.dart';
import 'package:tstore/utils/constants/sizes.dart';

class TSortableProducts extends StatelessWidget {
  const TSortableProducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TSectionHeading(title: 'Brands'),
        const SizedBox(height: TSizes.spaceBtwItems),
        TGridLayout(
            itemCount: 10,
            mainAxisExtent: 80,
            itemBuilder: (context, index) => TBrandCard(
                  showBorder: true,
                  onTap: () {},
                ))
      ],
    );
  }
}
