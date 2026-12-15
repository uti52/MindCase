import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/theme/app_typography.dart';

enum MindCasePageStyle { special, courier, evidenceBoard }

class MindCaseScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? bottomNavigationBar;
  final bool showBack;
  final bool scrollable;
  final MindCasePageStyle pageStyle;

  const MindCaseScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.bottomNavigationBar,
    this.showBack = true,
    this.scrollable = true,
    this.pageStyle = MindCasePageStyle.courier,
  });

  @override
  Widget build(BuildContext context) {
    final isBoard = pageStyle == MindCasePageStyle.evidenceBoard;

    final titleStyle = pageStyle == MindCasePageStyle.special
        ? AppTypography.specialElite(size: 22, color: AppColors.white)
        : isBoard
        ? AppTypography.caveat(size: 28, color: AppColors.white)
        : AppTypography.courier(size: 22, color: AppColors.white);

    final content = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: Padding(padding: const EdgeInsets.all(24), child: body),
      ),
    );

    final theme = Theme.of(context);

    return Theme(
      data: isBoard
          ? theme.copyWith(
              textTheme: theme.textTheme.apply(
                fontFamily: AppTypography.courier().fontFamily,
              ),
            )
          : theme,

      child: Scaffold(
        backgroundColor: isBoard ? AppColors.navy : AppColors.white,

        appBar: AppBar(
          automaticallyImplyLeading: showBack,
          title: Text(title, style: titleStyle),
          actions: actions,
        ),

        body: SafeArea(
          child: scrollable ? SingleChildScrollView(child: content) : content,
        ),

        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}
