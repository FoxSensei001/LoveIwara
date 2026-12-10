import 'package:material_ui/material_ui.dart';

import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/services/tag_localization_service.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/detail/expandable_section_widget.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/detail/tags_display_widget.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/common/constants.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:url_launcher/url_launcher.dart';

/// Iwara 标签区块：可展开卡片 + 头部「原文/译文」切换按钮 + 标签流式布局。
///
/// 切换按钮放在卡片头部展开/收起按钮旁边（纯图标），作用于卡片内全部标签。
class IwaraTagsSection extends StatefulWidget {
  final List<Tag> tags;
  final void Function(Tag)? onTagTap;

  const IwaraTagsSection({super.key, required this.tags, this.onTagTap});

  @override
  State<IwaraTagsSection> createState() => _IwaraTagsSectionState();
}

class _IwaraTagsSectionState extends State<IwaraTagsSection> {
  /// 是否展示原始 key（false 时展示当前语言译名）。
  bool _showOriginal = false;

  /// 是否存在「译名与原始 key 不同」的标签——只有此时切换按钮才有意义。
  bool get _hasMeaningfulTranslation {
    for (final tag in widget.tags) {
      if (TagLocalizationService.displayName(tag.id) != tag.id) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    return ExpandableSectionWidget(
      title: t.common.iwaraTags,
      icon: Icons.label,
      headerAction: _hasMeaningfulTranslation
          ? IconButton(
              icon: Icon(_showOriginal ? Icons.translate : Icons.tag, size: 18),
              tooltip: _showOriginal
                  ? t.common.showTranslatedTag
                  : t.common.showOriginalTag,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: () => setState(() => _showOriginal = !_showOriginal),
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TagsDisplayWidget(
            tags: widget.tags,
            onTagTap: widget.onTagTap,
            showOriginal: _showOriginal,
          ),
          const SizedBox(height: 6),
          const _TagsPluginPromo(),
        ],
      ),
    );
  }
}

/// 标签卡底部的一行推荐：标签是作者在网页端打的，App 改不了；
/// 觉得不准，可以把我们给创作者做的网页插件推荐给作者。点开是说明 + 跳转。
class _TagsPluginPromo extends StatelessWidget {
  const _TagsPluginPromo();

  void _open(BuildContext context) {
    final t = slang.t.tagsPromo;
    showGlassBottomSheet<void>(
      context: context,
      builder: (context) {
        final cs = Theme.of(context).colorScheme;
        // 插件名片 → 一句话 → 2×2 功能格 → 按钮。以前是一整段说明文字，
        // 要读完才知道插件能干什么；现在功能一眼扫完，标签那格排第一并高亮。
        return GlassBottomSheet(
          title: t.title,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  // 插件自己的图标（与商店里那枚同一张），认得出来比通用拼图块强。
                  const _PluginIcon(size: 48),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Iwara Enhanced',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: cs.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          t.tagline,
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.35,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                t.intro,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.55,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 14),
              _PromoFeatureGrid(
                items: [
                  (Icons.translate_rounded, t.fTags, true),
                  (Icons.format_list_numbered_rounded, t.fPublish, false),
                  (Icons.edit_note_rounded, t.fDrafts, false),
                  (Icons.grid_view_rounded, t.fWall, false),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  launchUrl(
                    Uri.parse(CommonConstants.iwaraEnhancedUrl),
                    mode: LaunchMode.externalApplication,
                  );
                },
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(t.open),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _open(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Flexible(
              child: Text(
                slang.t.tagsPromo.line,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: cs.primary,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 16, color: cs.primary),
          ],
        ),
      ),
    );
  }
}

/// 插件功能 2×2 格。`(图标, 文案, 是否高亮)`；高亮那格用主色底，
/// 指明和「打标签」直接相关的就是它。
class _PromoFeatureGrid extends StatelessWidget {
  final List<(IconData, String, bool)> items;

  const _PromoFeatureGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget tile((IconData, String, bool) item) {
      final (icon, label, highlight) = item;
      final fg = highlight ? cs.primary : cs.onSurface;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: highlight
              ? cs.primary.withValues(alpha: 0.12)
              : cs.onSurface.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: highlight ? cs.primary : cs.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.3,
                  fontWeight: highlight ? FontWeight.w600 : FontWeight.w500,
                  color: fg,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      if (i > 0) rows.add(const SizedBox(height: 8));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: tile(items[i])),
              const SizedBox(width: 8),
              Expanded(
                child: i + 1 < items.length
                    ? tile(items[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }
}

/// Iwara Enhanced 的图标。图片自带圆角底板，这里只按尺寸裁一下圆角。
class _PluginIcon extends StatelessWidget {
  const _PluginIcon({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.22),
      child: Image.asset(
        'assets/images/iwara_enhanced_icon.png',
        width: size,
        height: size,
        filterQuality: FilterQuality.medium,
      ),
    );
  }
}
