import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/item_repository.dart';
import 'items_event.dart';
import 'items_state.dart';

class ItemsBloc extends Bloc<ItemsEvent, ItemsState> {
  final ItemRepository _repository;

  ItemsBloc(this._repository) : super(ItemsLoading()) {
    on<FetchItems>((event, emit) async {
      await _fetchItems(emit);
    });

    on<RetryFetchItems>((event, emit) async {
      await _fetchItems(emit);
    });
  }

  Future<void> _fetchItems(Emitter<ItemsState> emit) async {
    emit(ItemsLoading());
    try {
      final items = await _repository.getItems();
      emit(ItemsLoaded(items));
    } catch (e) {
      emit(ItemsError('Failed to load: $e'));
    }
  }
}
