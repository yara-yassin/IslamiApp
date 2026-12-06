import 'package:flutter/material.dart';

import '../../../../../../core/images/images.dart';

class SearchWidget extends StatelessWidget {
  final TextEditingController searchController;
  final Function(String) onChanged;

  const SearchWidget({
    super.key,
    required this.searchController,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextField(
      style: theme.textTheme.titleMedium,
      controller: searchController,
      cursorColor: theme.colorScheme.primary,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Sura Name',
        hintStyle: theme.inputDecorationTheme.hintStyle,
        prefixIcon: Image.asset(
          AppImages.quranLogo,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
