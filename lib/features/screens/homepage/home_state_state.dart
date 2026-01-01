part of 'home_state_cubit.dart';

@immutable
abstract class HomeStateState {}

 class HomeInitial extends HomeStateState {}
class HomeLoading extends HomeStateState {}
class HomeSucess extends HomeStateState {
   final List<ArticalModel> model;
   HomeSucess(this.model);
}
class HomeFailure extends HomeStateState {
 final String msg;
  HomeFailure(this.msg);
}
