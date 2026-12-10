import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/services/content_block_service.dart';
import 'package:i_iwara/app/services/user_preference_service.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/tag_detail_dialog.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 作品详情里的标签墙（视频详情、图库详情、卡片预览弹窗共用）。
///
/// 内部是统一的 [TagDisplay]：按分组排序，点标签 = [onTagTap]（跳标签列表）；
/// 末尾「⋯」打开操作表：看视频 / 常用（常用标签池）/ 屏蔽（本地屏蔽规则）/
/// 复制 / 详情（译名、原名、复制、翻译反馈）。标签上的长按 / 右键也打开详情，
/// 只做加速。
///
/// 「原文/译文」切换由外层（如 `IwaraTagsSection`）通过 [showOriginal] 控制。
class TagsDisplayWidget extends StatelessWidget {
  final List<Tag> tags;
  final Function(Tag)? onTagTap;

  /// 是否展示原始 key（false 时展示当前语言译名）。
  final bool showOriginal;

  /// 旧参数，保留只为不改调用点；间距由 [TagDisplay] 统一决定。
  final double spacing;
  final double runSpacing;

  const TagsDisplayWidget({
    super.key,
    required this.tags,
    this.onTagTap,
    this.showOriginal = false,
    this.spacing = 8.0,
    this.runSpacing = 4.0,
  });

  /// 本地屏蔽 / 取消屏蔽（写本地屏蔽规则，不碰账号上的标签黑名单），与标签
  /// 详情弹窗里的同名动作一致。
  static Future<void> _toggleBlock(ContentBlockService service, String id) {
    final t = slang.t.settings.blockSettings;
    if (service.isTagBlocked(id)) {
      final done = service.unblockTag(id);
      showAppToast(t.tagUnblocked, type: AppToastType.success);
      return done;
    }
    final done = service.blockTags([id]);
    showAppToast(t.tagBlocked, type: AppToastType.success);
    return done;
  }

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();
    final byId = {for (final tag in tags) tag.id: tag};
    Tag tagOf(String id) => byId[id] ?? tagModelOf(id);

    final pref = Get.isRegistered<UserPreferenceService>()
        ? Get.find<UserPreferenceService>()
        : null;
    final blocker = Get.isRegistered<ContentBlockService>()
        ? Get.find<ContentBlockService>()
        : null;
    final tap = onTagTap;

    return TagDisplay(
      tags: [for (final tag in tags) tag.id],
      original: showOriginal,
      // 没给跳转时保持旧行为：点一下复制原名。
      onTap: (id) => tap != null ? tap(tagOf(id)) : copyTagText(id),
      onWatch: tap == null ? null : (id) => tap(tagOf(id)),
      onToggleFavorite: pref == null
          ? null
          : (id) {
              if (pref.isUserSearchTagId(id)) {
                pref.removeVideoSearchTagById(id);
              } else {
                pref.addVideoSearchTag(tagOf(id));
              }
            },
      isFavorite: pref?.isUserSearchTagId,
      onBlock: blocker == null ? null : (id) => _toggleBlock(blocker, id),
      isBlocked: blocker?.isTagBlocked,
      onInfo: (id) => showTagDetailDialog(context, tagOf(id)),
    );
  }
}
