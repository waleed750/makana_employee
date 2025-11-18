part of 'otp_imports.dart';

class OtpData {
  OtpData({
    required this.userId,
    required this.context,
    required this.phoneNumber,
  });

  final String userId;
  final BuildContext context;
  final String phoneNumber;

  final GlobalKey<ScaffoldState> scaffold = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();
  late Timer timer;
  List<String> codeDigits = [];
  GenericBloc<Duration> remainingTime = GenericBloc<Duration>(const Duration(seconds: 90));

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining = remainingTime.state.data.inSeconds - 1;
      if (remaining >= 0) {
        remainingTime.onUpdateData(Duration(seconds: remaining));
      } else {
        timer.cancel();
      }
    });
  }

  void checkCode() async {
    if (!formKey.currentState!.validate()) return;
    btnKey.currentState!.animateForward();
    final id = await AuthRepository(context).checkCode(userId, codeDigits.join());
    btnKey.currentState!.animateReverse();
    if (id != null && id.isNotEmpty) {
      Go.offNamed(NamedRoutes.resetPassword, arguments: id);
    }
  }

  void resend() async {
    remainingTime.onUpdateData(const Duration(seconds: 90));
    final result = await AuthRepository(context).resendCode(phoneNumber);
    if (result) {
      showSimpleToast(msg: 'otp_resent'.tr());
      timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        final remaining = remainingTime.state.data.inSeconds - 1;
        if (remaining >= 0) {
          remainingTime.onUpdateData(Duration(seconds: remaining));
        } else {
          timer.cancel();
        }
      });
    } else {
      remainingTime.onUpdateData(Duration.zero);
    }
  }
}
