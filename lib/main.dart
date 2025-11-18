import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:makanah/core/downloader/flutter_downloader_helper.dart';

import 'core/blocks/lang_cubit/lang_cubit.dart';
import 'core/my_app.dart';
import 'core/navigator/Constants/imports_constants.dart';
import 'core/navigator/Transition/implementation/fade/Option/fade_animation_option.dart';
import 'core/navigator/page_router/Implementation/imports_page_router.dart';
import 'core/navigator/page_router/imports_page_router_builder.dart';
import 'core/notifications/firebase_messaging_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    FlutterDownloaderHelper.instance.initializeDownloader(),
    Firebase.initializeApp(),
  ]);
  await FlutterDownloader.registerCallback(downloadCallback, step: 1);
  FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  
  SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
  );
  PageRouterBuilder.instance.initAppRouter(
    config: PlatformConfig(
      android: CustomPageRouterCreator(
        parentTransition: TransitionType.fade,
        parentOptions: const FadeAnimationOptions(
          duration: Duration(milliseconds: 300),
        ),
      ),
    ),
  );

  runApp(
    BlocProvider(
      create: (BuildContext context) => LangCubit(),
      child: const MyApp(),
    ),
  );
}
