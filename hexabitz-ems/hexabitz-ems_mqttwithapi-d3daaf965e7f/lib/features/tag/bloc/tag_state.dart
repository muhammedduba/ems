part of 'tag_bloc.dart';

abstract class TagState {
  final int rebuildNUmber;
  const TagState({this.rebuildNUmber = 0});
}

class TagInitial extends TagState {}

class TagLoading extends TagState {
  TagLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class TagLoaded extends TagState {
  final TagsModel? tags;

  TagLoaded({this.tags, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class TagLoadError extends TagState {
  final BaseError error;

  TagLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
