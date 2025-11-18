part of 'complaints_imports.dart';

enum MessageType {
  complaint(1),
  suggestion(2);

  final int id;
  const MessageType(this.id);
}

class ComplaintsData {
  final formKey = GlobalKey<FormState>();
  final sendKey = GlobalKey<CustomButtonState>();
  final messageController = TextEditingController();

  GenericBloc<MessageType> typeBloc = GenericBloc(MessageType.values.first);

  Future<void> send(BuildContext context) async {
    sendKey.currentState?.animateForward();
    if (formKey.currentState!.validate()) {
      final message = await SettingsRepository(context).addComplaint(
        type: typeBloc.state.data.id,
        message: messageController.text,
      );
      if (message != null) {
        showSnackBar(message);
        clearControllers();
      }
    }
    sendKey.currentState?.animateReverse();
  }

  onUpdateType(MessageType type) {
    typeBloc.onUpdateData(type);
  }

  void clearControllers() {
    messageController.clear();
    formKey.currentState!.reset();
    typeBloc.onUpdateToInitState(MessageType.values.first);
  }
}
