import 'package:bloc/bloc.dart';
import 'package:debt_manager_app/app/enum/ui_state.dart';
import 'package:debt_manager_app/app/local_storage/local_storage.dart';
import 'package:debt_manager_app/data/user/user.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  var local = LocalStorage();
  HomeBloc() : super(HomeState()) {
    on<LoadUserData>((event, emit) async {
      emit(state.copyWith(uiState: UIState.loading));
      try {
        var user = await local.getUserData();
        emit(state.copyWith(uiState: UIState.success, user: user));
      } catch (e) {
        emit(
          state.copyWith(uiState: UIState.error, errorMessage: e.toString()),
        );
      }
    });
  }
}
