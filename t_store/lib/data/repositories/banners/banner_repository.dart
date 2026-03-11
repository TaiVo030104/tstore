import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tstore/features/shop/models/banner_model.dart';
import 'package:tstore/utils/exceptions/firebase_exceptions.dart';
import 'package:tstore/utils/exceptions/format_exceptions.dart';
import 'package:tstore/utils/exceptions/platform_exceptions.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();
  final _db = FirebaseFirestore.instance;

  Future<List<BannerModel>> getAllBanners() async {
    try {
      final result =
          await _db.collection('Banner').where('Active', isEqualTo: true).get();
      final list = result.docs
          .map((DocumentSnapshot) => BannerModel.fromSnapshot(DocumentSnapshot))
          .toList();

      print("Documents found: ${result.docs.length}");
      return list;
    } on FirebaseException catch (e) {
      throw TFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const TFormatException();
    } on PlatformException catch (e) {
      throw TPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }
}
