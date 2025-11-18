import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/blocks/generic_cubit/generic_cubit.dart';
import '../core/res/color_manager.dart';

class BuildPaginationLoadingIndicator extends StatelessWidget {
  final GenericBloc<bool> paginationLoadingBloc;
  const BuildPaginationLoadingIndicator({
    super.key,
    required this.paginationLoadingBloc,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
      bloc: paginationLoadingBloc,
      builder: (context, state) {
        return Visibility(
          visible: state.data,
          child: Center(
            child: CupertinoActivityIndicator(
              radius: 15,
              color: ColorManager.primary,
            ),
          ),
        );
      },
    );
  }
}
