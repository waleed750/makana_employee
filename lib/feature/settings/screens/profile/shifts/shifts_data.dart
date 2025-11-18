part of 'shifts_section_imports.dart';

class ShiftsData {
  ShiftsData(this.context) {
    getSalonShifts().whenComplete(() => updateSelectedShifts());
  }

  final BuildContext context;

  GenericBloc<List<ShiftModel>> shifts = GenericBloc([]);
  GenericBloc<List<ShiftModel>> selectedShiftsCubit = GenericBloc([]);

  Future<void> getSalonShifts() async {
    final salonId = context.user.salonId;
    shifts.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      if (!context.mounted) return;
      final salonShifts = await SettingsRepository(context).getSalonShifts(salonId);
      if (salonShifts != null) {
        shifts.onUpdateData(salonShifts);
        updateSelectedShifts();
      } else {
        shifts.onFailedResponse(error: "exception".tr());
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      shifts.onNetworkExeption(error: "check_internet".tr());
    }
  }

  void updateShifts() async {
    CustomLoading.showLoadingDialog();
    final data = {
      "salonId": context.user.salonId,
      "employeeShift": shifts.state.data.where((element) => element.selected).map((e) => e.toMap()).toList(),
    };
    try {
      final response = await SettingsRepository(context).updateSalonShifts(data);
      CustomLoading.dismissLoading();
      if (response != null) {
        showSnackBar(response);
      }
    } catch (e) {
      CustomLoading.dismissLoading();
    }
  }

  void updateSelectedShifts({ShiftModel? shift, void Function()? onNotUpdated}) {
    if (shifts.state.data.where((e) => e.selected).length == 1) {
      if (shift != null && shift.selected) {
        onNotUpdated?.call();
        return;
      }
    }
    if (shift != null) shift.isSelected = !shift.selected;
    final selectedShifts = shifts.state.data.where((element) => element.selected).toList();
    selectedShiftsCubit.onUpdateData(selectedShifts);
  }

  void dispose() {
    shifts.close();
    selectedShiftsCubit.close();
  }
}
