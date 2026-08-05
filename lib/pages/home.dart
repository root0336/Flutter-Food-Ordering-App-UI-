// lib/home.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutterp1/models/category_model.dart';
import 'package:flutterp1/models/diet_model.dart';
import 'package:flutterp1/models/popular_model.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<CategoryModel> categories = [];
  List<DietModel> diets = [];
  List<PopularDietsModel> popularDiets = [];

  @override
  void initState() {
    super.initState();
    getInitialInfo();
  }

  void getInitialInfo() {
    categories = CategoryModel.getCategories();
    diets = DietModel.getDiets();
    popularDiets = PopularDietsModel.getPopularDiets();
    // If your models are async or fetch from an API, use setState after await.
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Use SafeArea and a single ListView for the whole page
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 30),
          children: [
            const SizedBox(height: 12),
            _searchField(),
            const SizedBox(height: 30),
            _categoriesSection(),
            const SizedBox(height: 30),
            _dietSection(),
            const SizedBox(height: 30),
            _popularSection(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        'Breakfast',
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.white,
      elevation: 0.0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () {},
        child: Container(
          margin: const EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFF4F6FA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: SvgPicture.asset(
            'assets/icons/mdi--keyboard-arrow-left.svg',
            height: 20,
            width: 20,
            fit: BoxFit.contain,
          ),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            width: 37,
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6FA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: SvgPicture.asset(
              'assets/icons/mdi--ellipsis-horizontal.svg',
              height: 25,
              width: 25,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }

  Widget _searchField() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        // subtle shadow
        boxShadow: [
          BoxShadow(
            color: const Color(0xff101161).withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(14),
          hintText: 'Search Pancakes',
          hintStyle: const TextStyle(color: Color(0xffDDDADA), fontSize: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(
              'assets/icons/material-symbols-light--search.svg',
              width: 18,
              height: 18,
            ),
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: SvgPicture.asset(
              'assets/icons/mage--filter.svg',
              width: 20,
              height: 20,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _categoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text(
            'Category',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 120,
          child: ListView.separated(
            padding: const EdgeInsets.only(left: 20, right: 20),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              final category = categories[index];
              return Container(
                width: 110,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: category.boxColor.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: _buildSvgSafe(category.iconPath),
                      ),
                    ),
                    Text(
                      category.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _dietSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text(
            'Recommendation\nfor Diet',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 250,
          child: ListView.separated(
            itemCount: diets.length,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20, right: 20),
            separatorBuilder: (_, __) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              final diet = diets[index];
              return Container(
                width: 210,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff1D1617).withOpacity(0.07),
                      offset: const Offset(0, 10),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // icon
                    SizedBox(
                      height: 90,
                      child: Center(
                        child: _buildSvgSafe(
                          diet.iconPath,
                          width: 110,
                          height: 90,
                        ),
                      ),
                    ),

                    // title
                    Text(
                      diet.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    // subtitle (duration | calorie)
                    Text(
                      '${diet.duration} | ${diet.calorie}',
                      style: const TextStyle(
                        color: Color(0xff7B6F72),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    // view button (rounded gradient)
                    GestureDetector(
                      onTap: () {
                        // toggle view selection as an example
                        setState(() {
                          diet.viewIsSelected = !diet.viewIsSelected;
                        });
                      },
                      child: Container(
                        height: 42,
                        width: 120,
                        decoration: BoxDecoration(
                          gradient:
                              diet.viewIsSelected
                                  ? const LinearGradient(
                                    colors: [
                                      Color(0xff9DCEFF),
                                      Color(0xff92A3FD),
                                    ],
                                  )
                                  : null,
                          color:
                              diet.viewIsSelected ? null : Colors.transparent,
                          borderRadius: BorderRadius.circular(40),
                          border:
                              diet.viewIsSelected
                                  ? null
                                  : Border.all(
                                    color: const Color(
                                      0xffC58BF2,
                                    ).withOpacity(0.15),
                                  ),
                        ),
                        child: Center(
                          child: Text(
                            'View',
                            style: TextStyle(
                              color:
                                  diet.viewIsSelected
                                      ? Colors.white
                                      : const Color(0xffC58BF2),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _popularSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Popular',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: popularDiets.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final item = popularDiets[index];
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: item.boxIsSelected ? Colors.white : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff1D1617).withOpacity(0.06),
                      offset: const Offset(0, 8),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // icon
                    SizedBox(
                      width: 64,
                      height: 64,
                      child: _buildSvgSafe(item.iconPath),
                    ),

                    const SizedBox(width: 12),

                    // main text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${item.level} | ${item.duration} | ${item.calorie}',
                            style: const TextStyle(
                              color: Color(0xff7B6F72),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // arrow button
                    GestureDetector(
                      onTap: () {
                        // open detail
                      },
                      child: SvgPicture.asset(
                        'assets/icons/button-svgrepo-com.svg',
                        width: 28,
                        height: 28,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Helper that loads an SVG safely and provides a fallback (empty box)
  Widget _buildSvgSafe(String assetPath, {double? width, double? height}) {
    // NOTE about devicon cake svg:
    // If you still have 'devicon--cakephp(1).svg' and it's not showing, that
    // file often contains <style> or unsupported tags. Replace it with a cleaned
    // SVG like 'assets/icons/cake.svg' or convert it to PNG and use Image.asset.
    try {
      return SvgPicture.asset(
        assetPath,
        width: width,
        height: height,
        fit: BoxFit.contain,
      );
    } catch (e) {
      // If SvgPicture.asset throws (bad svg), show an empty circle placeholder.
      return Container(
        width: width ?? 40,
        height: height ?? 40,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      );
    }
  }
}
