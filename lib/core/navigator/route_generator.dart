import 'package:flutter/material.dart';
import 'package:makanah/feature/auth/screens/otp/otp_imports.dart';
import 'package:makanah/feature/auth/screens/reset_password/reset_password_imports.dart';
import 'package:makanah/feature/logic/models/responses_models/invoice_details.dart';
import 'package:makanah/feature/logic/models/responses_models/order_model.dart';
import 'package:makanah/feature/logic/screens/notifications/notifications_imports.dart';
import 'package:makanah/feature/logic/screens/order/order_imports.dart';
import 'package:makanah/feature/settings/screens/complaints/complaints_imports.dart';
import 'package:makanah/feature/settings/screens/contact_us/contact_us_imports.dart';
import 'package:makanah/feature/settings/screens/privacy/privacy_imports.dart';

import '../../feature/auth/screens/change_password/change_password_imports.dart';
import '../../feature/auth/screens/forget_password/forget_password_imports.dart';
import '../../feature/auth/screens/login/login_imports.dart';
import '../../feature/logic/screens/home/home_imports.dart';
import '../../feature/settings/screens/about/AboutImports.dart';
import '../../feature/settings/screens/profile/profile_imports.dart';
import '../../feature/settings/screens/select_lang/select_lang_imports.dart';
import '../../feature/settings/screens/settings/settings_imports.dart';
import '../../feature/settings/screens/splash/splash_imports.dart';
import '../../feature/settings/screens/terms/terms_imports.dart';
import '../../feature/settings/screens/update_phone/update_phone_imports.dart';
import 'named_routes.dart';
import 'page_router/imports_page_router_builder.dart';

class RouterGenerator {
  RouterGenerator._();

  static final PageRouterBuilder _pageRouter = PageRouterBuilder();

  static Route<dynamic> getRoute(RouteSettings settings) {
    final namedRoute = NamedRoutes.values.firstWhere((e) => e.routeName == settings.name);
    switch (namedRoute) {
      case NamedRoutes.splash:
        return _pageRouter.build(
          const SplashView(),
          settings: settings,
        );

      case NamedRoutes.login:
        return _pageRouter.build(
          const Login(),
          settings: settings,
        );

      case NamedRoutes.forgetPassword:
        return _pageRouter.build(
          const ForgetPassword(),
          settings: settings,
        );
      case NamedRoutes.resetPassword:
        final userId = settings.arguments as String;
        return _pageRouter.build(
          ResetPassword(userId: userId),
          settings: settings,
        );
      case NamedRoutes.order:
        final order = settings.arguments as OrderModel;
        return _pageRouter.build(OrderView(order: order), settings: settings);
      case NamedRoutes.orderInvoice:
        final invoice = settings.arguments as InvoiceDetailsModel;
        return _pageRouter.build(OrderInvoice(invoice), settings: settings);
      case NamedRoutes.home:
        final indexAndOrderStatus = settings.arguments as Map<String, dynamic>;
        return _pageRouter.build(
          Home(indexAndOrderStatus: indexAndOrderStatus),
          settings: settings,
        );

      case NamedRoutes.notifications:
        return _pageRouter.build(
          const NotificationsScreen(),
          settings: settings,
        );
      case NamedRoutes.profile:
        return _pageRouter.build(
          const ProfileViewScreen(),
          settings: settings,
        );
      case NamedRoutes.updatePhone:
        return _pageRouter.build(
          const UpdatePhone(),
          settings: settings,
        );
      case NamedRoutes.settings:
        return _pageRouter.build(
          const Settings(),
          settings: settings,
        );
      case NamedRoutes.updateProfile:
        return _pageRouter.build(
          const ProfileScreen(),
          settings: settings,
        );
      case NamedRoutes.about:
        return _pageRouter.build(
          const About(),
          settings: settings,
        );
      case NamedRoutes.contactUs:
        return _pageRouter.build(
          const ContactUsScreen(),
          settings: settings,
        );

      case NamedRoutes.terms:
        return _pageRouter.build(
          const Terms(),
          settings: settings,
        );
      case NamedRoutes.privacyPolicy:
        return _pageRouter.build(
          const Privacy(),
          settings: settings,
        );
      case NamedRoutes.complaints:
        return _pageRouter.build(
          const ComplaintsView(),
          settings: settings,
        );
      case NamedRoutes.selectLang:
        final isFromMore = (settings.arguments ?? false) as bool;
        return _pageRouter.build(
          SelectLangView(isFromMore: isFromMore),
          settings: settings,
        );

      case NamedRoutes.otp:
        final userId = settings.arguments as Map<String, dynamic>;
        return _pageRouter.build(
          Otp(
            userId['userId'] as String,
            phoneNumber: userId['phoneNumber'] as String,
          ),
          settings: settings,
        );
      case NamedRoutes.changePassword:
        return _pageRouter.build(
          const ChangePassword(),
          settings: settings,
        );
    }
  }

  static Route<dynamic> undefineRoute() {
    return MaterialPageRoute(
      builder: (_) => const Scaffold(
        body: Center(
          child: Text('No route exists here ! '),
        ),
      ),
    );
  }
}
