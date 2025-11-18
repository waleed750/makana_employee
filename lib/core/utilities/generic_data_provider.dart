import 'package:flutter/material.dart';

class DataProvider<T> extends StatefulWidget {
  final Widget child;
  final T Function() create;

  const DataProvider({
    super.key,
    required this.child,
    required this.create,
  });

  @override
  DataProviderState<T> createState() => DataProviderState<T>();

  static T of<T>(BuildContext context) {
    final _DataProviderInherited<T> result = context.dependOnInheritedWidgetOfExactType<_DataProviderInherited<T>>()!;
    return result.provider;
  }
}

class DataProviderState<T> extends State<DataProvider<T>> {
  late final T provider;

  @override
  void initState() {
    super.initState();
    provider = widget.create();
  }

  @override
  Widget build(BuildContext context) {
    return _DataProviderInherited<T>(
      provider: provider,
      child: widget.child,
    );
  }
}

class _DataProviderInherited<T> extends InheritedWidget {
  final T provider;

  const _DataProviderInherited({
    required super.child,
    required this.provider,
  });

  @override
  bool updateShouldNotify(_DataProviderInherited oldWidget) => false;
}

extension DataProviderExtension on BuildContext {
  T readData<T>() {
    return DataProvider.of<T>(this);
  }
}
