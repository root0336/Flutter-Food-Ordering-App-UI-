class DietModel {
  final String name;
  final String iconPath;
  final String duration;
  final String calorie;
  bool viewIsSelected;

  DietModel({
    required this.name,
    required this.iconPath,
    required this.duration,
    required this.calorie,
    required this.viewIsSelected,
  });

  static List<DietModel> getDiets() {
    List<DietModel> diets = [];
    diets.add(
      DietModel(
        name: 'Honey Pancake',
        iconPath: 'assets/icons/pancake-svgrepo-com.svg',
        duration: '30 mins',
        calorie: '180kcal',
        viewIsSelected: true,
      ),
    );
    return diets;
  }
}
