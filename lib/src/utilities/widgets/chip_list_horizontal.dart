import 'package:flutter/material.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/no_glare_scroll_behaviour.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';

class ChipListHorizontal extends StatelessWidget {
  const ChipListHorizontal({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      width: 36,
      child: ScrollConfiguration(
        behavior: NoGlareScrollBehavior(),
        child: ListView.separated(
          itemCount: items.length,
          scrollDirection: Axis.horizontal,
          separatorBuilder: (_, __) => SizedBox(width: 6.toScale),
          itemBuilder: (_, int index) {
            if (items[index].isEmpty) return const SizedBox();

            return Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: ColorPallet.primaryPurple.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(4.toScale),
              ),
              child: Text(
                items[index],
                style: ThemeService.bodyText2.copyWith(
                  color: ColorPallet.primaryPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
