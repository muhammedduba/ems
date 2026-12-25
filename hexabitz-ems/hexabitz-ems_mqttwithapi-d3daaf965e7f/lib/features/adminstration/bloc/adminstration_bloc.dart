import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';

part 'adminstration_event.dart';
part 'adminstration_state.dart';

class AdminstrationBloc extends Bloc<AdminstrationEvent, AdminstrationState> {
  AdminstrationBloc() : super(AdminstrationInitial()) {
    on<FetchAdminstrationUsersData>((event, emit) async {
      emit(AdminstrationLoading());
      emit(AdminstrationUsersLoaded(token: ''));
    });

    on<FetchAdminstrationpermissionData>((event, emit) async {
      emit(AdminstrationLoading());
      emit(AdminstrationpermissionLoaded(token: ''));
    });
  }
}
