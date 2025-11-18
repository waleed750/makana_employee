part of 'shifts_widgets_imports.dart';

class ShiftDaysWidget extends StatelessWidget {
  const ShiftDaysWidget(this.shift, {super.key});

  final ShiftModel shift;

  @override
  Widget build(BuildContext context) {
    final shiftsData = context.read<ShiftsData>();
    return BlocBuilder<GenericBloc<List<ShiftModel>>, GenericState<List<ShiftModel>>>(
      bloc: shiftsData.shifts,
      builder: (context, shiftsState) {
        return BlocBuilder<GenericBloc<List<ShiftModel>>, GenericState<List<ShiftModel>>>(
          bloc: shiftsData.selectedShiftsCubit,
          builder: (context, state) {
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              childAspectRatio: 55 / 15,
              mainAxisSpacing: AppSize.sH10,
              children: DayOfWeek.values
                  .map((e) => InkWell(
                        onTap: shift.availableDays.contains(e)
                            ? () {
                                shift.updateSelectedDays(e, onNotUpdated: () {
                                  showSnackBar("select_one_day".tr(), textColor: Colors.amberAccent);
                                });
                                shiftsData.shifts.onUpdateData(shiftsData.shifts.state.data);
                              }
                            : null,
                        child: SpacedRowExt.withSpacing(
                          spacing: AppSize.sW8,
                          children: [
                            if (shift.availableDays.contains(e) && shift.selectedDays.contains(e)) ...[
                              Image.asset(AssetsManager.checkFilled, width: 15.w, height: 15.w),
                            ] else if (shift.availableDays.contains(e)) ...[
                              Image.asset(AssetsManager.checkEmpty, width: 15.w, height: 15.w, color: ColorManager.lightGrey),
                            ] else ...[
                              Image.asset(AssetsManager.checkEmpty, width: 15.w, height: 15.w, color: ColorManager.lightGrey3),
                            ],
                            FittedBox(
                              child: Text(
                                e.name.tr(),
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 12,
                                  decoration: !shift.availableDays.contains(e) ? TextDecoration.lineThrough : null,
                                  decorationColor: shift.availableDays.contains(e) ? null : ColorManager.lightGrey3,
                                  color: shift.availableDays.contains(e) ? null : ColorManager.lightGrey3,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            );
          },
        );
      },
    );
  }
}
