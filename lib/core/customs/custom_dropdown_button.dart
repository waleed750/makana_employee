import 'package:flutter/material.dart';

class CustomDropdownFormField<T> extends DropdownButtonFormField {
  CustomDropdownFormField({
    super.key,
    required super.items,
    required super.onChanged,
    this.value,
    this.enabledBorder,
    this.focusedBorder,
  }) : super(
          value: value,
          decoration: InputDecoration(
            enabledBorder: enabledBorder,
            focusedBorder: focusedBorder,
          ),
        );

  final T? value;
  final InputBorder? enabledBorder, focusedBorder;
}
