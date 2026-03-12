import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/core/function/rtolPage.dart';
import 'package:e_commerce/view/screen/baseApp.dart';
import 'package:e_commerce/view/screen/auth/login/loginPage.dart';
import 'package:e_commerce/view/screen/auth/signUp/signUpPage.dart';
import 'package:e_commerce/view/screen/auth/forgetPass/forgetPassword.dart';
import 'package:e_commerce/view/screen/auth/Verification/VerificationPage.dart';
import 'package:e_commerce/view/screen/auth/resetPass/resetPass.dart';
import 'package:e_commerce/view/screen/cart/cartPage.dart';
import 'package:e_commerce/view/screen/cart/checkout/payment/paymentPage.dart';
import 'package:e_commerce/view/screen/cart/checkout/personalInfo/checkoutPersonalDetails.dart';
import 'package:e_commerce/view/screen/cart/checkout/shippingPage/ShippingPage.dart';
import 'package:e_commerce/view/screen/favorites/favoritesPage.dart';
import 'package:e_commerce/view/screen/home/homePage.dart';
import 'package:e_commerce/view/screen/home/allcatigory/allCaegories.dart';
import 'package:e_commerce/view/screen/home/mainCat/subMainCat.dart';
import 'package:e_commerce/view/screen/home/widgets/allBrands.dart';
import 'package:e_commerce/view/screen/home/widgets/allproductPage.dart';
import 'package:e_commerce/view/screen/notification/notificationPage.dart';
import 'package:e_commerce/view/screen/home/mainCat/mainCat.dart';
import 'package:e_commerce/view/screen/product/productPage.dart';
import 'package:e_commerce/view/screen/searchPage/searchPage.dart';
import 'package:e_commerce/view/screen/userProfile/aboutUs/aboutUsPage.dart';
import 'package:e_commerce/view/screen/userProfile/contactUs/contactUsPage.dart';
import 'package:e_commerce/view/screen/userProfile/faq/faqPage.dart';
import 'package:e_commerce/view/screen/userProfile/privacyPolicy/privacyPolicyPage.dart';
import 'package:e_commerce/view/screen/userProfile/profilePage.dart';
import 'package:e_commerce/view/screen/userProfile/editProfile/editProfilePage.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderHistoryPage.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/orderDetailsPage.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/paymentMethodsPage.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/addCard/addCardPage.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/savedAdress.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/add&editAdress/addEditAdress.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changeEmail/changeEmailPage.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changelanguage/changeLanguage.dart';
import 'package:e_commerce/view/screen/userProfile/settings/settingsPage.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changPassword/changePasswordPage.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    // Auth routes
    GoRoute(
      name: AppRoutes.login,
      path: AppRoutes.login,
      pageBuilder: (context, state) => rightToLeftPage(LoginPage(), state),
    ),
    GoRoute(
      name: AppRoutes.signUpPage,
      path: AppRoutes.signUpPage,
      pageBuilder: (context, state) => rightToLeftPage(SignUpPage(), state),
    ),
    GoRoute(
      name: AppRoutes.forgetpass,
      path: AppRoutes.forgetpass,
      pageBuilder: (context, state) => rightToLeftPage(ForgetPassword(), state),
      routes: [
        GoRoute(
          name: AppRoutes.verificationPage,
          path: AppRoutes.verificationPage,
          pageBuilder: (context, state) =>
              rightToLeftPage(VerificationPage(), state),
          routes: [
            GoRoute(
              name: AppRoutes.resetPasswordPage,
              path: AppRoutes.resetPasswordPage,
              pageBuilder: (context, state) =>
                  rightToLeftPage(ResetPasswordPage(), state),
            ),
          ],
        ),
      ],
    ),

    GoRoute(
      name: AppRoutes.searchPage,
      path: AppRoutes.searchPage,
      pageBuilder: (context, state) =>
          rightToLeftPage(const SearchPage(), state),
    ),

    // BaseApp with tabs
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          BaseApp(navigationShell: navigationShell),
      branches: [
        // Home tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.homepage,
              path: AppRoutes.homepage,
              pageBuilder: (context, state) =>
                  rightToLeftPage(HomePage(), state),
              routes: [
                GoRoute(
                  name: AppRoutes.mainCat,
                  path: AppRoutes.mainCat,
                  pageBuilder: (context, state) =>
                      rightToLeftPage(MainCat(), state),
                ),
                GoRoute(
                  name: AppRoutes.allProductPage,
                  path: AppRoutes.mainCat,
                  pageBuilder: (context, state) =>
                      rightToLeftPage(AllProductPage(), state),
                ),
                GoRoute(
                  name: AppRoutes.subMainCat,
                  path: AppRoutes.subMainCat,
                  pageBuilder: (context, state) {
                    final id = state.extra as int;
                    return rightToLeftPage(SubMainCat(categoryId: id), state);
                  },
                ),

                GoRoute(
                  name: AppRoutes.productPage,
                  path: AppRoutes.productPage,
                  pageBuilder: (context, state) =>
                      rightToLeftPage(ProductPage(), state),
                ),
                GoRoute(
                  name: AppRoutes.allBrands,
                  path: AppRoutes.allBrands,
                  pageBuilder: (context, state) =>
                      rightToLeftPage(AllBrands(), state),
                ),
                GoRoute(
                  name: AppRoutes.allCategories,
                  path: AppRoutes.allCategories,
                  pageBuilder: (context, state) =>
                      rightToLeftPage(AllCategories(), state),
                  routes: [
                    GoRoute(
                      name: 'product',
                      path: AppRoutes.mainCat,
                      pageBuilder: (context, state) =>
                          rightToLeftPage(MainCat(), state),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        // Favorites tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.favoritesPage,
              path: AppRoutes.favoritesPage,
              pageBuilder: (context, state) =>
                  rightToLeftPage(FavoritesPage(), state),
            ),
          ],
        ),
        // Notification tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.notificationPage,
              path: AppRoutes.notificationPage,
              pageBuilder: (context, state) =>
                  rightToLeftPage(const NotificationPage(), state),
            ),
          ],
        ),
        // Profile tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.profilepage,
              path: AppRoutes.profilepage,
              pageBuilder: (context, state) =>
                  rightToLeftPage(ProfilePage(), state),
              routes: [
                GoRoute(
                  name: AppRoutes.editProfile,
                  path: 'edit-profile',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const EditProfile(), state),
                ),
                GoRoute(
                  name: AppRoutes.orderHistoryPage,
                  path: 'order-history',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const OrderHistoryPage(), state),
                  routes: [
                    GoRoute(
                      name: AppRoutes.orderDetailsPage,
                      path: 'order-details',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(const OrderDetailsPage(), state),
                    ),
                  ],
                ),
                GoRoute(
                  name: AppRoutes.paymentMethodsPage,
                  path: 'payment-methods',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const PaymentMethodsPage(), state),
                  routes: [
                    GoRoute(
                      name: AppRoutes.addCardPage,
                      path: 'add-card',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(const AddCardPage(), state),
                    ),
                  ],
                ),
                GoRoute(
                  name: AppRoutes.savedAdress,
                  path: 'saved-address',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const SavedAdress(), state),
                  routes: [
                    GoRoute(
                      name: AppRoutes.addEditAdress,
                      path: 'add-edit-address',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(const AddEditAdress(), state),
                    ),
                  ],
                ),
                GoRoute(
                  name: AppRoutes.settingsPage,
                  path: 'settings',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const SettingsPage(), state),
                  routes: [
                    GoRoute(
                      name: AppRoutes.changePasswordPage,
                      path: 'change-password',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(const ChangePasswordPage(), state),
                    ),
                    GoRoute(
                      name: AppRoutes.changeemailPage,
                      path: 'change-email',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(const ChangeemailPage(), state),
                    ),
                    GoRoute(
                      name: AppRoutes.changeLanguage,
                      path: 'change-language',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(const ChangeLanguage(), state),
                    ),
                  ],
                ),
                GoRoute(
                  name: AppRoutes.aboutusPage,
                  path: 'aboutus',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const AboutusPage(), state),
                ),
                GoRoute(
                  name: AppRoutes.privacyPolicyPage,
                  path: 'PrivacyPolicyPage',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const PrivacyPolicyPage(), state),
                ),
                GoRoute(
                  name: AppRoutes.faqPage,
                  path: 'FaqPage',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(const FaqPage(), state),
                ),
                GoRoute(
                  name: AppRoutes.contactusPage,
                  path: 'ContactusPage',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(ContactusPage(), state),
                ),
              ],
            ),
          ],
        ),
        // Cart tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.cartPage,
              path: AppRoutes.cartPage,
              pageBuilder: (context, state) =>
                  rightToLeftPage(const CartPage(), state),
              routes: [
                GoRoute(
                  name: AppRoutes.checkoutPage,
                  path: 'Checkout',
                  pageBuilder: (context, state) =>
                      rightToLeftPage(CheckoutPersonalDetails(), state),
                  routes: [
                    GoRoute(
                      name: AppRoutes.shippingPage,
                      path: 'Shipping',
                      pageBuilder: (context, state) =>
                          rightToLeftPage(ShippingPage(), state),
                      routes: [
                        GoRoute(
                          name: AppRoutes.paymentPage,
                          path: 'Shipping',
                          pageBuilder: (context, state) =>
                              rightToLeftPage(PaymentPage(), state),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
