import 'package:equatable/equatable.dart';

abstract class HomeScreenStates extends Equatable {
  const HomeScreenStates();
}

class HomeInitialState extends HomeScreenStates {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadingHomeScreen extends HomeScreenStates {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SuccessHomeScreenItems extends HomeScreenStates {
  // final HomeScreenModel homeScreenModel;
  SuccessHomeScreenItems();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ErrorHomeScreenItems extends HomeScreenStates {
  final String message;
  ErrorHomeScreenItems({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}

class LoadingMenuScreen extends HomeScreenStates {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SuccessMenuScreenItems extends HomeScreenStates {
  // final HomeScreenModel homeScreenModel;
  SuccessMenuScreenItems();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ErrorMenuScreenItems extends HomeScreenStates {
  final String message;
  ErrorMenuScreenItems({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}

class ChangeDarkAndLightMode extends HomeScreenStates {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
