class ApiClient {
  Future<String> fetchData() async {
    await Future.delayed(const Duration(seconds: 1));
    return 'Data from API';
  }
}
