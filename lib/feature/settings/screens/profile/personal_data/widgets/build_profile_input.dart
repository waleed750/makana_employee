part of 'build_profile_w_imports.dart';

class BuildProfileInput extends StatelessWidget {
  const BuildProfileInput({super.key});

  @override
  Widget build(BuildContext context) {
    final personalData = context.read<PersonalData>();
    return Form(
      key: personalData.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "name".tr(),
            style: TextStyleManager.titlesStyle.copyWith(
              color: ColorManager.black,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          BlocBuilder<GenericBloc, GenericState>(
            bloc: personalData.isNameEditable,
            builder: (context, state) {
              return CustomTextField(
                fieldTypes: state.data ? FieldTypes.normal : FieldTypes.readonly,
                focusNode: personalData.nameFocusNode,
                fillColor: ColorManager.white,
                hint: "user_name".tr(),
                controller: personalData.name,
                margin: const EdgeInsets.symmetric(vertical: 10),
                action: TextInputAction.next,
                suffixIcon: IconButton(
                  onPressed: () {
                    if (state.data == false) {
                      FocusScope.of(context).requestFocus(personalData.nameFocusNode);
                    }
                    personalData.isNameEditable.onUpdateData(!state.data);
                  },
                  icon: ImageIcon(
                    const AssetImage(AssetsManager.edit),
                    size: 14,
                    color: state.data ? ColorManager.secondary : ColorManager.lightGrey,
                  ),
                ),
                type: TextInputType.text,
                validate: (value) => value!.validateEmpty(context),
              );
            },
          ),
        ],
      ),
    );
  }
}
