part of 'update_phone_steps_imports.dart';

class UpdatePhoneStep extends StatelessWidget {
  const UpdatePhoneStep({super.key});

  @override
  Widget build(BuildContext context) {
    final data = RepositoryProvider.of<UpdatePhoneData>(context);
    return Form(
      key: data.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              '${"validate_new_phone".tr()}\n${data.newPhoneController.text}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: FontSize.s16,
                height: 1.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: AppSize.sH20),
          PinCodeTextField(
            controller: data.codeController,
            appContext: context,
            mainAxisAlignment: MainAxisAlignment.center,
            length: 4,
            obscureText: false,
            animationType: AnimationType.scale,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            errorAnimationController: data.errorController,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(5.r),
              inactiveColor: ColorManager.lightGrey,
              errorBorderColor: ColorManager.error,
              errorBorderWidth: 0.5,
              activeColor: ColorManager.secondary,
              activeBorderWidth: 0.5,
              borderWidth: 0.5,
              inactiveBorderWidth: 0.5,
              fieldHeight: 50.h,
              fieldWidth: 60.w,
              fieldOuterPadding: EdgeInsets.symmetric(horizontal: AppPadding.pW10),
            ),
          ),
        ],
      ),
    );
  }
}
