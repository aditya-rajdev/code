import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import 'app_sidebar.dart';
import 'app_topbar.dart';

class AppLayout extends StatelessWidget {
  final Widget child;
  final String title;
  final String currentRoute;
  final Widget? leading;
  final List<Widget>? topbarActions;
  final bool hideSidebar;
  final Widget? rightPanel;

  const AppLayout({
    super.key,
    required this.child,
    required this.title,
    required this.currentRoute,
    this.leading,
    this.topbarActions,
    this.hideSidebar = false,
    this.rightPanel,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < AppDimensions.mobileBreakpoint;
        final isTablet = constraints.maxWidth >= AppDimensions.mobileBreakpoint &&
            constraints.maxWidth < AppDimensions.tabletBreakpoint;
        final isWideDesktop = constraints.maxWidth >= 1200;

        if (hideSidebar) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    AppTopbar(
                      title: title,
                      leading: leading,
                      actions: topbarActions,
                    ),
                    const SizedBox(height: 12),
                    Expanded(child: child),
                  ],
                ),
              ),
            ),
          );
        }

        // Mobile layout with drawer
        if (isMobile) {
          return Scaffold(
            backgroundColor: AppColors.background,
            drawer: Drawer(
              backgroundColor: AppColors.background,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AppSidebar(currentRoute: currentRoute),
                ),
              ),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Builder(
                      builder: (ctx) => AppTopbar(
                        title: title,
                        leading: leading ??
                            IconButton(
                              icon: const Icon(Icons.menu_rounded),
                              onPressed: () => Scaffold.of(ctx).openDrawer(),
                            ),
                        actions: topbarActions,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(child: child),
                  ],
                ),
              ),
            ),
          );
        }

        // Desktop / Tablet layout with fixed Neo-brutalist sidebar & optional 3rd right panel
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppSidebar(
                    currentRoute: currentRoute,
                    isCompact: isTablet,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppTopbar(
                          title: title,
                          leading: leading,
                          actions: topbarActions,
                        ),
                        const SizedBox(height: 14),
                        Expanded(
                          child: (isWideDesktop && rightPanel != null)
                              ? SingleChildScrollView(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(child: child),
                                      const SizedBox(width: 16),
                                      SizedBox(
                                        width: 290,
                                        child: rightPanel!,
                                      ),
                                    ],
                                  ),
                                )
                              : child,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
