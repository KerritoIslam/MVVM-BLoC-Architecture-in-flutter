import 'api_client.dart';

class ItemRepository {
  final ApiClient _apiClient;

  ItemRepository(this._apiClient);

  Future<List<Map<String, dynamic>>> getItems() => _apiClient.fetchItems();
}
