import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tstore/common/widgets/image_text_widgets/vertical_image_text.dart';
import 'package:tstore/common/widgets/shimmers/category_shimmer.dart';
import 'package:tstore/features/shop/controllers/category_controller.dart';
import 'package:tstore/features/shop/screens/sub_category/sub_category.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.put(CategoryController());
    return Obx(() {
      if (categoryController.isLoading.value) {
        return const TCategoryShimer();
      }

      if (categoryController.allCategories.isEmpty) {
        return Center(
          child: Text('No categories found',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .apply(color: Colors.white)),
        );
      }
      return SizedBox(
        height: 80,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categoryController.featuredCategories.length,
          itemBuilder: (_, index) {
            final category = categoryController.featuredCategories[index];
            return TVerticalImageText(
              image: category.image,
              title: category.name,
              onTap: () => Get.to(() => const SubCategoriesScreen()),
            );
          },
        ),
      );
    });
  }
}
