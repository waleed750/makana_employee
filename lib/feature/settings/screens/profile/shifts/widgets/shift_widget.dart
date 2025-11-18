part of 'shifts_widgets_imports.dart';

class ShiftWidget extends StatelessWidget {
  const ShiftWidget(this.shift, {super.key});

  final ShiftModel shift;

  @override
  Widget build(BuildContext context) {
    final shiftsData = context.read<ShiftsData>();
    return BlocBuilder<GenericBloc<List<ShiftModel>>, GenericState<List<ShiftModel>>>(
      bloc: shiftsData.selectedShiftsCubit,
      builder: (context, state) {
        return SpacedColumnExt.withSpacing(
          spacing: AppSize.sH10,
          children: [
            SpacedRowExt.withSpacing(
              spacing: AppSize.sW12,
              children: [
                ...[shift.name, shift.start, shift.end].map(
                  (e) => Expanded(
                    child: CustomElevatedButton(
                      onPressed: null,
                      padding: EdgeInsets.zero,
                      textColor: ColorManager.black,
                      fixedSize: Size.fromHeight(48.h),
                      backgroundColor: ColorManager.white,
                      borderColor: ColorManager.lightGrey3,
                      title: e,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => shiftsData.updateSelectedShifts(
                    shift: shift,
                    onNotUpdated: () {
                      showSnackBar("select_one_shift".tr(), textColor: Colors.amberAccent);
                    },
                  ),
                  style: IconButton.styleFrom(
                    visualDensity: const VisualDensity(horizontal: -4.0),
                    padding: EdgeInsets.zero,
                  ),
                  icon: ImageIcon(
                    AssetImage(state.data.contains(shift) ? AssetsManager.checked : AssetsManager.unchecked),
                    color: state.data.contains(shift) ? ColorManager.secondary : null,
                  ),
                )
              ],
            ),
            if (state.data.contains(shift)) ...[ShiftDaysWidget(shift)],
          ],
        );
      },
    );
  }
}
