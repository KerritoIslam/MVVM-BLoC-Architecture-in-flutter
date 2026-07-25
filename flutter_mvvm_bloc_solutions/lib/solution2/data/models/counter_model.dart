class CounterModel {
  int count;
  
  CounterModel({this.count = 0});
  
  factory CounterModel.fromJson(Map<String, dynamic> json) {
    return CounterModel(count: json['count'] ?? 0);
  }
}
