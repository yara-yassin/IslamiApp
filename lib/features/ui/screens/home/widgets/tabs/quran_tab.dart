import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../core/routes/app_routes.dart';
import '../../../../../../data/suras_list.dart';
import '../../../../../../models/recent_suras_data.dart';
import '../../../Home/widgets/quran_tab_widgets/most_recently_widget.dart';
import '../../../Home/widgets/quran_tab_widgets/search_widget.dart';
import '../../../Home/widgets/quran_tab_widgets/sura_item_widget.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final TextEditingController searchController = TextEditingController();

  String searchText = '';

  List<int> get filteredSuras {
    return List.generate(
      SurasList.englishQuranSurahs.length,
      (index) => index,
    ).where((index) {
      final englishName = SurasList.englishQuranSurahs[index].toLowerCase();

      final arabicName = SurasList.arabicAuranSuras[index];

      return englishName.contains(searchText.toLowerCase()) ||
          arabicName.contains(searchText);
    }).toList();
  }

  Future<void> openSura(int index) async {
    try {
      // Load Sura before opening the details screen
      final suraContent = await rootBundle.loadString(
        'assets/Suras/${index + 1}.txt',
      );

      if (!mounted) return;

      // Add Sura to recent list
      RecentSuras.add(index);

      // Open Sura Details
      await Navigator.pushNamed(
        context,
        AppRoutes.suraDetailsRouteName,
        arguments: {'suraIndex': index, 'suraContent': suraContent},
      );

      if (!mounted) return;

      // Update Recent Suras after returning
      setState(() {});
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading Sura: $e')));
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Search Widget
          SearchWidget(
            searchController: searchController,
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
          ),

          const SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Most Recently
                  if (RecentSuras.recentSura.isNotEmpty &&
                      searchText.trim().isEmpty) ...[
                    Text(
                      'Most Recently',
                      style: IslamiAppFonts.font16W700White,
                    ),

                    const SizedBox(height: 12),

                    RecentSurasSection(onSuraTap: openSura),

                    const SizedBox(height: 15),
                  ],

                  // Suras List
                  Text('Suras List', style: IslamiAppFonts.font16W700White),

                  const SizedBox(height: 10),

                  if (filteredSuras.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(25),
                      child: Center(
                        child: Text(
                          'No Suras Found',
                          style: IslamiAppFonts.font16W700White,
                        ),
                      ),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredSuras.length,
                      separatorBuilder: (context, index) {
                        return const Padding(
                          padding: EdgeInsets.only(left: 43),
                          child: Divider(color: Colors.white, thickness: 0.7),
                        );
                      },
                      itemBuilder: (context, index) {
                        final suraIndex = filteredSuras[index];

                        return SuraItem(
                          index: suraIndex,
                          onTap: () => openSura(suraIndex),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
