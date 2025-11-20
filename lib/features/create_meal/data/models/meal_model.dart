class MealModel {
  final String idMeal;
  final String strMeal;
  final String imageUrl;
  // أضف أي حقول أخرى تحتاجها

  MealModel({
    required this.idMeal,
    required this.strMeal,
    required this.imageUrl,
  });

  // ⭐️ دالة المصنع: تحول الـ Map إلى كائن MealModel
  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      idMeal: json['idMeal'] as String,
      strMeal: json['strMeal'] as String,
      imageUrl: json['strMealThumb'] as String,
    );
  }
}
