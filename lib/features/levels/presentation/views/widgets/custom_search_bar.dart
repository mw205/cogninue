import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: AppTextStyles.kBlack18FontW500,
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: ColorName.surfaceContainerQuanternary,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
