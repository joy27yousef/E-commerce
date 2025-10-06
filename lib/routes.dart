import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/auth/Verification/VerificationPage.dart';
import 'package:e_commerce/view/screen/auth/forgetPass/forgetPassword.dart';
import 'package:e_commerce/view/screen/auth/login/loginPage.dart';
import 'package:e_commerce/view/screen/auth/resetPass/resetPass.dart';
import 'package:e_commerce/view/screen/auth/signUp/signUpPage.dart';
import 'package:e_commerce/view/screen/baseApp.dart';
import 'package:e_commerce/view/screen/allCaegories.dart';
import 'package:e_commerce/view/screen/userProfile/editProfile/editProfilePage.dart';
import 'package:e_commerce/view/screen/home/homePage.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderDetails/orderDetailsPage.dart';
import 'package:e_commerce/view/screen/userProfile/orderHistory/orderHistoryPage.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/addCard/addCardPage.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/paymentMethodsPage.dart';
import 'package:e_commerce/view/screen/userProfile/profilePage.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/add&editAdress/addEditAdress.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/savedAdress.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changPassword/changePasswordPage.dart';
import 'package:e_commerce/view/screen/userProfile/settings/settingsPage.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? routes = [
  //Auth
  GetPage(name: '/', page: () => LoginPage()),
  GetPage(name: AppRoutes.signUpPage, page: () => SignUpPage()),
  GetPage(name: AppRoutes.login, page: () => LoginPage()),
  GetPage(name: AppRoutes.forgetpass, page: () => ForgetPassword()),
  GetPage(name: AppRoutes.verificationPage, page: () => VerificationPage()),
  GetPage(name: AppRoutes.resetPasswordPage, page: () => ResetPasswordPage()),
  //base
  GetPage(name: AppRoutes.baseApp, page: () => BaseApp()),
  //home
  GetPage(name: AppRoutes.homepage, page: () => HomePage()),
  GetPage(name: AppRoutes.allCategories, page: () => AllCategories()),
  //profile
  GetPage(name: AppRoutes.profilepage, page: () => ProfilePage()),
  GetPage(name: AppRoutes.editProfile, page: () => EditProfile()),
  GetPage(name: AppRoutes.orderHistoryPage, page: () => OrderHistoryPage()),
  GetPage(name: AppRoutes.orderDetailsPage, page: () => OrderDetailsPage()),
  GetPage(name: AppRoutes.paymentMethodsPage, page: () => PaymentMethodsPage()),
  GetPage(name: AppRoutes.addCardPage, page: () => AddCardPage()),
  GetPage(name: AppRoutes.savedAdress, page: () => SavedAdress()),
  GetPage(name: AppRoutes.addEditAdress, page: () => AddEditAdress()),
  GetPage(name: AppRoutes.settingsPage, page: () => SettingsPage()),
  GetPage(name: AppRoutes.changePasswordPage, page: () => ChangePasswordPage()),
];
