part of 'tag_bloc.dart';

abstract class TagEvent {
  const TagEvent();
}

class FetchTagData extends TagEvent {
  FetchTagData();
}

// class SetTagFromJson extends TagEvent {
//   final TagFromJson? parametersFromJson;
//   SetTagFromJson({this.parametersFromJson});
// }

class SetTagData extends TagEvent {
  final TagModel? tagModel;
  SetTagData({this.tagModel});
}

class DeleteTagData extends TagEvent {
  final int? tagModelId;
  DeleteTagData({this.tagModelId});
}

class RefreshTagPage extends TagEvent {
  RefreshTagPage();
}
