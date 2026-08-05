class PopularDietsModel {
  final String name;
  final String iconPath;
  final String level;
  final String duration;
  final String calorie;
  final bool boxIsSelected;

  PopularDietsModel({
    required this.name,
    required this.iconPath,
    required this.level,
    required this.duration,
    required this.calorie,
    required this.boxIsSelected,
  });

  static List<PopularDietsModel> getPopularDiets() {
    List<PopularDietsModel> popularDiets = [];
    popularDiets.add(
      PopularDietsModel(
        name: 'Bluberry Pancake',
        iconPath: 'assets/icons/pancakes-food-and-restaurant-svgrepo-com.svg',
        level: 'Medium',
        duration: '30 mins',
        calorie: '230kcal',
        boxIsSelected: true,
      ),
    );
    return popularDiets;
  }
}
