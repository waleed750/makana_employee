part of 'shifts_section_imports.dart';

class ShiftsSection extends StatelessWidget {
  const ShiftsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final shiftsData = context.read<ShiftsData>();
    return BlocBuilder<GenericBloc<List<ShiftModel>>, GenericState<List<ShiftModel>>>(
      bloc: shiftsData.shifts,
      builder: (context, state) {
        if (state is GenericFailedState) {
          return Center(child: Text(state.error));
        } else if (state is GenericNetworkExeptionState) {
          return NetworkExceptionView(
            onRetry: () => shiftsData.getSalonShifts(),
          );
        } else {
          if (state is GenericUpdateState && state.data.isEmpty) return const Center(child: EmptyDataWidget());
          return ListView.separated(
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
            itemBuilder: (context, index) {
              if (state is GenericLoadingState) {
                return ShiftShimmerWidget(index);
              } else {
                ShiftModel shift = state.data[index];
                return ShiftWidget(shift);
              }
            },
            separatorBuilder: (_, i) => SizedBox(height: AppSize.sH10),
            itemCount: state.data.length,
          );
        }
      },
    );
  }
}
