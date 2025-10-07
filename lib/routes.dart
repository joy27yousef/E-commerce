// import 'package:e_commerce/core/constant/AppRoutes.dart';
// import 'package:e_commerce/view/screen/auth/Verification/VerificationPage.dart';
// import 'package:e_commerce/view/screen/auth/forgetPass/forgetPassword.dart';
// import 'package:e_commerce/view/screen/auth/login/loginPage.dart';
// import 'package:e_commerce/view/screen/auth/resetPass/resetPass.dart';
// import 'package:e_commerce/view/screen/auth/signUp/signUpPage.dart';
// import 'package:e_commerce/view/screen/baseApp.dart';
// import 'package:e_commerce/view/screen/allCaegories.dart';
// import 'package:e_commerce/view/screen/userProfile/editProfile/editProfilePage.dart';
// import 'package:e_commerce/view/screen/home/homePage.dart';
// import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/orderDetailsPage.dart';
// import 'package:e_commerce/view/screen/userProfile/orderHistory/orderHistoryPage.dart';
// import 'package:e_commerce/view/screen/userProfile/paymentMethods/addCard/addCardPage.dart';
// import 'package:e_commerce/view/screen/userProfile/paymentMethods/paymentMethodsPage.dart';
// import 'package:e_commerce/view/screen/userProfile/profilePage.dart';
// import 'package:e_commerce/view/screen/userProfile/savedAdress/add&editAdress/addEditAdress.dart';
// import 'package:e_commerce/view/screen/userProfile/savedAdress/savedAdress.dart';
// import 'package:e_commerce/view/screen/userProfile/settings/changPassword/changePasswordPage.dart';
// import 'package:e_commerce/view/screen/userProfile/settings/settingsPage.dart';
// import 'package:get/get_navigation/src/routes/get_route.dart';

