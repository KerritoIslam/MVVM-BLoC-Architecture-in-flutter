import 'package:equatable/equatable.dart';

abstract class ItemsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ItemsLoading extends ItemsState {}

class ItemsLoaded extends ItemsState {
  final List<Map<String, dynamic>> items;

  ItemsLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class ItemsError extends ItemsState {
  final String message;

  ItemsError(this.message);

  @override
  List<Object?> get props => [message];
}
