import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:task_manager/features/home/domain/usecases/get_users.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUsers getUsers;
  HomeBloc(this.getUsers) : super(HomeInitialState()) {
    on<LoadedHomeEvent>((event, emit) async {
      // TODO: implement event handler
      emit(HomeLoadingState());
      try {
        // Simulate fetching data
        final users = await getUsers();
        emit(HomeSuccessState(users: users));
      } catch (e) {
        emit(HomeFailureState(errorMessage: e.toString()));
      }
    });

    on<NavItemClickEvent>((event, emit) async {
      emit(NavUpdatedState(index:event.index));
      if(event.index==0){
        emit(HomeLoadingState());
        // add(LoadedHomeEvent());

      }


    });

  }
}
