import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../feature/auth/models/responses_models/user_model.dart';
import '../blocks/auth_cubit/auth_cubit.dart';
import '../blocks/lang_cubit/lang_cubit.dart';
import '../blocks/user_cubit/user_cubit.dart';

extension InheritedContext<T> on BuildContext {
  //mediaQuery
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  //viewPadding
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);

  // Can Pop from current screen
  bool get canPop => Navigator.canPop(this);

  /// Pop from current Screen
  void pop() => Navigator.pop(this);

  //auth
  bool get isAuthenticated => read<AuthCubit>().state.authorized;

  UserModel get user => read<UserCubit>().state.model;

  String get lang => read<LangCubit>().state.locale.languageCode;
}
