import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/services/ai_catalog_service.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_composer.dart';
import 'package:i_iwara/app/utils/ai_token_format.dart';
import 'package:i_iwara/app/utils/fuzzy_match.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 手填模型名的输入框，敲字时在下方联想内置目录里的模型。
///
/// ⭐ 为什么要联想：中转往往拉不到 `/models`，或者拉到的名字和目录对不上，
/// 用户只能凭记忆敲模型名——敲错一个字的报错是 404，没人看得出是名字的问题。
/// 敲 `deep` 就把 `deepseek-*` 一族摆出来，比让人去翻文档靠谱。
///
/// 联想只是**建议**：选中会把 id 填进框里，但框里写什么就发什么，目录里没有
/// 的名字照样能加（中转常把模型改名）。
///
/// [extraIds]：除了目录，还一起参与联想的名字（例如向导里刚拉到的列表）。
/// 它们排在目录前面——那是这个端点**真有**的。
class AiModelIdField extends StatefulWidget {
  const AiModelIdField({
    super.key,
    required this.controller,
    this.focusNode,
    this.hint,
    this.icon,
    this.autofocus = false,
    this.extraIds = const [],
    this.onSubmitted,
    this.onSuggestionSelected,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? hint;
  final IconData? icon;
  final bool autofocus;
  final List<String> extraIds;

  /// 键盘回车。
  final ValueChanged<String>? onSubmitted;

  /// 从下拉里点了一条。给了就由调用方决定接下来做什么（向导里是直接加进列表），
  /// 没给就只把 id 填进输入框。
  final ValueChanged<String>? onSuggestionSelected;

  @override
  State<AiModelIdField> createState() => _AiModelIdFieldState();
}

/// 下拉里的一条：可能来自端点列表（[catalog] 可能为 null），也可能来自目录。
class _Suggestion {
  const _Suggestion(this.id, this.catalog, this.query);

  final String id;
  final AiCatalogModel? catalog;

  /// 生成这条时框里的字，给高亮用。
  final String query;
}

class _AiModelIdFieldState extends State<AiModelIdField> {
  /// 下拉的宽度跟输入框走。⛔ 不用 LayoutBuilder 量：这只件会放进对话框，
  /// 而对话框会按内容求固有宽度，LayoutBuilder 一被问固有尺寸就当场抛错。
  final GlobalKey _fieldKey = GlobalKey();
  FocusNode? _ownFocus;
  FocusNode get _focus => widget.focusNode ?? (_ownFocus ??= FocusNode());

  @override
  void dispose() {
    _ownFocus?.dispose();
    super.dispose();
  }

  Iterable<_Suggestion> _options(TextEditingValue value) {
    final q = value.text.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final out = <_Suggestion>[];
    final seen = <String>{};
    // 端点真有的那几条：同样走模糊匹配（敲 deev 也要能找到），按分排序。
    final fetched = [
      for (final id in widget.extraIds)
        if (fuzzyMatch(q, id) case final m?) (id, m.score),
    ]..sort((a, b) => b.$2.compareTo(a.$2));
    for (final (id, _) in fetched.take(4)) {
      if (seen.add(id)) {
        out.add(_Suggestion(id, AiCatalogService.modelOf(id), q));
      }
    }
    for (final m in AiCatalogService.searchCatalogModels(q)) {
      if (out.length >= 8) break;
      if (seen.add(m.id)) out.add(_Suggestion(m.id, m, q));
    }
    // 只剩一条且就是框里那串时不必再弹：用户已经敲完了。
    if (out.length == 1 && out.first.id.toLowerCase() == q) return const [];
    return out;
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<_Suggestion>(
      textEditingController: widget.controller,
      focusNode: _focus,
      optionsBuilder: _options,
      displayStringForOption: (s) => s.id,
      onSelected: (s) {
        widget.controller.value = TextEditingValue(
          text: s.id,
          selection: TextSelection.collapsed(offset: s.id.length),
        );
        widget.onSuggestionSelected?.call(s.id);
      },
      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) =>
          GlassInputSurface(
            key: _fieldKey,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              autofocus: widget.autofocus,
              autocorrect: false,
              // ⛔ 别加 enableSuggestions: false：Flutter 安卓引擎会把它映射成
              // TYPE_TEXT_VARIATION_VISIBLE_PASSWORD，国内 ROM 照样弹安全键盘。
              textInputAction: TextInputAction.done,
              style: const TextStyle(fontFamily: 'monospace'),
              // ⛔ 不调 onFieldSubmitted：那会替用户选中下拉里高亮的第一项，
              // 把他已经敲完整的名字换掉。回车的意思是「就要框里这串」。
              onSubmitted: (_) =>
                  widget.onSubmitted?.call(controller.text.trim()),
              decoration: glassFieldDecoration(
                context,
                hint: widget.hint,
                icon: widget.icon,
              ),
            ),
          ),
      optionsViewBuilder: (context, onSelected, options) => _SuggestionList(
        width:
            (_fieldKey.currentContext?.findRenderObject() as RenderBox?)
                ?.size
                .width ??
            320,
        options: options.toList(),
        onSelected: onSelected,
      ),
    );
  }
}

