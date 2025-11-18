part of 'home_imports.dart';

class HomeData {
  HomeData(this.indexes) {
    changeBnVBloc = GenericBloc<int>(indexes['homeIndex'] ?? 0);
    views = <Widget>[
      const ProviderMain(),
      MyReservations(status: indexes['orderStatus'] as OrderStatus?),
      const ProviderMore(),
    ];
    checkForInitialMessages();
  }

  final Map<String, dynamic> indexes;
  late GenericBloc<int> changeBnVBloc;
  DateTime backButtonPressedTime = DateTime.now();

  List<Widget> views = const <Widget>[
    ProviderMain(),
    MyReservations(),
    ProviderMore(),
  ];

  void checkForInitialMessages() {
    final message = FirebaseMessagingHelper.initialMessage;
    if (message != null) {
      final data = message.data;
      final type = Notification.getById(int.parse(data['type'] ?? '0'));
      NotificationNavigationHelper.handleReceivedNotification(type, data);
      FirebaseMessagingHelper.initialMessage = null;
    }
  }

  void updateIndex(int index) {
    indexes.clear();
    changeBnVBloc.onUpdateData(index);
  }

  Future<bool> onWillPop() async {
    if (changeBnVBloc.state.data != 0) {
      changeBnVBloc.onUpdateData(0);
      return false;
    } else {
      final differenceInTime = DateTime.now().difference(backButtonPressedTime);
      backButtonPressedTime = DateTime.now();
      if (differenceInTime >= const Duration(seconds: 2)) {
        showSnackBar("press_again".tr());
        return false;
      } else {
        return true;
      }
    }
  }

  void dispose() {
    changeBnVBloc.close();
  }
}
