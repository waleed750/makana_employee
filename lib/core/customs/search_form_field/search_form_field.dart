import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_keyboard_visibility_temp_fork/flutter_keyboard_visibility_temp_fork.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';

class SearchFormField extends StatefulWidget {
  final Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final Function(bool)? onFocus;
  final String? searchHint;

  const SearchFormField({
    super.key,
    this.onSubmitted,
    this.onChanged,
    this.onFocus,
    this.searchHint = "Search",
  });

  @override
  State<SearchFormField> createState() => _SearchFormFieldState();
}

class _SearchFormFieldState extends State<SearchFormField> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final double _collapsedSearchFieldWidth = 124.w;
  final GenericBloc<bool> _isSearchFieldExpanded = GenericBloc(false);
  final _keyboardVisibilityController = KeyboardVisibilityController();

  @override
  void initState() {
    super.initState();
    _handleDismissKeyboard();
    _focusNode.addListener(() {
      if (mounted) {
        _isSearchFieldExpanded.onUpdateData(_focusNode.hasFocus);
        if (widget.onFocus != null) {
          widget.onFocus!(!_isSearchFieldExpanded.state.data);
        }
      }
    });
  }

  void _handleDismissKeyboard() {
    _keyboardVisibilityController.onChange.listen((visible) {
      if (mounted) {
        if (!visible) {
          if (widget.onFocus != null) {
            widget.onFocus!(false);
          }
          FocusScope.of(context).requestFocus(_focusNode);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final expandedWidth = MediaQuery.of(context).size.width;
    return BlocBuilder<GenericBloc, GenericState>(
      bloc: _isSearchFieldExpanded,
      builder: (context, state) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: state.data ? expandedWidth : _collapsedSearchFieldWidth,
          height: state.data ? 32.h : 28.h,
          padding: EdgeInsets.zero,
          child: TextField(
            focusNode: _focusNode,
            controller: _searchController,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 1,
            onChanged: widget.onChanged,
            textInputAction: TextInputAction.search,
            onSubmitted: widget.onSubmitted,
            decoration: InputDecoration(
                hintText: widget.searchHint,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                fillColor: const Color(0xFFF7F7F7),
                filled: true,
                hintStyle: TextStyle(
                    fontSize: 12.sp,
                    color: const Color.fromRGBO(151, 151, 151, 1),
                    fontWeight: FontWeight.w400),
                prefixIcon: InkWell(
                  onTap: () {
                    if (widget.onSubmitted != null) {
                      widget.onSubmitted!(_searchController.text);
                    }
                  },
                  child: const Icon(Icons.search_rounded,
                      color: Color(0xFF6E6E6E), size: 20),
                ),
                border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(99)),
                    borderSide: BorderSide.none)),
          ),
        );
      },
    );
  }
}