class _SuggestionList extends StatelessWidget {
  const _SuggestionList({
    required this.width,
    required this.options,
    required this.onSelected,
  });

  final double width;
  final List<_Suggestion> options;
  final AutocompleteOnSelected<_Suggestion> onSelected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final highlighted = AutocompleteHighlightedOption.of(context);
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            width: width,
            constraints: const BoxConstraints(maxHeight: 300),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: cs.outlineVariant, width: 0.6),
            ),
            clipBehavior: Clip.antiAlias,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 4),
              shrinkWrap: true,
              itemCount: options.length,
              itemBuilder: (context, i) => _SuggestionRow(
                suggestion: options[i],
                highlighted: i == highlighted,
                onTap: () => onSelected(options[i]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 把 [text] 里 [indices] 那几个字符套上 [hit] 样式，相邻的合成一段。
TextSpan _highlight(String text, List<int>? indices, TextStyle hit) {
  if (indices == null || indices.isEmpty) return TextSpan(text: text);
  final marks = indices.toSet();
  final spans = <TextSpan>[];
  var start = 0;
  while (start < text.length) {
    final on = marks.contains(start);
    var end = start + 1;
    while (end < text.length && marks.contains(end) == on) {
      end++;
    }
    spans.add(
      TextSpan(text: text.substring(start, end), style: on ? hit : null),
    );
    start = end;
  }
  return TextSpan(children: spans);
}

class _SuggestionRow extends StatelessWidget {
  const _SuggestionRow({
    required this.suggestion,
    required this.highlighted,
    required this.onTap,
  });

  final _Suggestion suggestion;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final catalog = suggestion.catalog;
    final name = catalog?.name;
    final facts = <String>[
      if (catalog?.contextWindow != null)
        t.ai.contextWindow(tokens: formatTokenCount(catalog!.contextWindow!)),
      if (catalog?.has(AiModelCapability.vision) ?? false) t.ai.capVision,
      if (catalog?.has(AiModelCapability.reasoning) ?? false) t.ai.capReasoning,
    ];
    final idMatch = fuzzyMatch(suggestion.query, suggestion.id);
    final showName = name != null && name != suggestion.id;
    // 命中的字：主色 + 加粗，没命中的保持原色——一眼看出 deev 落在哪几个字上。
    final hit = TextStyle(color: cs.primary, fontWeight: FontWeight.w800);
    return InkWell(
      onTap: onTap,
      child: Container(
        color: highlighted ? cs.primary.withValues(alpha: 0.08) : null,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              _highlight(suggestion.id, idMatch?.indices, hit),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.5,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w500,
                color: cs.onSurface,
              ),
            ),
            if (showName || facts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text.rich(
                  TextSpan(
                    children: [
                      // id 没命中、是显示名命中的那几条，高亮落在名字上。
                      if (showName)
                        _highlight(
                          name,
                          idMatch == null
                              ? fuzzyMatch(suggestion.query, name)?.indices
                              : null,
                          hit,
                        ),
                      if (facts.isNotEmpty)
                        TextSpan(
                          text: '${showName ? ' · ' : ''}${facts.join(' · ')}',
                        ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
