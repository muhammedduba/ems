import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/row_bottom_widget.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/tag/bloc/tag_bloc.dart';
import 'package:ems/features/tag/models/tag_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/strings_manager/strings_manager.dart';

class TagRow extends StatefulWidget {
  const TagRow({
    required this.hight,
    required this.viewContext,
    this.isEdit = false,
    this.tag = const TagModel(id: 0, name: '_'),
  });
  final double hight;
  final BuildContext viewContext;
  final bool isEdit;
  final TagModel tag;
  @override
  State<TagRow> createState() => _TagRowState();
}

class _TagRowState extends State<TagRow> {
  late TextEditingController _tagRowTextfieldController;
  final _formkey = GlobalKey<FormState>();

  void setTagData() {
    if (_formkey.currentState!.validate()) {
      var tagName = _tagRowTextfieldController.text;
      var tagModel =
          TagModel(id: widget.isEdit ? widget.tag.id : 0, name: tagName);
      BlocProvider.of<TagBloc>(widget.viewContext)
          .add(SetTagData(tagModel: tagModel));
    }
  }

  @override
  void initState() {
    super.initState();
    _tagRowTextfieldController = TextEditingController();
    _tagRowTextfieldController.text = widget.isEdit ? widget.tag.name : '';
  }

  @override
  void dispose() {
    //  _tagRowTextfieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Card(child: LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Card(
              child: ListTile(
                dense: true,
                leading:  SizedBox(
                  width: 180,
                  child: AutoSizeText(
                    StringsManager.name_with_two_dots.tr(),
                    style:
                        TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
                  ),
                ),
                title: SizedBox(
                  height: 60,
                  width: 250,
                  child: Form(
                    key: _formkey,
                    autovalidateMode: AutovalidateMode.always,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty || value == '') {
                          return StringsManager.this_field_cannot_be_empty.tr();
                        }
                        return null;
                      },
                      textAlignVertical: TextAlignVertical.center,
                      maxLines: 1,
                      controller: _tagRowTextfieldController,
                      decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.fromLTRB(5.0, 1.0, 5.0, 1.0),
                        isDense: false,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(5.0),
                          ),
                        ),
                        suffixIcon: _tagRowTextfieldController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                splashRadius: 25,
                                onPressed: () {
                                  setState(() {
                                    _tagRowTextfieldController.clear();
                                  });
                                },
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              child: BlocListener(
                bloc: BlocProvider.of<TagBloc>(widget.viewContext),
                listener: (context, TagState state) {
                  if (state is TagLoaded && state.rebuildNUmber == 1) {
                    Navigator.pop(context);
                  }
                },
                child: BlocBuilder(
                  bloc: BlocProvider.of<TagBloc>(widget.viewContext),
                  builder: (context, state) {
                    if (state is TagLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is TagLoadError) {
                      return SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 12),
                          child: Flex(
                            direction: Responsive.isMobile(context)
                                ? Axis.vertical
                                : Axis.horizontal,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 200,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: AutoSizeText(
                                    _tagRowTextfieldController.text.isNotEmpty
                                        ? state.error.msg
                                        : '',
                                    style: TextStyle(
                                        color: Colors.red[600],
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              SizedBox(
                                  width: 150,
                                  child:
                                      RowButtomWidget(addFunction: setTagData)),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 5, top: 12, bottom: 12),
                          child: RowButtomWidget(addFunction: setTagData),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        );
      },
    ));
  }
}
