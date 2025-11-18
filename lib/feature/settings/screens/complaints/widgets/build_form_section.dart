part of 'complaints_widgets_imports.dart';

class BuildFormSection extends StatelessWidget {
  const BuildFormSection({super.key});

  @override
  Widget build(BuildContext context) {
    final complaintsData = context.readData<ComplaintsData>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW10, vertical: AppPadding.pH20),
      decoration: BoxDecoration(
        color: ColorManager.lightAppBarBG,
        borderRadius: BorderRadius.circular(AppSize.sW10),
      ),
      child: SingleChildScrollView(
        child: Form(
          key: complaintsData.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "type".tr(context: context),
                style: TextStyleManager.primaryStyle.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppSize.sH10),
              CustomDropdownFormField<MessageType>(
                value: MessageType.values.first,
                items: MessageType.values
                    .map((type) => DropdownMenuItem(
                          value: type,
                          child: Text(
                            type.name.tr(),
                            style: const TextStyle(color: Colors.black),
                          ),
                        ))
                    .toList(),
                focusedBorder: InputBorder.none,
                onChanged: (type) => complaintsData.onUpdateType(type),
              ),
              SizedBox(height: AppSize.sH10),
              BlocBuilder<GenericBloc<MessageType>, GenericState<MessageType>>(
                bloc: complaintsData.typeBloc,
                builder: (context, state) {
                  return Row(
                    children: [
                      if (context.lang == 'ar') ...[
                        Text(
                          "complaint_details".tr(),
                          style: TextStyleManager.primaryStyle.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                      Text(
                        " ${"${state.data.name}_defined".tr(context: context)} ",
                        style: TextStyleManager.primaryStyle.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (context.lang == 'en') ...[
                        Text(
                          "complaint_details".tr(),
                          style: TextStyleManager.primaryStyle.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
              CustomTextField(
                fieldTypes: FieldTypes.normal,
                hint: "message_hint".tr(context: context),
                minLines: 6,
                margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
                controller: complaintsData.messageController,
                validate: (value) => value!.validateEmpty(context),
                type: TextInputType.multiline,
                action: TextInputAction.done,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
