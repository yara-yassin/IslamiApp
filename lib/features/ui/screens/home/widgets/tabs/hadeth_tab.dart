import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../hadeth_tab_widgets/hadeth_card.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  late Future<List<String>> hadethList;

  @override
  void initState() {
    super.initState();
    hadethList = loadHadeth();
  }

  Future<List<String>> loadHadeth() async {
    List<String> hadeths = [];

    for (int i = 1; i <= 50; i++) {
      final hadeth = await rootBundle.loadString('assets/Hadeeth/h$i.txt');

      hadeths.add(hadeth);
    }

    return hadeths;
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return FutureBuilder<List<String>>(
      future: hadethList,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading Hadeth: ${snapshot.error}',
              textAlign: TextAlign.center,
            ),
          );
        }

        final hadeths = snapshot.data!;

        return CarouselSlider.builder(
          itemCount: hadeths.length,
          itemBuilder: (context, index, realIndex) {
            return HadethCard(hadethContent: hadeths[index]);
          },
          options: CarouselOptions(
            height: screenHeight * 0.68,
            viewportFraction: 0.78,
            initialPage: 0,
            enableInfiniteScroll: true,
            enlargeCenterPage: true,
            scrollDirection: Axis.horizontal,
          ),
        );
      },
    );
  }
}
