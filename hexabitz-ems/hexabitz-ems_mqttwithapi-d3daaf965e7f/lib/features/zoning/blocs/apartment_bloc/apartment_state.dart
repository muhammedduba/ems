part of 'apartment_bloc.dart';

abstract class ApartmentState {
  final int rebuildNUmber;
  const ApartmentState({this.rebuildNUmber = 0});
}

class ApartmentInitial extends ApartmentState {}

class ApartmentLoading extends ApartmentState {
  ApartmentLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ApartmentLoaded extends ApartmentState {
  final ApartmentsModel? apartmentsModel;
  final SectionsModel? sectionsModel;

  ApartmentLoaded(
      {this.apartmentsModel, this.sectionsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ApartmentLoadError extends ApartmentState {
  final BaseError error;

  ApartmentLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
