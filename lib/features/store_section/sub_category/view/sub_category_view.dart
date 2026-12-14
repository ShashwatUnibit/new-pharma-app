import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/bottom_nav_bar.dart';
import 'package:drHeals/core/widgets/category_item.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:flutter/material.dart';

class SubCategoryView extends StatelessWidget {
  const SubCategoryView({super.key, required this.categoryItems, required this.categoryName});

  final List<Categories> categoryItems;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: AppBarComponent().buildAppBar(title: categoryName),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            if (categoryItems.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(child: Text("No sub categories available", style: context.textStyles.titleMedium)),
              )
            else
              ...categoryItems.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CategoryItem(item: item),
                ),
              ),
          ],
        ),
        bottomNavigationBar: BottomNavBarComponent(activeIndex: 3),
      ),
    );
  }
}
