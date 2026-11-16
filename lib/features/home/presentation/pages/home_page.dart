import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wedding/core/responsive/responsive.dart';
import 'package:wedding/core/widgets/app_logo.dart';
import 'package:wedding/core/widgets/error_view.dart';
import 'package:wedding/features/home/presentation/controllers/home_controller.dart';
import 'package:wedding/features/home/presentation/widgets/home_item_card.dart';
import 'package:wedding/features/home/presentation/widgets/home_shimmer.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = context.responsive(mobile: 1, tablet: 2, desktop: 3);

    return Scaffold(
      appBar: AppBar(title: const AppLogo(width: 40)),
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: 1100,
          child: Padding(
            padding: EdgeInsets.all(context.pagePadding),
            child: Obx(() {
              if (controller.isLoading.value) return const HomeShimmer();

              final error = controller.error.value;
              if (error != null) {
                return ErrorView(message: error, onRetry: controller.load);
              }

              final items = controller.items;
              return RefreshIndicator(
                onRefresh: controller.load,
                child: items.isEmpty
                    ? ListView(children: const [
                        SizedBox(height: 120),
                        Center(child: Text('Nothing here yet')),
                      ])
                    : GridView.builder(
                        itemCount: items.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent: 110,
                        ),
                        itemBuilder: (_, i) => HomeItemCard(item: items[i]),
                      ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
