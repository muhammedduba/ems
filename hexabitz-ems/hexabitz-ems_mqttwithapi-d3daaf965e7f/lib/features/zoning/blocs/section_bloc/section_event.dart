part of 'section_bloc.dart';

abstract class SectionEvent {
  const SectionEvent();
}

class FetchSectionsData extends SectionEvent {
  FetchSectionsData();
}

class SetSectionData extends SectionEvent {
  final SectionModel? sectionModel;
  SetSectionData({this.sectionModel});
}

class DeleteSectionData extends SectionEvent {
  final int? sectionModelId;
  DeleteSectionData({this.sectionModelId});
}

class RefreshSectionPage extends SectionEvent {
  RefreshSectionPage();
}
