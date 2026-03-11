import 'package:tstore/features/authentication/screens/login/login.dart';
import 'package:tstore/features/authentication/screens/onboarding/onboarding.dart';
import 'package:tstore/features/authentication/screens/signup/signup.dart';
import 'package:get/get.dart';
import 'package:tstore/features/authentication/screens/signup/verify_email.dart';
import 'package:tstore/features/authentication/screens/store/store.dart';
import 'package:tstore/features/authentication/screens/wishlist/wishlist.dart';
import 'package:tstore/features/personalization/screens/profile/profile.dart';
import 'package:tstore/features/personalization/screens/settings/settings.dart';
import 'package:tstore/features/shop/screens/cart/cart.dart';
import 'package:tstore/features/shop/screens/checkout/checkout.dart';
import 'package:tstore/features/shop/screens/home/home.dart';
import 'package:tstore/features/shop/screens/order/order.dart';
import 'package:tstore/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:tstore/routes/routes.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: TRoutes.home, page: () => const HomeScreen()),
    GetPage(name: TRoutes.store, page: () => const StoreScreen()),
    GetPage(name: TRoutes.favourites, page: () => const FavouriteScreen()),
    GetPage(name: TRoutes.settings, page: () => const SettingsScreen()),
    GetPage(
        name: TRoutes.productReviews, page: () => const ProductReviewsScreen()),
    GetPage(name: TRoutes.order, page: () => const OrderScreen()),
    GetPage(name: TRoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: TRoutes.cart, page: () => const CartScreen()),
    GetPage(name: TRoutes.userProfile, page: () => const ProfileScreen()),
    GetPage(name: TRoutes.signup, page: () => const SignupScreen()),
    GetPage(name: TRoutes.verifyEmail, page: () => const VerifyEmailScreen()),
    GetPage(name: TRoutes.signIn, page: () => const LoginScreen()),
    GetPage(name: TRoutes.onBoarding, page: () => const OnBoardingScreen()),
  ];
}
