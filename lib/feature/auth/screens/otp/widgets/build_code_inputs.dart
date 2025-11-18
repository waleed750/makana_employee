part of 'otp_widgets_imports.dart';

class BuildCodeInputs extends StatelessWidget {
  const BuildCodeInputs({super.key});

  @override
  Widget build(BuildContext context) {
    final otpData = context.readData<OtpData>();
    return Column(
      children: [
        Form(
          key: otpData.formKey,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CodePinWidget(
                  onSaved: (p0) {
                    if (p0 != null) otpData.codeDigits.add(p0);
                  },
                  onEmptied: () {
                    otpData.codeDigits.clear();
                  },
                ),
                CodePinWidget(
                  onSaved: (p1) {
                    if (p1 != null) otpData.codeDigits.add(p1);
                  },
                  onEmptied: () {
                    otpData.codeDigits.removeLast();
                  },
                ),
                CodePinWidget(
                  onSaved: (p2) {
                    if (p2 != null) otpData.codeDigits.add(p2);
                  },
                  onEmptied: () {
                    otpData.codeDigits.removeLast();
                  },
                ),
                CodePinWidget(
                  onSaved: (p3) {
                    if (p3 != null) otpData.codeDigits.add(p3);
                  },
                  isEnd: true,
                  onEmptied: () {
                    otpData.codeDigits.removeLast();
                  },
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${'remaining_time'.tr(context: context)} : ',
              style: TextStyleManager.captionStyle,
            ),
            BlocBuilder<GenericBloc<Duration>, GenericState<Duration>>(
              bloc: otpData.remainingTime,
              builder: (context, state) => Text(
                Utils.formateTime(state.data),
                textAlign: TextAlign.center,
                style: TextStyleManager.captionStyle.copyWith(color: ColorManager.red),
              ),
            ),
            const Spacer(),
            BlocBuilder<GenericBloc<Duration>, GenericState<Duration>>(
              bloc: otpData.remainingTime,
              builder: (context, state) {
                return TextButton(
                  onPressed: state.data == Duration.zero ? otpData.resend : null,
                  child: Text('resend'.tr()),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class CodePinWidget extends StatelessWidget {
  const CodePinWidget({
    super.key,
    required this.onSaved,
    this.isEnd = false,
    required this.onEmptied,
  });

  final Function(String?) onSaved;
  final VoidCallback onEmptied;
  final bool isEnd;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 67.w,
      alignment: Alignment.center,
      child: CustomTextField(
        fieldTypes: FieldTypes.normal,
        type: TextInputType.number,
        action: TextInputAction.done,
        hintFontSize: FontSize.s22,
        validate: (value) => value == null || value.isEmpty ? "" : null,
        textAlign: TextAlign.center,
        onChange: (digit) {
          if (digit.length == 1) {
            if (isEnd) {
              FocusScope.of(context).unfocus();
            } else {
              FocusScope.of(context).nextFocus();
            }
            onSaved.call(digit);
          } else {
            FocusScope.of(context).previousFocus();
            onEmptied.call();
          }
        },
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }
}
