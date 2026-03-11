import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tstore/common/widgets/appbar/appbar.dart';
import 'package:tstore/features/personalization/screens/address/widgets/single_address.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/sizes.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: TColors.primary,
          onPressed: () => Get.to(() => const AddNewAddressScreen()),
          child: const Icon(Icons.add, color: TColors.white),
        ),
        appBar: TAppBar(
            showBackArrow: true,
            title: Text('Address',
                style: Theme.of(context).textTheme.headlineSmall)),
        body: const SingleChildScrollView(
            child: Padding(
                padding: EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                    TSingleAddress(selectedAddress: false),
                    TSingleAddress(selectedAddress: true)
                  ],
                ))));
  }
}
