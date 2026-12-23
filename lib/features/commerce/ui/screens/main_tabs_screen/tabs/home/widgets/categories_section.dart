import 'package:ecommerce_c19/core/theme/colors.dart';
import 'package:ecommerce_c19/features/commerce/domain/entity/category.dart';
import 'package:ecommerce_c19/features/commerce/ui/screens/main_tabs_screen/tabs/home/cubit/home_cubit.dart';
import 'package:ecommerce_c19/features/commerce/ui/screens/main_tabs_screen/tabs/home/cubit/home_state.dart';
import 'package:ecommerce_c19/features/commerce/ui/screens/main_tabs_screen/tabs/home/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    Column(mainAxisAlignment: MainAxisAlignment.start,)
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.categoriesApi.isSuccess) {
          return buildCategoriesView(state.categoriesApi.data!);
        } else if (state.categoriesApi.hasError) {
          return SizedBox.shrink();
        } else {
          return const CategoriesSectionShimmer();
        }
      },
    );
  }

  buildCategoriesView(List<Category> categories) => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Categories',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'view all',
              style: TextStyle(fontSize: 14, color: AppColors.primary),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      SizedBox(
        height: 230,
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 12,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) {
            return CategoryItem(category: categories[index]);
          },
        ),
      ),
    ],
  );
}

class CategoriesSectionShimmer extends StatelessWidget {
  const CategoriesSectionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(height: 18, width: 90,color: Colors.white),
              Container(height: 18, width: 80,color: Colors.white),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 230,
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 18,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 12,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      width: 65,
                      height: 65,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                          color: Colors.white
                      ),
                      child: ClipOval(
                        child: Container(
                        color: Colors.white
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(height: 18, width: 65, color: Colors.white),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
