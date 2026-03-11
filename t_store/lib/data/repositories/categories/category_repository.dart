import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tstore/data/repositories/categories/firebase_storage_service.dart';
import 'package:tstore/features/shop/models/category_model.dart';
import 'package:tstore/utils/exceptions/firebase_exceptions.dart';
import 'package:tstore/utils/exceptions/platform_exceptions.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  Future<List<CategoryModel>> getAllCtegories() async {
    try {
      final snapshot = await _db.collection('Categories').get();
      final list = snapshot.docs
          .map((doucment) => CategoryModel.fromSnapshot(doucment))
          .toList();
      return list;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again.';
    }
  }

  Future<void> uploadDummyData(List<CategoryModel> categories) async {
    try {
      final storage = Get.put(TFirebaseStorageService());

      for (var category in categories) {
        final file = await storage.getImageDataFromAssets(category.image);

        final url =
            await storage.uploadImageData('categories', file, category.name);

        category.image = url;

        await _db
            .collection("categories")
            .doc(category.id)
            .set(category.toJson());
      }
    } on FirebaseException catch (e) {
      throw 'FirebaseException ${e.code}: ${e.message}';
    } on PlatformException catch (e) {
      throw 'PlatformException ${e.code}: ${e.message}';
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }
}
