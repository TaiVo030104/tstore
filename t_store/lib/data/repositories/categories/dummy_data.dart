import 'package:tstore/data/model/user_model.dart';
import 'package:tstore/features/shop/models/banner_model.dart';
import 'package:tstore/features/shop/models/category_model.dart';
import 'package:tstore/routes/routes.dart';
import 'package:tstore/utils/constants/image_strings.dart';

class TDummyData {
  /// -- Banners
  static final List<BannerModel> banners = [
    BannerModel(
        imageUrl: TImages.banner1, targetScreen: TRoutes.order, active: false),
    BannerModel(
        imageUrl: TImages.banner2, targetScreen: TRoutes.cart, active: true),
    BannerModel(
        imageUrl: TImages.banner3,
        targetScreen: TRoutes.favourites,
        active: true),
    BannerModel(
        imageUrl: TImages.banner4, targetScreen: TRoutes.search, active: true),
    BannerModel(
        imageUrl: TImages.banner5,
        targetScreen: TRoutes.settings,
        active: true),
    BannerModel(
        imageUrl: TImages.banner6,
        targetScreen: TRoutes.userAddress,
        active: true),
    BannerModel(
        imageUrl: TImages.banner8,
        targetScreen: TRoutes.checkout,
        active: false),
  ];

  /// -- User
  static final UserModel user = UserModel(
    firstName: 'Coding',
    lastName: 'with T',
    email: 'support@codingwitht.com',
    phoneNumber: '+14155552671',
    profilePicture: TImages.user,
    id: '',
    username: '',
  );

  // static final CartModel cart = CartModel(
  //   cartId: '001',
  //   items: [
  //     CartItemModel(
  //       productId: '001',
  //       variationId: '1',
  //       quantity: 1,
  //       title: products[0].title,
  //       image: products[0].thumbnail,
  //       brandName: products[0].brand!.name,
  //       price: products[0].productVariations![0].price,
  //       selectedVariation: products[0].productVariations![0].attributeValues,
  //     ),
  //     CartItemModel(
  //       productId: '002',
  //       variationId: '1',
  //       quantity: 1,
  //       title: products[1].title,
  //       image: products[1].thumbnail,
  //       brandName: products[1].brand!.name,
  //       price: products[1].productVariations![0].price,
  //       selectedVariation: products[1].productVariations![0].attributeValues,
  //     ),
  //   ],
  // );
  // static final List<OrderModel> orders = [
  //   OrderModel(
  //     id: 'CWT0012',
  //     status: OrderStatus.processing,
  //     items: cart.items,
  //     totalAmount: 265,
  //     orderDate: DateTime(2023, 09, 01),
  //     deliveryDate: DateTime(2023, 09, 09),
  //   ),
  //   OrderModel(
  //     id: 'CWT0025',
  //     status: OrderStatus.shipped,
  //     items: cart.items,
  //     totalAmount: 569,
  //     orderDate: DateTime(2023, 09, 10),
  //     deliveryDate: DateTime(2023, 09, 17),
  //   ),
  // ];
  static final List<CategoryModel> categories = [
    CategoryModel(
        id: '1',
        image: TImages.furnitureIcon,
        name: 'Sports',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '5',
        image: TImages.furnitureIcon,
        name: 'Furniture',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '2',
        image: TImages.furnitureIcon,
        name: 'Electronics',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '3',
        image: TImages.furnitureIcon,
        name: 'Clothes',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '4',
        image: TImages.furnitureIcon,
        name: 'Animals',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '6',
        image: TImages.furnitureIcon,
        name: 'Shoes',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '7',
        image: TImages.furnitureIcon,
        name: 'Cosmetics',
        isFeatured: true,
        parentId: ''),
    CategoryModel(
        id: '14',
        image: TImages.furnitureIcon,
        name: 'Jewelry',
        isFeatured: true,
        parentId: ''),
  ];
}