// List<GetPage<dynamic>>? routes = [
//   //Auth
//   GetPage(name: '/', page: () => LoginPage()),
//   GetPage(name: AppRoutes.signUpPage, page: () => SignUpPage()),
//   GetPage(name: AppRoutes.login, page: () => LoginPage()),
//   GetPage(name: AppRoutes.forgetpass, page: () => ForgetPassword()),
//   GetPage(name: AppRoutes.verificationPage, page: () => VerificationPage()),
//   GetPage(name: AppRoutes.resetPasswordPage, page: () => ResetPasswordPage()),
//   //base
//   GetPage(name: AppRoutes.baseApp, page: () => BaseApp()),
//   //home
//   GetPage(name: AppRoutes.homepage, page: () => HomePage()),
//   GetPage(name: AppRoutes.allCategories, page: () => AllCategories()),
//   //profile
//   GetPage(name: AppRoutes.profilepage, page: () => ProfilePage()),
//   GetPage(name: AppRoutes.editProfile, page: () => EditProfile()),
//   GetPage(name: AppRoutes.orderHistoryPage, page: () => OrderHistoryPage()),
//   GetPage(name: AppRoutes.orderDetailsPage, page: () => OrderDetailsPage()),
//   GetPage(name: AppRoutes.paymentMethodsPage, page: () => PaymentMethodsPage()),
//   GetPage(name: AppRoutes.addCardPage, page: () => AddCardPage()),
//   GetPage(name: AppRoutes.savedAdress, page: () => SavedAdress()),
//   GetPage(name: AppRoutes.addEditAdress, page: () => AddEditAdress()),
//   GetPage(name: AppRoutes.settingsPage, page: () => SettingsPage()),
//   GetPage(name: AppRoutes.changePasswordPage, page: () => ChangePasswordPage()),
// ];import 'package:go_router/go_router.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/baseApp.dart';
import 'package:e_commerce/view/screen/auth/login/loginPage.dart';
import 'package:e_commerce/view/screen/auth/signUp/signUpPage.dart';
import 'package:e_commerce/view/screen/auth/forgetPass/forgetPassword.dart';
import 'package:e_commerce/view/screen/auth/Verification/VerificationPage.dart';
import 'package:e_commerce/view/screen/auth/resetPass/resetPass.dart';
import 'package:e_commerce/view/screen/cart/cartPage.dart';
import 'package:e_commerce/view/screen/favorites/favoritesPage.dart';
import 'package:e_commerce/view/screen/home/homePage.dart';
import 'package:e_commerce/view/screen/allCaegories.dart';
import 'package:e_commerce/view/screen/notification/notificationPage.dart';
import 'package:e_commerce/view/screen/userProfile/profilePage.dart';
import 'package:e_commerce/view/screen/userProfile/editProfile/editProfilePage.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderHistoryPage.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/orderDetailsPage.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/paymentMethodsPage.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/addCard/addCardPage.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/savedAdress.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/add&editAdress/addEditAdress.dart';
import 'package:e_commerce/view/screen/userProfile/settings/settingsPage.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changPassword/changePasswordPage.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.login,
  
  routes: [
    // Auth routes
    GoRoute(
      name: 'login',
      path: AppRoutes.login,
      builder: (context, state) => LoginPage(),
    ),
    GoRoute(
      name: 'signup',
      path: AppRoutes.signUpPage,
      builder: (context, state) => SignUpPage(),
    ),
    GoRoute(
      name: 'forgetPass',
      path: AppRoutes.forgetpass,
      builder: (context, state) => ForgetPassword(),
    ),
    GoRoute(
      name: 'verification',
      path: AppRoutes.verificationPage,
      builder: (context, state) => VerificationPage(),
    ),
    GoRoute(
      name: 'resetPassword',
      path: AppRoutes.resetPasswordPage,
      builder: (context, state) => ResetPasswordPage(),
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
              builder: (context, state) => HomePage(),
              routes: [
                GoRoute(
                  name: AppRoutes.allCategories,
                  path: AppRoutes.allCategories,
                  builder: (context, state) => const AllCategories(),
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
              builder: (context, state) => FavoritesPage(),
            ),
          ],
        ),
        // Notification tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.notificationPage,
              path: AppRoutes.notificationPage,
              builder: (context, state) => const NotificationPage(),
            ),
          ],
        ),
        // Profile tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRoutes.profilepage,
              path: AppRoutes.profilepage,
              builder: (context, state) => ProfilePage(),
              routes: [
                GoRoute(
                  name: AppRoutes.editProfile,
                  path: 'edit-profile',
                  builder: (context, state) => const EditProfile(),
                ),
                GoRoute(
                  name: AppRoutes.orderHistoryPage,
                  path: 'order-history',
                  builder: (context, state) => const OrderHistoryPage(),
                  routes: [
                    GoRoute(
                      name: AppRoutes.orderDetailsPage,
                      path: 'order-details',
                      builder: (context, state) => const OrderDetailsPage(),
                    ),
                  ],
                ),

                GoRoute(
                  name: AppRoutes.paymentMethodsPage,
                  path: 'payment-methods',
                  builder: (context, state) => const PaymentMethodsPage(),
                  routes: [
                    GoRoute(
                      name: AppRoutes.addCardPage,
                      path: 'add-card',
                      builder: (context, state) => const AddCardPage(),
                    ),
                  ],
                ),

                GoRoute(
                  name: AppRoutes.savedAdress,
                  path: 'saved-address',
                  builder: (context, state) => const SavedAdress(),
                  routes: [
                    GoRoute(
                      name: AppRoutes.addEditAdress,
                      path: 'add-edit-address',
                      builder: (context, state) => const AddEditAdress(),
                    ),
                  ],
                ),
                GoRoute(
                  name: AppRoutes.settingsPage,
                  path: 'settings',
                  builder: (context, state) => const SettingsPage(),
                  routes: [
                    GoRoute(
                      name: AppRoutes.changePasswordPage,
                      path: 'change-password',
                      builder: (context, state) => const ChangePasswordPage(),
                    ),
                  ],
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
              builder: (context, state) => const CartPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
