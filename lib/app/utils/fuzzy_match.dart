/// 子序列模糊匹配：查询的每个字符按顺序出现在文本里就算命中，允许中间跳字。
///
/// 用途是手敲模型名时的联想——敲 `deev` 要能找到 `deepseek-v4.1-flash`
/// （d·e·e…-v），敲 `g4o` 要能找到 `gpt-4o`。普通「包含」做不到这点。
///
/// 分数只用来排序，绝对值没有含义。规则（从重到轻）：
/// - 整串连续包含的远高于跳字的，以它开头的再高一档；
/// - 跳字时，连着命中、落在词首（`-` `_` `.` `/` `:` 空格之后，或字母与
///   数字交界）的加分，跳过的字符扣分；
/// - 同分时文本短的在前（基础款先于各种后缀变体），这一步交给调用方。
class FuzzyMatch {
  const FuzzyMatch(this.score, this.indices);

  final double score;

  /// 文本里命中的字符下标（升序），给高亮用。
  final List<int> indices;
}

FuzzyMatch? fuzzyMatch(String query, String text) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return null;
  final t = text.toLowerCase();

  final at = t.indexOf(q);
  if (at >= 0) {
    // 连续包含：词首包含比词中包含好（`flash` 命中 `…-flash` 优于 `…splash`）。
    final boundary = at == 0 || _isBoundary(t, at);
    return FuzzyMatch(
      (1000 + (at == 0 ? 500 : 0) + (boundary ? 100 : 0) - at).toDouble(),
      List.generate(q.length, (i) => at + i),
    );
  }

  // 跳字匹配。贪心但优先词首：对每个查询字符，先看后面最近的词首位置有没有
  // 它，没有再取最近的普通位置——这样 `dv` 会落在 `-v4` 的 v 上而不是中间
  // 某个碰巧的 v，高亮读起来才像「首字母缩写」。
  final indices = <int>[];
  var from = 0;
  double score = 0;
  for (var qi = 0; qi < q.length; qi++) {
    final c = q[qi];
    final next = t.indexOf(c, from);
    if (next < 0) return null;
    var pick = next;
    // 连着上一个命中时就别跳去找词首了：连续命中本身更值钱。
    final continuing = indices.isNotEmpty && next == indices.last + 1;
    if (!continuing && !_isBoundary(t, next)) {
      for (var i = next + 1; i < t.length; i++) {
        if (t[i] == c && _isBoundary(t, i)) {
          // 只有剩下的查询字符在它后面仍然排得下才换过去。
          if (_fitsAfter(q, qi + 1, t, i + 1)) pick = i;
          break;
        }
      }
    }
    if (indices.isNotEmpty) {
      final gap = pick - indices.last - 1;
      score += gap == 0 ? 8 : -gap.clamp(0, 10).toDouble();
    } else {
      score -= pick.clamp(0, 10).toDouble();
    }
    if (pick == 0) score += 10;
    if (_isBoundary(t, pick)) score += 6;
    score += 1;
    indices.add(pick);
    from = pick + 1;
  }
  return FuzzyMatch(score, indices);
}

bool _fitsAfter(String q, int qi, String t, int from) {
  var p = from;
  for (var i = qi; i < q.length; i++) {
    final n = t.indexOf(q[i], p);
    if (n < 0) return false;
    p = n + 1;
  }
  return true;
}

bool _isBoundary(String t, int i) {
  if (i == 0) return true;
  final prev = t.codeUnitAt(i - 1);
  const seps = ' -_./:';
  if (seps.codeUnits.contains(prev)) return true;
  final cur = t.codeUnitAt(i);
  return _isDigit(prev) != _isDigit(cur);
}

bool _isDigit(int c) => c >= 0x30 && c <= 0x39;
