part of 'apartment_bloc.dart';

abstract class ApartmentEvent {
  const ApartmentEvent();
}

class FetchApartmentsData extends ApartmentEvent {
  FetchApartmentsData();
}

class SetApartmentData extends ApartmentEvent {
  final ApartmentModel? apartmentModel;
  SetApartmentData({this.apartmentModel});
}

class DeleteApartmentData extends ApartmentEvent {
  final int? apartmentModelId;
  DeleteApartmentData({this.apartmentModelId});
}

class RefreshApartmentPage extends ApartmentEvent {
  RefreshApartmentPage();
}
