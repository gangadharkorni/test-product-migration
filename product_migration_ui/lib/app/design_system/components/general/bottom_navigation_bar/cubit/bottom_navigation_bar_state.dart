import 'package:equatable/equatable.dart';

class BottomNavigationBarState extends Equatable {
  const BottomNavigationBarState({required this.cartQuantity});

  factory BottomNavigationBarState.initial({required int? cartQuantity}) => BottomNavigationBarState(cartQuantity: cartQuantity ?? 0);

  final int cartQuantity;

  BottomNavigationBarState copyWith({int? cartQuantity}) => BottomNavigationBarState(cartQuantity: cartQuantity ?? this.cartQuantity);

  @override
  List<Object> get props => [cartQuantity];
}
