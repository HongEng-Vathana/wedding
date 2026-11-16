import 'package:flutter/material.dart';
import 'package:wedding/core/theme/app_palette.dart';
import 'package:wedding/core/theme/app_text_styles.dart';
import 'package:wedding/features/home/domain/entities/home_item.dart';

class HomeItemCard extends StatelessWidget {
  const HomeItemCard({super.key, required this.item});
  final HomeItem item;

  @override
  Widget build(BuildContext context) {
    final p = context.c;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: 110,
            height: 110,
            child: item.imageUrl == null
                ? _Placeholder(bg: p.surfaceAlt, fg: p.textHint)
                : Image.network(
                    item.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _Placeholder(bg: p.surfaceAlt, fg: p.textHint),
                  ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium),
                  const SizedBox(height: 4),
                  Text(item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium
                          ?.copyWith(color: p.textSecondary)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.bg, required this.fg});
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: bg,
        child: Center(child: Icon(Icons.image_outlined, color: fg)),
      );
}
