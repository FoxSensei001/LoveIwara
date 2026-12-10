// 0.9.0 的「前后对比」故事：大数字、七个可以亲手拨的新旧对比演示、性能专区。
// 由 releases.mjs 的 releasesMain 调用（story = fn({ L, tr, spans, esc, ico, REPO_URL, version })），
// 返回 { html, css, js, groups }：html 接在版本标题之后，完整清单由 releases.mjs 按 groups 自动接上。
// 示意内容（设备名、例句）都标了「示意」；数字全部来自 docs/release-notes-0.9.0-draft.md。

export default function story({ L, tr, spans, ico }) {
  const sub = (o, n) => Object.fromEntries(Object.entries(o).map(([k, v]) => [k, String(v).replace('{n}', n)]));
  const svg = (d, w = 16, sw = 1.8) => `<svg class="i" width="${w}" height="${w}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="${sw}" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${d}</svg>`;
  const SEARCH = svg('<circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/>');
  const ARR = svg('<path d="m9 7-5 5 5 5M15 7l5 5-5 5"/>', 16, 2);

  // 属性里用的文字（aria-label）：初始写中文，脚本按当前语言改
  const AL = {
    seg: tr('旧版与新版', 'Old and new version', '旧版と新版'),
    knob: tr('旧版与新版分割线', 'Divider between old and new', '旧版と新版の分割線'),
    srcs: tr('搜索范围', 'Search scope', '検索範囲'),
    vscr: tr('空间视频幕布：在这里拖动', 'Spatial video screen: drag here', '空間ビデオのスクリーン：ここでドラッグ'),
    perf: tr('性能对比', 'Performance comparison', 'パフォーマンスの比較'),
  };
  const al = (k) => `aria-label="${AL[k].zh}" data-al="${k}"`;

  // 脚本里要显示的文字
  const D = {
    al: AL,
    skipTo: tr('跳到', 'Jump to', '移動先'),
    fwd: tr('快进 {n} 秒', 'Forward {n} s', '{n} 秒進む'),
    back: tr('快退 {n} 秒', 'Back {n} s', '{n} 秒戻る'),
    ph: tr('搜索…', 'Search…', '検索…'),
    nlText: tr('近一个月最热门、带某标签的', 'most popular this month, with a certain tag', '今月いちばん人気で、あるタグが付いたもの'),
    keyMonth: tr('近一个月', 'this month', '今月'),
    keyHot: tr('最热门', 'most popular', 'いちばん人気'),
    keyTag: tr('某标签', 'a certain tag', 'あるタグ'),
    cntNew: tr('AI 已填好 <b>{n}</b> 项', 'AI filled in <b>{n}</b> filters', 'AI が <b>{n}</b> 項目を入力しました'),
    cntOld: tr('已手动选好 <b>{n}</b> 项（每一项都要自己点）', 'Picked <b>{n}</b> by hand (every one needs a tap)', '手動で <b>{n}</b> 項目を選択（一つずつタップが必要）'),
    open: tr('全部展开', 'Expand all', 'すべて開く'),
    close: tr('全部收起', 'Collapse all', 'すべて閉じる'),
  };

  const ill = `<span class="c-ill">${L('示意', 'Illustration', 'イメージ')}</span>`;

  // ───────── 大数字 ─────────
  const num = ({ pre = '', from, to, unit = '', was, lab, real = false }) => `
    <div class="c-num"><div class="c-big">${pre ? `<em>${pre}</em>` : ''}<span class="c-od" data-from="${from}" data-to="${to}">${to.trim()}</span><em>${unit}</em></div><div class="c-was">${spans(was)}</div><div class="c-lab">${spans(lab)}${real ? `<span class="c-real">${L('实测', 'Measured', '実測')}</span>` : ''}</div></div>`;
  const nums = `<div class="c-nums rv" id="c-nums">
    ${num({ from: '30', to: '60', unit: L('帧/秒', 'fps', 'fps'), was: tr('旧 <s>30</s> → 新 60', 'was <s>30</s> → now 60', '旧 <s>30</s> → 新 60'), lab: tr('补帧：下载好的视频补成两倍帧率', 'Frame interpolation for downloaded videos', 'フレーム補間：ダウンロード済み動画を2倍に') })}
    ${num({ from: '17', to: '97', unit: '%', was: tr('旧 <s>17%</s> → 新 97%', 'was <s>17%</s> → now 97%', '旧 <s>17%</s> → 新 97%'), lab: tr('搜角色名的召回', 'Recall when searching a character name', 'キャラ名検索の網羅率'), real: true })}
    ${num({ pre: L('约', '~', '約'), from: '21', to: ' 2', unit: L('秒', 's', '秒'), was: tr('旧 <s>约 21 秒</s> → 新 约 2 秒', 'was <s>~21 s</s> → now ~2 s', '旧 <s>約21秒</s> → 新 約2秒'), lab: tr('Windows 开着液态玻璃时的第一帧', 'First frame on Windows with Liquid Glass on', 'Windows でリキッドガラスをオンにした時の最初のフレーム'), real: true })}
    ${num({ from: '00', to: '50', unit: '+', was: tr('贴上密钥就能用', 'Just paste a key', 'キーを貼るだけ'), lab: tr('内置 AI 供应商', 'Built-in AI providers', '内蔵 AI プロバイダー') })}
  </div>`;

  // ───────── 七个亮点 ─────────
  const seg = `<div class="c-seg" role="group" ${al('seg')}><button type="button" data-set="old" aria-pressed="false">${L('旧版', 'Old', '旧版')}</button><button type="button" data-set="new" aria-pressed="true">${L('新版', 'New', '新版')}</button></div>`;
  const splitBar = (hint) => `<div class="c-bar"><span class="c-hint">${spans(hint)}</span></div>`;
  const toggleBar = (ho, hn, withIll = false) => `<div class="c-bar">${seg}<span class="c-hint"><span class="h-old">${spans(ho)}</span><span class="h-new">${spans(hn)}</span></span>${withIll ? ill : ''}</div>`;
  const card = ({ n, title, desc, cls = '', demo = '', stage, bar }) => `
    <div class="feat c-card ${cls}${demo ? ' c-demo' : ''} rv" data-card="${n}"${demo ? ` data-demo="${demo}" data-mode="new"` : ''}>
      <div class="ft-txt"><div class="c-k">${String(n).padStart(2, '0')}</div><h3>${spans(title)}</h3><p>${spans(desc)}</p></div>
      ${stage}
      ${bar}
    </div>`;
  const HANDLE = `<div class="c-hd"><div class="knob" role="slider" tabindex="0" ${al('knob')} aria-valuemin="0" aria-valuemax="100" aria-valuenow="50">${ARR}</div></div>`;
  const tag = (cls, o) => `<span class="c-tg ${cls}">${spans(o)}</span>`;

  // 1 补帧
  const fpsLayer = (o, cls) => `<div class="c-layer"><div class="c-bars"></div><div class="c-base"></div><div class="c-ball" style="transform:translate(${cls === 'o' ? '60px' : '170px'},-34px)"></div>${tag(cls, o)}</div>`;
  const fps = `<div class="c-stage"><div class="c-split c-fps" data-split="fps" style="--p:50">
      ${fpsLayer(tr('旧版 · 30 帧/秒', 'Old · 30 fps', '旧版 · 30 fps'), 'o')}
      <div class="c-clip">${fpsLayer(tr('新版 · 60 帧/秒', 'New · 60 fps', '新版 · 60 fps'), 'n')}</div>
      ${HANDLE}
    </div></div>`;

  // 2 环境光
  const XS = ['11.43%', '32.86%', '54.29%', '75.71%', '97.14%'];
  const scenes = XS.map((x, i) => `<div class="c-sc" style="--i:${i};--x:${x}"></div>`).join('');
  const amb = `<div class="c-stage"><div class="c-split c-amb" data-split="amb" style="--p:50">
      <div class="c-layer"><div class="c-pl"><div class="c-fr">${scenes}</div></div>${tag('o', tr('旧版 · 黑边', 'Old · black bars', '旧版 · 黒帯'))}</div>
      <div class="c-clip"><div class="c-layer"><div class="c-pl"><div class="c-gl">${scenes}</div><div class="c-fr">${scenes}</div></div>${tag('n', tr('新版 · 环境光', 'New · ambient', '新版 · 環境光'))}</div></div>
      ${HANDLE}
    </div></div>`;

  // 3 搜索
  const res = Array.from({ length: 12 }, (_, i) => `<div class="c-rc ${i < 2 ? 'o' : 'n'}" style="--i:${Math.max(0, i - 2)}"><div class="gh"></div><div class="so"><i></i><b></b><s></s></div></div>`).join('');
  const srch = `<div class="c-stage">
      <div class="c-sbox">${SEARCH}<span class="q">${L('某角色名', 'A character name', 'キャラ名')}</span></div>
      <div class="c-srcs" role="group" ${al('srcs')}><span class="c-chip">${L('标题文字', 'Title text', 'タイトル')}</span><span class="c-chip x" style="--i:0">${L('标签', 'Tags', 'タグ')}</span><span class="c-chip x" style="--i:1">${L('日文名', 'Japanese name', '日本語名')}</span><span class="c-chip x" style="--i:2">${L('英文名', 'English name', '英語名')}</span><span class="c-chip x" style="--i:3">${L('中文名', 'Chinese name', '中国語名')}</span></div>
      <div class="c-res">${res}</div>
      <div class="c-mt"><span>${L('召回（实测）', 'Recall (measured)', '網羅率（実測）')}</span><span class="trk"><span class="fill" style="display:block"></span></span><span class="v"><span class="vo">17%</span><span class="vn">97%</span></span></div>
    </div>`;

  // 4 投屏
  const dev = (name, t, i) => `<button type="button" class="c-dev" style="--i:${i}"><span class="tv"></span>${spans(name)}<small>${t}</small><span class="ok">${L('投屏中', 'Casting', 'キャスト中')}</span></button>`;
  const tvLiving = tr('客厅电视', 'Living room TV', 'リビングのテレビ');
  const cast = `<div class="c-stage">
      <div class="c-sheet">
        <div class="c-sh-hd"><span>${L('投屏到', 'Cast to', 'キャスト先')}</span><span class="c-vpn">${L('VPN 已开', 'VPN on', 'VPN オン')}</span></div>
        <div class="c-scan"></div>
        <div class="c-gh">DLNA<i></i></div>
        <div class="c-gbody">${dev(tvLiving, 'DLNA', 0)}${dev(tr('书房投影', 'Study projector', '書斎のプロジェクター'), 'DLNA', 2)}<div class="c-note">${L('开着 VPN，一台设备都没搜到', 'VPN is on and not a single device was found', 'VPN をオンにすると、デバイスが 1 台も見つかりません')}</div></div>
        <div class="c-gh">GOOGLE CAST<i></i></div>
        <div class="c-gbody">${dev(tvLiving, 'Cast', 1)}${dev(tr('卧室盒子', 'Bedroom box', '寝室のボックス'), 'Cast', 3)}<div class="c-note">${L('旧版不支持 Google Cast', 'The old version has no Google Cast', '旧版は Google Cast 非対応')}</div></div>
        <div class="c-ip">${L('手动输入设备 IP', 'Enter a device IP manually', 'デバイスの IP を手動入力')}</div>
      </div>
    </div>`;

  // 5 一句话搜
  const fc = (id, o, on = false) => `<button type="button" class="c-fc" data-id="${id}" aria-pressed="${on}">${spans(o)}</button>`;
  const row = (name, inner) => `<div class="c-fr2"><span>${spans(name)}</span>${inner}</div>`;
  const nl = `<div class="c-stage">
      <div class="c-nlbox">${SEARCH}<span class="c-typed">${spans(D.nlText)}</span><span class="c-caret"></span><span class="c-ai">AI</span></div>
      <div class="c-flt">
        ${row(tr('排序', 'Sort', '並び替え'), fc('new', tr('最新', 'Newest', '新着')) + fc('hot', tr('热门', 'Popular', '人気'), true) + fc('like', tr('点赞', 'Likes', 'いいね')))}
        ${row(tr('时间', 'Time', '期間'), fc('any', tr('不限', 'Any time', '指定なし')) + fc('wk', tr('近一周', 'Past week', '過去1週間')) + fc('mo', tr('近一个月', 'Past month', '過去1か月'), true))}
        ${row(tr('标签', 'Tags', 'タグ'), fc('tg', tr('＋ 某标签', '＋ A tag', '＋ あるタグ'), true) + fc('add', tr('＋ 添加', '＋ Add', '＋ 追加')))}
      </div>
      <div class="c-cnt" aria-live="polite">${spans(sub(D.cntNew, 3))}</div>
    </div>`;

  // 6 Quest
  const vr = `<div class="c-stage">
      <div class="c-vscr" tabindex="0" ${al('vscr')}>
        <div class="c-hud"><small>${spans(D.skipTo)}</small><span class="t">01:24</span></div>
        <div class="c-vol"><div class="f"></div><div class="n">60</div></div>
        <div class="c-miss">${L('没点中，要瞄准这条细细的控制条', 'Missed — you have to aim at this thin control bar', '外れました。この細いバーに狙いを定める必要があります')}</div>
        <div class="c-ray"></div>
        <div class="c-vb"><div class="c-trk"><div class="c-fill"></div><div class="c-kn"></div></div></div>
      </div>
    </div>`;

  // 1b 补帧交给电脑（局域网补帧）：服务默认关闭，必须先在电脑上手动打开
  const lanDev = (icon, label, cls = '') => `<span class="c-lan-dev${cls}">${ico(icon, 18)}<i>${label}</i></span>`;
  const lan = `<div class="c-lan">
      <div class="c-lan-hd"><span class="c-lan-new">${L('推荐', 'Recommended', 'おすすめ')}</span><b>${L('手机上补帧很慢，交给电脑来算', 'Slow on a phone? Let a computer do it', 'スマホでは時間がかかるので PC に任せる')}</b></div>
      <div class="c-lan-flow" aria-hidden="true">
        ${lanDev('phone', L('手机', 'Phone', 'スマホ'))}
        <span class="c-lan-pipe"><em>${L('传过去', 'Send', '送信')}</em></span>
        ${lanDev('monitor', L('电脑 · 补帧', 'Computer · interpolates', 'PC · 補間'), ' pc')}
        <span class="c-lan-pipe back"><em>${L('取回成品', 'Fetch result', '受け取り')}</em></span>
        ${lanDev('phone', L('60 帧/秒', '60 fps', '60 fps'))}
      </div>
      <ol class="c-lan-steps">
        <li><span>${L('在<b>电脑上手动打开</b>「设置 › 局域网补帧」里的「局域网补帧服务」', '<b>Turn it on manually on the computer</b>: Settings › LAN frame interpolation › "LAN frame interpolation service"', '<b>PC 側で手動でオン</b>：「設定 › LAN フレーム補間」の「LAN フレーム補間サービス」')}</span><span class="c-lan-off">${L('默认关闭', 'Off by default', '既定はオフ')}</span></li>
        <li><span>${L('手机和电脑连同一个 Wi-Fi，在手机上输入电脑显示的配对码', 'Put both on the same Wi-Fi and enter the pairing code shown on the computer into the phone', '同じ Wi-Fi につなぎ、PC に表示されたペアリングコードをスマホに入力')}</span></li>
        <li><span>${L('之后手机发起的补帧都在电脑上算，算完自动传回，手机不发烫也不耗电', 'From then on the computer does the work and sends the file back, so the phone stays cool and keeps its battery', '以後の補間は PC が処理して自動で戻すので、スマホは熱くならず電池も減りません')}</span></li>
      </ol>
    </div>`;

  // 7 标签分组
  const tchip = (o) => `<span class="c-chip">${typeof o === 'string' ? o : spans(o)}</span>`;
  const tsec = (name, list) => `<div class="c-tsec"><h5>${spans(name)}</h5><div class="c-tw">${list.map(tchip).join('')}</div></div>`;
  const tgSeries = tr('作品', 'Series', '作品'), tgChars = tr('角色', 'Characters', 'キャラクター'), tgMusic = tr('音乐', 'Music', '音楽');
  const tags = `<div class="c-stage c-tags">
      <div class="c-told">${['2b', 'azur_lane', 'blue_archive', 'dance', 'genshin_impact', 'hatsune_miku', 'honkai_star_rail', 'kpop', 'mmd', 'nier_automata', 'pony_tail', 'school_uniform', 'vocaloid', 'zenless_zone_zero'].map(tchip).join('')}</div>
      <div class="c-tnew">
        <div class="c-sbox">${SEARCH}<span class="q c-tph">${L('搜索标签', 'Search tags', 'タグを検索')}</span></div>
        <div class="c-tk">
          <div class="c-rail"><span class="on">${L('推荐', 'Featured', 'おすすめ')}</span><span>${spans(tgSeries)}</span><span>${spans(tgChars)}</span><span>${spans(tgMusic)}</span><span>${L('外观', 'Appearance', '外見')}</span></div>
          <div class="c-tsecs">
            ${tsec(tgSeries, [tr('原神', 'Genshin Impact', '原神'), tr('碧蓝档案', 'Blue Archive', 'ブルーアーカイブ')])}
            ${tsec(tgChars, [tr('初音未来', 'Hatsune Miku', '初音ミク'), '2B'])}
            ${tsec(tgMusic, ['K-pop', 'VOCALOID'])}
          </div>
        </div>
      </div>
    </div>`;

  const cards = [
    card({ n: 1, stage: fps, title: tr('补帧，30 帧变 60 帧', 'Frame interpolation: 30 fps becomes 60', 'フレーム補間：30fps が 60fps に'),
      desc: tr('只对<b>已下载到本机</b>的视频生效：补成两倍帧率另存一份，原片保留。拖动分割线，左边是 30 帧，右边是 60 帧。', 'Works on videos <b>already downloaded to your device</b>: it saves a copy at twice the frame rate and keeps the original. Drag the divider: 30 fps on the left, 60 on the right.', '<b>端末にダウンロード済み</b>の動画が対象：2 倍のフレームレートで別に保存し、元の動画も残ります。分割線をドラッグすると、左が 30fps、右が 60fps です。'),
      bar: splitBar(tr('拖动中间的圆钮，比较同一段动画', 'Drag the knob to compare the same animation', '丸いつまみをドラッグして、同じアニメーションを比較')) + lan}),
    card({ n: 2, cls: 's2', stage: amb, title: tr('剧院模式有了环境光', 'Theater mode gets ambient light', 'シアターモードに環境光'),
      desc: tr('黑边里透出跟着画面变的柔光。分割线左边是旧版纯黑边，右边是新版。', 'A soft glow that follows the picture shows through the black bars. Left of the divider is the old plain black, right is the new look.', '黒帯に、映像に合わせて変わるやわらかな光がにじみます。分割線の左が従来の真っ黒な帯、右が新しい表示です。'),
      bar: splitBar(tr('拖动圆钮，比较黑边', 'Drag the knob to compare the bars', 'つまみをドラッグして黒帯を比較'))}),
    card({ n: 3, cls: 's2', demo: 'srch', stage: srch, title: tr('搜什么出什么', 'Search finds what you mean', '探したものが見つかる'),
      desc: tr('搜角色名、作品名时，一并搜对应的标签和它的日 / 英 / 中名字，相关的结果多得多。', 'Search for a character or a series and the app also searches the matching tags and their Japanese / English / Chinese names, so far more relevant results come back.', 'キャラ名や作品名で検索すると、対応するタグや日本語・英語・中国語の名前も一緒に検索し、関連する結果がずっと増えます。'),
      bar: toggleBar(tr('旧版只按文字匹配，结果稀少', 'Old: matches text only, so results are sparse', '旧版：文字の一致だけなので結果が少ない'), tr('新版连标签和各语言名字一起搜', 'New: also searches tags and names in every language', '新版：タグや各言語の名前も一緒に検索'), true)}),
    card({ n: 4, demo: 'cast', stage: cast, title: tr('投屏重写，支持 Chromecast', 'Casting rewritten, with Chromecast', 'キャストを作り直し、Chromecast に対応'),
      desc: tr('电视、盒子搜得更全，开着 VPN、在 iOS 上也能搜到。', 'Finds more TVs and boxes, even with a VPN on and on iOS.', 'テレビやボックスをより多く検出。VPN をオンにしていても、iOS でも見つかります。'),
      bar: toggleBar(tr('旧版只有 DLNA，开着 VPN 时列表是空的', 'Old: DLNA only, and the list is empty with a VPN on', '旧版：DLNA のみで、VPN オンだと一覧が空'), tr('新版 DLNA + Google Cast，点设备试试', 'New: DLNA + Google Cast. Tap a device', '新版：DLNA + Google Cast。デバイスをタップしてみてください'), true)}),
    card({ n: 5, demo: 'nl', stage: nl, title: tr('用一句话搜 + AI 设置集中', 'Search in one sentence, AI settings in one place', '一言で検索、AI 設定は一か所に'),
      desc: tr('用大白话说想看什么，AI 帮你填好搜索条件；内置 50 多家供应商，贴上密钥就能用。', 'Say what you want to watch in plain words and AI fills in the search filters. 50-plus providers are built in; just paste a key.', '見たいものを普通の言葉で伝えると、AI が検索条件を入力します。50 社以上のプロバイダーを内蔵、キーを貼るだけで使えます。'),
      bar: toggleBar(tr('旧版：条件要一项项点选，点点看', 'Old: pick every filter by hand. Try it', '旧版：条件を一つずつ選びます。試してみてください'), tr('新版：说一句话，条件自动填好', 'New: say one sentence and the filters fill themselves', '新版：一言伝えるだけで条件が自動入力'), true)}),
    card({ n: 6, cls: 's2', demo: 'vr', stage: vr, title: tr('在 Quest 里拖幕布', 'Drag the screen in Quest', 'Quest でスクリーンをドラッグ'),
      desc: tr('横拖调进度、竖拖调音量，空间里不用找按钮。', 'Drag sideways to seek, up and down for volume. No hunting for buttons in space.', '横にドラッグでシーク、縦にドラッグで音量。空間の中でボタンを探す必要はありません。'),
      bar: toggleBar(tr('旧版：只能瞄准底部那条细细的控制条，试着拖拖看', 'Old: you can only aim at the thin bar at the bottom. Try dragging', '旧版：下の細いバーに狙いを定めるしかありません。ドラッグしてみてください'), tr('新版：直接在幕布上拖，横拖进度、竖拖音量', 'New: drag right on the screen. Sideways to seek, vertically for volume', '新版：スクリーン上で直接ドラッグ。横でシーク、縦で音量'), true)}),
    card({ n: 7, cls: 's5', demo: 'tags', stage: tags, title: tr('标签按分组摆出来', 'Every tag, laid out by group', 'タグをグループごとに並べて表示'),
      desc: tr('以前选标签得先知道它的英文 id。现在全部标签按作品、角色、音乐、外观等分组摆出来，角色排在所属作品下面；中文、日文、英文名都能搜。', 'Picking a tag used to mean knowing its English ID. Now every tag sits in a group (series, characters, music, appearance and more), with characters under their series, and you can search by Chinese, Japanese or English name.', '以前はタグの英語 ID を知らないと選べませんでした。今はすべてのタグを作品・キャラクター・音楽・外見などのグループに分けて並べ、キャラクターは作品の下に。中国語・日本語・英語の名前で検索できます。'),
      bar: toggleBar(tr('旧版：一长串英文 id，得自己认', 'Old: one long list of English IDs', '旧版：英語 ID がずらりと並ぶだけ'), tr('新版：分好组，显示你的语言的名字', 'New: grouped, with names in your language', '新版：グループ分けされ、あなたの言語の名前で表示'), true)}),
  ];

  // ───────── 性能专区 ─────────
  // to：新值占旧值的比例（0 表示归零，条画成一小截）
  const pr = ({ i, to, title, old, now, extra }) => `
      <div class="c-pr${to === 0 ? ' z' : ''}" style="--to:${to};--i:${i}">
        <div class="c-pt">${spans(title)}</div>
        <div class="c-ptrk" aria-hidden="true"><i class="c-pb"></i></div>
        <div class="c-pv"><s>${spans(old)}</s><span class="ar" aria-hidden="true">→</span><b>${spans(now)}</b>${extra ? `<small>${spans(extra)}</small>` : ''}</div>
      </div>`;
  const perf = `<div class="c-h"><span class="eyebrow">${L('性能', 'Performance', 'パフォーマンス')}</span></div>
    <h3 class="c-ph">${L('更快、更省电', 'Faster, and easier on the battery', '速く、電池にもやさしく')}</h3>
    <p class="c-psub">${L('下面每个数字都来自实际测量，不是估算。', 'Every number below comes from an actual measurement, not an estimate.', '以下の数字はすべて実測値で、推定ではありません。')}</p>
    <div class="c-perf rv" id="c-perf" role="group" ${al('perf')}>
      ${pr({ i: 0, to: 0.093, title: tr('Windows 开着液态玻璃，第一帧出来', 'First frame on Windows with Liquid Glass on', 'Windows でリキッドガラスをオンにした時の最初のフレーム'), old: tr('约 21 秒', '~21 s', '約21秒'), now: tr('约 2 秒', '~2 s', '約2秒') })}
      ${pr({ i: 1, to: 0, title: tr('空闲时的整屏重绘', 'Full-screen redraws while idle', 'アイドル中の全画面再描画'), old: tr('每 4 秒约 480 帧', '~480 frames every 4 s', '4 秒ごとに約 480 フレーム'), now: tr('0', '0', '0') })}
      ${pr({ i: 2, to: 0, title: tr('网速中途掉到 4 Mbit/s，持续 50 秒', 'Network drops to 4 Mbit/s for 50 s mid-playback', '再生中に回線が 4 Mbit/s まで落ちて 50 秒続く'), old: tr('卡 2 次，共 10.1 秒', 'Stalls twice, 10.1 s in total', '2 回停止、合計 10.1 秒'), now: tr('不卡', 'No stalls', '止まらない') })}
      ${pr({ i: 3, to: 0, title: tr('看过一次视频后的后台平台调用', 'Background platform calls after you have watched a video', '動画を一度見たあとのバックグラウンドのプラットフォーム呼び出し'), old: tr('每秒约 100 次', '~100 per second', '毎秒約 100 回'), now: tr('0', '0', '0'), extra: tr('CPU 占用 7.0% → 0%', 'CPU usage 7.0% → 0%', 'CPU 使用率 7.0% → 0%') })}
      ${pr({ i: 4, to: 0.25, title: tr('每张列表卡片的合成层', 'Compositing layers per list card', 'リストカード 1 枚あたりの合成レイヤー'), old: tr('4 层', '4 layers', '4 レイヤー'), now: tr('1 层', '1 layer', '1 レイヤー') })}
    </div>
    <p class="c-pnote">${L('另外：起播更快（视频源最先请求，悬停卡片就预加载），iOS 26 上滑动列表不再掉帧。', 'Also: playback starts sooner (the video source is requested first and preloaded when you hover a card), and scrolling lists on iOS 26 no longer drops frames.', 'そのほか、再生の開始が速くなりました（動画ソースを最初に要求し、カードにホバーすると先読みします）。iOS 26 ではリストのスクロールでフレーム落ちしなくなりました。')}</p>`;

  const html = `
        <p class="c-lead">${L('0.6.1 以来 182 个提交、42 项改动。七个亮点都能亲手拨一下，看旧版和新版差在哪；性能的变化也一并量过了。', '182 commits and 42 changes since 0.6.1. You can try all seven highlights below to see how the old and new versions differ, and the performance changes were measured too.', '0.6.1 から 182 件のコミット、42 件の変更。7 つのハイライトはどれも実際に触って旧版との違いを確かめられます。パフォーマンスの変化も計測しました。')}</p>
        ${nums}
        <div class="c-h"><span class="eyebrow">${L('七个亮点', 'Seven highlights', '7 つのハイライト')}</span></div>
        <div class="c-bento">${cards.join('')}
        </div>
        ${perf}
        <div class="c-h c-listhd"><span class="eyebrow">${L('完整清单 · 42 项', 'Full list · 42 changes', '全リスト · 42 件')}</span><button type="button" class="c-all" id="c-all">${spans(D.open)}</button></div>`;

  const groups = [
    [tr('新功能', 'New features', '新機能'), 8],
    [tr('搜索与浏览', 'Search & browsing', '検索と閲覧'), 8],
    [tr('播放', 'Playback', '再生'), 5],
    [tr('下载与本机文件', 'Downloads & local files', 'ダウンロードとローカルファイル'), 6],
    [tr('评论与社区', 'Comments & community', 'コメントとコミュニティ'), 4],
    [tr('Meta Quest', 'Meta Quest', 'Meta Quest'), 3],
    [tr('性能', 'Performance', 'パフォーマンス'), 2],
    [tr('体验细节', 'Polish', '細かな改善'), 1],
    [tr('修复', 'Fixes', '修正'), 5],
  ];

  const css = String.raw`
  /* ═══ 0.9.0 · 前后对比 ═══ */
  /* 1b 补帧交给电脑 */
  .c-lan { margin: 2px 14px 14px; padding: 14px 16px 16px; border-radius: 12px; border: 1px solid color-mix(in srgb, var(--ac) 35%, var(--line-2)); background: linear-gradient(180deg, var(--ac-soft), transparent 70%); }
  .c-lan-hd { display: flex; align-items: center; gap: 8px; font-size: 14px; }
  .c-lan-new { font: 600 11px/1 var(--mono); letter-spacing: .04em; text-transform: uppercase; color: #fff; background: var(--ac); padding: 4px 7px; border-radius: 999px; }
  .c-lan-flow { margin: 14px 0 4px; display: flex; align-items: center; gap: 6px; }
  .c-lan-dev { flex: none; display: flex; flex-direction: column; align-items: center; gap: 6px; color: var(--fg-2); }
  .c-lan-dev svg { width: 40px; height: 40px; padding: 10px; border-radius: 10px; border: 1px solid var(--line-2); background: var(--bg); box-sizing: border-box; }
  .c-lan-dev i { font: 11.5px/1.2 var(--mono); font-style: normal; white-space: nowrap; }
  .c-lan-dev.pc { color: var(--ac); }
  .c-lan-dev.pc svg { border-color: color-mix(in srgb, var(--ac) 55%, var(--line-2)); }
  .c-lan-pipe { position: relative; flex: 1 1 0; min-width: 24px; height: 2px; margin-bottom: 18px; background: repeating-linear-gradient(90deg, var(--line-3) 0 4px, transparent 4px 8px); }
  .c-lan-pipe em { position: absolute; left: 50%; top: -18px; transform: translateX(-50%); font: 11px/1 var(--sans); font-style: normal; color: var(--fg-3); white-space: nowrap; }
  .c-lan-pipe::after { content: ""; position: absolute; top: -3px; left: 0; width: 8px; height: 8px; border-radius: 50%; background: var(--ac); animation: lan-go 2.4s var(--ease) infinite; }
  .c-lan-pipe.back::after { animation-delay: 1.2s; }
  @keyframes lan-go { 0% { left: 0; opacity: 0; } 15% { opacity: 1; } 85% { opacity: 1; } 100% { left: calc(100% - 8px); opacity: 0; } }
  .c-lan-steps { margin: 10px 0 0; padding: 0; list-style: none; counter-reset: lan; display: grid; gap: 8px; font-size: 13px; line-height: 1.55; color: var(--fg-2); }
  .c-lan-steps li { counter-increment: lan; display: flex; gap: 10px; align-items: baseline; flex-wrap: wrap; }
  .c-lan-steps li::before { content: counter(lan); flex: none; width: 18px; height: 18px; display: inline-grid; place-items: center; border-radius: 50%; font: 600 11px/1 var(--mono); color: var(--fg); border: 1px solid var(--line-3); }
  .c-lan-steps li > span:first-of-type { flex: 1 1 14em; }
  .c-lan-steps li:first-child { color: var(--fg); }
  .c-lan-steps b { color: var(--ac); font-weight: 600; }
  .c-lan-off { flex: none; font: 600 11px/1 var(--mono); padding: 4px 7px; border-radius: 999px; color: #b45309; background: color-mix(in srgb, #f59e0b 18%, transparent); }
  @media (prefers-reduced-motion: reduce) { .c-lan-pipe::after { animation: none; left: calc(50% - 4px); } }
  .c-lead { margin: 14px 0 0; color: var(--fg-2); font-size: 16px; max-width: 38em; text-wrap: pretty; }
  .c-h { margin: 44px 0 0; display: flex; align-items: center; gap: 12px; flex-wrap: wrap; }
  .c-h .eyebrow { color: var(--fg-3); }
  .c-h .c-all { margin-left: auto; height: 30px; padding: 0 12px; border-radius: 8px; border: 1px solid var(--line-2); background: none; color: var(--fg-2); font-size: 13px; cursor: pointer; display: none; }
  .js .c-h .c-all { display: inline-flex; align-items: center; }
  .c-h .c-all:hover { color: var(--fg); background: var(--bg-2); }
  .c-listhd { margin-top: 56px; }
  .c-listhd + .rn-all { margin-top: 14px; }

  /* 大数字 */
  .c-nums { margin: 26px 0 0; display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 1px; border: 1px solid var(--line); border-radius: var(--r); overflow: hidden; background: var(--line); }
  .c-num { background: var(--bg-1); padding: 20px 20px 18px; display: flex; flex-direction: column; gap: 8px; min-width: 0; }
  .c-big { display: flex; align-items: baseline; gap: 6px; font: 600 clamp(40px, 5.2vw, 56px)/1 var(--sans); letter-spacing: -.045em; color: var(--fg); font-variant-numeric: tabular-nums; white-space: nowrap; }
  .c-big em { font: 500 14px/1 var(--sans); letter-spacing: 0; color: var(--fg-2); font-style: normal; }
  .c-od { display: inline-flex; line-height: 1; }
  .c-dg { display: block; height: 1em; overflow: hidden; }
  .c-dg.c-gone { transition: width .55s var(--ease); }
  .c-dgi { display: flex; flex-direction: column; transform: translateY(calc(var(--d, 0) * -1em)); }
  .c-dgi.go { transition: transform 1.15s var(--ease); transition-delay: calc(var(--k, 0) * 110ms); }
  .c-dgi i { display: block; height: 1em; font-style: normal; text-align: center; }
  .c-was { font: 12.5px/1.4 var(--mono); color: var(--fg-3); }
  .c-was s { text-decoration-color: var(--line-3); }
  .c-lab { font-size: 13.5px; line-height: 1.5; color: var(--fg-2); display: flex; gap: 6px; align-items: baseline; flex-wrap: wrap; }
  .c-real { font: 500 11px/1 var(--mono); padding: 3px 6px; border-radius: 999px; color: var(--ok); background: color-mix(in srgb, var(--ok) 14%, transparent); }

  /* bento */
  .c-bento { margin-top: 22px; display: grid; grid-template-columns: repeat(5, minmax(0, 1fr)); gap: 12px; }
  .c-card { grid-column: span 3; min-width: 0; }
  .c-card.s2 { grid-column: span 2; }
  .c-card.s5 { grid-column: 1 / -1; }
  .c-card .ft-txt { padding: 22px 24px 16px; }
  .c-k { font: 12px/1 var(--mono); color: var(--fg-3); letter-spacing: .02em; }
  .c-card h3 { margin: 12px 0 0; }
  .c-stage { position: relative; margin-top: auto; border-top: 1px solid var(--line); background: var(--bg); padding: 14px; }
  .c-bar { display: flex; align-items: center; gap: 10px 14px; flex-wrap: wrap; padding: 12px 14px; border-top: 1px solid var(--line); background: var(--bg-1); }
  .c-hint { font-size: 12.5px; color: var(--fg-3); line-height: 1.4; flex: 1 1 12em; min-width: 0; }
  .c-ill { margin-left: auto; flex: none; font: 11px/1 var(--mono); color: var(--fg-3); padding: 4px 8px; border-radius: 999px; border: 1px dashed var(--line-3); }
  .c-seg { display: none; padding: 3px; border-radius: 999px; border: 1px solid var(--line-2); background: var(--bg); gap: 2px; flex: none; }
  .js .c-seg { display: inline-flex; }
  .c-seg button { height: 32px; min-width: 66px; padding: 0 14px; border: 0; border-radius: 999px; background: none; color: var(--fg-2); font-size: 13px; cursor: pointer; transition: background .2s, color .2s; }
  .c-seg button:hover { color: var(--fg); }
  .c-seg button[aria-pressed="true"] { background: var(--inv); color: var(--inv-fg); }
  .c-demo[data-mode="old"] .c-hint .h-new, .c-demo[data-mode="new"] .c-hint .h-old { display: none; }

  /* 分割线 */
  .c-split { --p: 50; position: relative; overflow: hidden; border-radius: 10px; user-select: none; -webkit-user-select: none; touch-action: pan-y; cursor: ew-resize; isolation: isolate; border: 1px solid var(--line-2); }
  .c-layer { position: absolute; inset: 0; overflow: hidden; }
  .c-clip { position: absolute; inset: 0; overflow: hidden; transform: translateX(calc(var(--p) * 1%)); will-change: transform; }
  .c-clip > .c-layer { transform: translateX(calc(var(--p) * -1%)); will-change: transform; }
  .c-hd { position: absolute; top: 0; bottom: 0; left: 0; width: 100%; transform: translateX(calc(var(--p) * 1%)); pointer-events: none; z-index: 3; }
  .c-hd::before { content: ""; position: absolute; top: 0; bottom: 0; left: -1px; width: 2px; background: #fff; box-shadow: 0 0 0 1px rgba(0,0,0,.25); }
  .c-hd .knob { position: absolute; top: 50%; left: -17px; width: 34px; height: 34px; margin-top: -17px; border-radius: 50%; background: #fff; color: #111; display: grid; place-items: center; box-shadow: 0 4px 14px rgba(0,0,0,.45); pointer-events: auto; cursor: ew-resize; touch-action: pan-y; }
  .c-hd .knob:focus-visible { outline: 2px solid var(--info); outline-offset: 3px; }
  .c-split.drag .knob { transform: scale(1.08); }
  .c-tg { position: absolute; top: 10px; z-index: 2; font: 500 11px/1 var(--mono); padding: 6px 9px; border-radius: 999px; background: rgba(0,0,0,.62); color: #fff; border: 1px solid rgba(255,255,255,.2); white-space: nowrap; }
  .c-tg.o { left: 10px; }
  .c-tg.n { right: 10px; background: var(--ac); border-color: transparent; }

  /* 1 补帧 */
  .c-fps { height: 190px; }
  .c-fps .c-layer { background: var(--bg-2); }
  .c-bars { position: absolute; left: 0; top: 0; bottom: 0; width: calc(100% + 48px); background: repeating-linear-gradient(90deg, var(--line-2) 0 6px, transparent 6px 48px); opacity: .85; }
  .c-base { position: absolute; left: 0; right: 0; bottom: 34px; height: 1px; background: var(--line-3); }
  .c-ball { position: absolute; left: 0; bottom: 36px; width: 30px; height: 30px; border-radius: 50%; background: var(--ac); box-shadow: 0 0 0 5px color-mix(in srgb, var(--ac) 25%, transparent); }

  /* 2 环境光 */
  .c-amb { height: 214px; background: #000; }
  .c-amb .c-layer { background: #000; }
  .c-pl { position: absolute; left: 50%; top: 50%; width: min(54%, 280px); aspect-ratio: 200 / 113; transform: translate(-50%, -50%); }
  .c-fr, .c-gl { position: absolute; inset: 0; }
  .c-fr { border-radius: 6px; overflow: hidden; box-shadow: 0 0 0 1px rgba(255,255,255,.06); }
  .c-gl { inset: -26% -22%; }
  .c-sc { position: absolute; inset: 0; background: url(video_preview.jpg) no-repeat; background-size: 800% auto; background-position: var(--x) 14%; opacity: 0; animation: c-sc 12.5s infinite; animation-delay: calc(var(--i) * 2.5s - 13.125s); will-change: opacity; }
  .c-gl .c-sc { filter: blur(24px) saturate(2.8) brightness(1.55); }
  .c-fr .c-sc { filter: saturate(2) brightness(1.2); }
  .c-sc:first-child { opacity: 1; }
  @keyframes c-sc { 0% { opacity: 0; } 5% { opacity: 1; } 20% { opacity: 1; } 25% { opacity: 0; } 100% { opacity: 0; } }
  .c-off .c-sc { animation-play-state: paused; }

  /* 7 标签分组 */
  .c-tags { min-height: 212px; }
  .c-told, .c-tnew { animation: c-tin .28s var(--ease); }
  @keyframes c-tin { from { opacity: 0; transform: translateY(4px); } }
  .c-demo[data-mode="old"] .c-tnew, .c-demo[data-mode="new"] .c-told { display: none; }
  .c-told { display: flex; flex-wrap: wrap; gap: 6px; align-content: flex-start; }
  .c-told .c-chip { font-family: var(--mono); color: var(--fg-3); }
  .c-tph { color: var(--fg-3); }
  .c-tk { margin-top: 10px; display: grid; grid-template-columns: 132px minmax(0, 1fr); gap: 14px; }
  .c-rail { display: flex; flex-direction: column; gap: 2px; }
  .c-rail span { padding: 8px 10px; border-radius: 8px; font-size: 13px; color: var(--fg-2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
  .c-rail .on { background: var(--bg-2); color: var(--fg); font-weight: 600; }
  .c-tsecs { display: grid; gap: 12px; align-content: start; min-width: 0; }
  .c-tsec h5 { margin: 0 0 7px; font: 500 12px/1 var(--sans); color: var(--fg-3); }
  .c-tw { display: flex; flex-wrap: wrap; gap: 6px; }
  .c-tw .c-chip { color: var(--fg); }
  @media (max-width: 640px) { .c-tk { grid-template-columns: minmax(0, 1fr); } .c-rail { flex-direction: row; overflow: hidden; } }
  @media (prefers-reduced-motion: reduce) { .c-told, .c-tnew { animation: none; } }

  /* 3 搜索 */
  .c-sbox { display: flex; align-items: center; gap: 8px; height: 38px; padding: 0 12px; border: 1px solid var(--line-2); border-radius: 10px; background: var(--bg-1); font-size: 14px; color: var(--fg); }
  .c-sbox svg { color: var(--fg-3); flex: none; }
  .c-sbox .q { flex: 1; min-width: 0; white-space: nowrap; overflow: hidden; }
  .c-srcs { display: flex; flex-wrap: wrap; gap: 6px; margin: 10px 0 12px; }
  .c-chip { position: relative; font: 12px/1 var(--sans); padding: 7px 10px; border-radius: 999px; border: 1px solid var(--line-2); color: var(--fg-2); background: var(--bg); }
  .c-chip.x { transition: color .3s, border-color .3s, background .3s; }
  .c-demo[data-mode="old"] .c-chip.x { color: var(--fg-3); border-style: dashed; background: none; text-decoration: line-through; text-decoration-color: var(--line-3); }
  .c-demo[data-mode="new"] .c-chip.x { color: var(--fg); border-color: color-mix(in srgb, var(--ac) 55%, var(--line-2)); background: var(--ac-soft); transition-delay: calc(var(--i) * 140ms); }
  .c-res { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 8px; }
  .c-rc { position: relative; }
  .c-rc .gh { aspect-ratio: 4 / 3.7; border-radius: 7px; border: 1px dashed var(--line-2); }
  .c-rc .so { position: absolute; inset: 0; transition: opacity .35s, transform .45s var(--ease); }
  .c-rc .so i { display: block; aspect-ratio: 4 / 2.1; border-radius: 7px 7px 0 0; background: var(--bg-3); }
  .c-rc .so b { display: block; height: 6px; margin: 7px 0 0; border-radius: 3px; background: var(--line-2); width: 86%; }
  .c-rc .so s { display: block; height: 6px; margin: 5px 0 0; border-radius: 3px; background: var(--line); width: 52%; }
  .c-demo[data-mode="old"] .c-rc.n .so { opacity: 0; transform: scale(.9); }
  .c-demo[data-mode="new"] .c-rc.n .so { transition-delay: calc(var(--i) * 70ms + 300ms); }
  .js .c-card:not(.c-on) .c-rc.n .so { opacity: 0; transform: scale(.9); }
  .c-mt { margin-top: 12px; display: grid; grid-template-columns: auto 1fr auto; gap: 10px; align-items: center; font-size: 12.5px; color: var(--fg-2); }
  .c-mt .trk { height: 6px; border-radius: 3px; background: var(--bg-3); overflow: hidden; }
  .c-mt .fill { height: 100%; width: 100%; background: var(--ac); transform-origin: left; transform: scaleX(.97); transition: transform .9s var(--ease); }
  .c-demo[data-mode="old"] .c-mt .fill { transform: scaleX(.17); }
  .c-mt .v { font: 600 13px/1 var(--mono); color: var(--fg); min-width: 3.4em; text-align: right; display: grid; }
  .c-mt .v span { grid-area: 1 / 1; transition: opacity .3s; }
  .c-demo[data-mode="old"] .c-mt .v .vn, .c-demo[data-mode="new"] .c-mt .v .vo { opacity: 0; }

  /* 4 投屏 */
  .c-sheet { border: 1px solid var(--line-2); border-radius: 14px; background: var(--bg-1); padding: 12px 12px 10px; }
  .c-sh-hd { display: flex; align-items: center; justify-content: space-between; gap: 8px; font-size: 14px; font-weight: 600; }
  .c-vpn { display: inline-flex; align-items: center; gap: 6px; font: 500 11px/1 var(--mono); color: var(--fg-2); padding: 5px 8px; border-radius: 999px; border: 1px solid var(--line-2); font-weight: 500; }
  .c-vpn::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: var(--ok); }
  .c-scan { position: relative; height: 2px; margin: 10px 0 4px; background: var(--line); overflow: hidden; border-radius: 1px; }
  .c-scan::after { content: ""; position: absolute; left: 0; top: 0; bottom: 0; width: 34%; background: var(--ac); transform: translateX(-100%); }
  .c-demo.c-on[data-mode="new"] .c-scan::after { animation: c-scn-a 1s linear 3; }
  .c-demo.c-on[data-mode="old"] .c-scan::after { animation: c-scn-b 1s linear 3; }
  @keyframes c-scn-a { to { transform: translateX(300%); } }
  @keyframes c-scn-b { to { transform: translateX(300%); } }
  .c-gh { display: flex; align-items: center; gap: 8px; margin: 8px 0 2px; font: 500 11px/1 var(--mono); color: var(--fg-3); letter-spacing: .06em; }
  .c-gh i { flex: 1; height: 1px; background: var(--line); }
  .c-gbody { position: relative; min-height: 84px; }
  .c-dev { display: flex; align-items: center; gap: 10px; width: 100%; height: 40px; padding: 0 8px; border-radius: 9px; border: 1px solid transparent; background: none; text-align: left; font-size: 14px; cursor: pointer; color: var(--fg); }
  .c-dev:hover { background: var(--bg-2); }
  .c-dev .tv { width: 22px; height: 15px; border-radius: 3px; border: 1.5px solid var(--fg-2); position: relative; flex: none; }
  .c-dev .tv::after { content: ""; position: absolute; left: 50%; bottom: -5px; width: 8px; height: 1.5px; margin-left: -4px; background: var(--fg-2); }
  .c-dev small { margin-left: auto; font: 11px/1 var(--mono); color: var(--fg-3); }
  .c-dev .ok { display: none; margin-left: auto; font: 500 11px/1 var(--mono); color: var(--ok); }
  .c-dev.conn { border-color: color-mix(in srgb, var(--ok) 50%, var(--line-2)); }
  .c-dev.conn small { display: none; }
  .c-dev.conn .ok { display: inline; }
  .js .c-dev { opacity: 0; transform: translateY(6px); transition: opacity .35s, transform .45s var(--ease), background .15s; }
  .js .c-demo.c-on[data-mode="new"] .c-dev { opacity: 1; transform: none; transition-delay: calc(var(--i) * 380ms + 500ms), calc(var(--i) * 380ms + 500ms), 0s; }
  .c-note { position: absolute; inset: 0; display: grid; place-items: center; text-align: center; font-size: 13px; line-height: 1.5; color: var(--fg-3); pointer-events: none; opacity: 0; transition: opacity .3s; padding: 0 10px; }
  .c-demo[data-mode="old"] .c-note { opacity: 1; transition-delay: 3s; }
  .c-ip { display: flex; align-items: center; justify-content: center; height: 34px; margin-top: 6px; border-radius: 9px; border: 1px dashed var(--line-3); font-size: 13px; color: var(--fg-2); transition: opacity .3s; }
  .c-demo[data-mode="old"] .c-ip { opacity: 0; }
  .js .c-card:not(.c-on) .c-ip { opacity: 0; }

  /* 5 一句话搜 */
  .c-nlbox { display: flex; align-items: center; gap: 8px; height: 42px; padding: 0 10px 0 12px; border: 1px solid var(--line-2); border-radius: 10px; background: var(--bg-1); font-size: 14px; }
  .c-nlbox > svg { color: var(--fg-3); flex: none; }
  .c-typed { flex: 0 1 auto; min-width: 0; white-space: nowrap; overflow: hidden; color: var(--fg); }
  .c-typed.empty { color: var(--fg-3); }
  .c-caret { width: 1.5px; height: 18px; background: var(--fg); flex: none; margin-left: -6px; animation: c-bl 1s steps(1) infinite; }
  .c-demo[data-mode="old"] .c-caret { display: none; }
  @keyframes c-bl { 50% { opacity: 0; } }
  .c-ai { margin-left: auto; font: 600 11px/1 var(--mono); padding: 5px 7px; border-radius: 6px; background: var(--ac-soft); color: var(--ac); flex: none; transition: opacity .3s; }
  .c-demo[data-mode="old"] .c-ai { opacity: 0; }
  .c-flt { margin-top: 12px; display: grid; gap: 8px; }
  .c-fr2 { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
  .c-fr2 > span { min-width: 3em; font-size: 12.5px; color: var(--fg-3); flex: none; }
  .c-fc { height: 30px; padding: 0 11px; border-radius: 999px; border: 1px solid var(--line-2); background: var(--bg); color: var(--fg-2); font-size: 12.5px; cursor: pointer; transition: background .25s, border-color .25s, color .25s, transform .25s var(--ease); }
  .c-fc:hover { border-color: var(--line-3); color: var(--fg); }
  .c-fc[aria-pressed="true"] { background: var(--inv); border-color: var(--inv); color: var(--inv-fg); transform: scale(1.04); }
  .c-cnt { margin-top: 12px; font: 12.5px/1.4 var(--mono); color: var(--fg-2); }
  .c-cnt b { color: var(--fg); font-weight: 600; }

  /* 6 Quest */
  .c-vscr { position: relative; overflow: hidden; border-radius: 10px; aspect-ratio: 16 / 9.4; background: #05060a url(vr_video.jpg) no-repeat; background-size: 160% auto; background-position: 86% 0; touch-action: pan-y; cursor: default; user-select: none; -webkit-user-select: none; border: 1px solid var(--line-2); color: #fff; }
  .c-demo[data-mode="new"] .c-vscr { touch-action: none; cursor: grab; }
  .c-vscr::after { content: ""; position: absolute; inset: 0; pointer-events: none; background: linear-gradient(180deg, rgba(0,0,0,.15), transparent 30%, rgba(0,0,0,.55)); }
  .c-vscr:focus-visible { outline: 2px solid var(--info); outline-offset: 2px; }
  .c-vb { position: absolute; z-index: 2; left: 14%; right: 14%; bottom: 14px; height: 18px; display: flex; align-items: center; }
  .c-trk { position: relative; width: 100%; height: 4px; border-radius: 2px; background: rgba(255,255,255,.28); }
  .c-demo[data-mode="old"] .c-vb { cursor: pointer; }
  .c-fill { position: absolute; inset: 0; border-radius: 2px; background: #fff; transform-origin: left; transform: scaleX(.117); }
  .c-kn { position: absolute; left: 0; top: 50%; width: 12px; height: 12px; margin-top: -6px; border-radius: 50%; background: #fff; box-shadow: 0 0 0 3px rgba(255,255,255,.2); transition: opacity .3s; }
  .c-demo[data-mode="new"] .c-kn { opacity: 0; }
  .c-demo[data-mode="new"] .c-vb { left: 8%; right: 8%; opacity: .8; }
  .c-demo[data-mode="new"] .c-trk { height: 3px; }
  .c-ray { position: absolute; z-index: 2; left: 50%; bottom: 0; width: 2px; height: 1000px; margin-left: -1px; border-radius: 1px; background: linear-gradient(0deg, rgba(120,200,255,0), rgba(120,200,255,.85)); transform-origin: 50% 100%; transform: scaleY(0); opacity: 0; pointer-events: none; }
  .c-ray.on { opacity: 1; }
  .c-hud { position: absolute; z-index: 3; left: 50%; top: 36%; transform: translate(-50%, -50%) scale(.96); padding: 10px 16px; border-radius: 12px; background: rgba(10,10,14,.72); border: 1px solid rgba(255,255,255,.18); font: 600 20px/1 var(--mono); letter-spacing: -.02em; opacity: 0; transition: opacity .2s, transform .25s var(--ease); pointer-events: none; white-space: nowrap; }
  .c-hud small { font: 500 12px/1 var(--mono); opacity: .7; margin-right: 8px; }
  .c-hud.show { opacity: 1; transform: translate(-50%, -50%); }
  .c-vol { position: absolute; z-index: 3; right: 12px; top: 50%; width: 38px; height: 110px; margin-top: -62px; border-radius: 12px; background: rgba(10,10,14,.72); border: 1px solid rgba(255,255,255,.18); opacity: 0; transition: opacity .2s; pointer-events: none; overflow: hidden; }
  .c-vol.show { opacity: 1; }
  .c-vol .f { position: absolute; left: 0; right: 0; bottom: 0; top: 0; background: rgba(255,255,255,.88); transform-origin: bottom; transform: scaleY(.6); }
  .c-vol .n { position: absolute; left: 0; right: 0; top: 6px; text-align: center; font: 600 11px/1 var(--mono); color: #fff; mix-blend-mode: difference; }
  .c-miss { position: absolute; z-index: 3; left: 50%; bottom: 40px; transform: translateX(-50%); max-width: calc(100% - 20px); padding: 7px 12px; border-radius: 999px; background: rgba(10,10,14,.78); border: 1px solid rgba(255,255,255,.18); font-size: 12.5px; line-height: 1.2; text-align: center; opacity: 0; transition: opacity .25s; pointer-events: none; }
  .c-miss.show { opacity: 1; }

  /* 性能专区 */
  .c-ph { margin: 14px 0 0; font-size: clamp(22px, 3vw, 28px); font-weight: 600; letter-spacing: -.03em; line-height: 1.2; }
  .c-psub { margin: 8px 0 0; font-size: 14.5px; color: var(--fg-2); max-width: 38em; text-wrap: pretty; }
  .c-perf { margin-top: 22px; border: 1px solid var(--line); border-radius: var(--r); background: var(--bg-1); overflow: hidden; }
  .c-pr { display: grid; grid-template-columns: minmax(0, 1.25fr) minmax(0, 1fr) minmax(0, 1.05fr); gap: 8px 24px; align-items: center; padding: 18px 22px; border-top: 1px solid var(--line); }
  .c-pr:first-child { border-top: 0; }
  .c-pt { font-size: 14.5px; line-height: 1.5; color: var(--fg); text-wrap: pretty; overflow-wrap: anywhere; }
  .c-ptrk { height: 8px; border-radius: 4px; background: var(--bg-3); overflow: hidden; }
  .c-pb { display: block; height: 100%; width: 100%; background: var(--ac); transform-origin: left; transform: scaleX(var(--to)); border-radius: 4px; }
  .c-pr.z .c-pb { transform: scaleX(.014); }
  .js .c-perf:not(.c-in) .c-pb { transform: scaleX(1); background: var(--fg-3); }
  .js .c-perf.c-in .c-pb { transition: transform 1.1s var(--ease), background .7s ease; transition-delay: calc(var(--i) * 130ms + 200ms); }
  .c-pv { display: flex; align-items: baseline; flex-wrap: wrap; gap: 4px 10px; font: 13px/1.5 var(--mono); }
  .c-pv s { color: var(--fg-3); text-decoration-color: var(--line-3); }
  .c-pv .ar { color: var(--fg-3); }
  .c-pv b { color: var(--ac); font-weight: 600; }
  .c-pv small { flex-basis: 100%; font: 12px/1.4 var(--mono); color: var(--fg-3); }
  .c-pnote { margin: 14px 2px 0; font-size: 13.5px; line-height: 1.7; color: var(--fg-2); text-wrap: pretty; }

  @media (max-width: 1023px) { .c-nums { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
  @media (max-width: 800px) {
    .c-bento { grid-template-columns: minmax(0, 1fr); }
    .c-card, .c-card.s2, .c-card.s5 { grid-column: auto; }
    .c-pr { grid-template-columns: minmax(0, 1fr); padding: 16px 16px 18px; }
  }
  @media (max-width: 640px) {
    .c-num { padding: 16px 16px 14px; }
    .c-card .ft-txt { padding: 20px 18px 14px; }
    .c-seg button { height: 36px; min-width: 74px; }
    .c-fc { height: 34px; }
    .c-dev { height: 44px; }
    .c-hud { font-size: 17px; }
  }
  @media (prefers-reduced-motion: reduce) {
    .c-sc { animation: none !important; }
    .c-caret { animation: none !important; }
  }`;

  const js = String.raw`
  (() => {
    const $ = (s, r) => (r || document).querySelector(s), $$ = (s, r) => [...(r || document).querySelectorAll(s)];
    const root = document.documentElement;
    const rm = matchMedia('(prefers-reduced-motion: reduce)').matches;
    const clamp = (v, a, b) => Math.min(b, Math.max(a, v));
    const hasIO = 'IntersectionObserver' in window;
    const D = /*@D*/{};
    const T = (o) => o[root.dataset.lang] || o.en;
    const N = (o, n) => T(o).replace('{n}', n);
    const langHooks = [];
    new MutationObserver(() => langHooks.forEach((f) => f())).observe(root, { attributes: true, attributeFilter: ['data-lang'] });
    const setAl = () => $$('[data-al]').forEach((el) => el.setAttribute('aria-label', T(D.al[el.dataset.al])));
    langHooks.push(setAl); setAl();

    /* ── 大数字：数位滚动，旧值 → 新值（空格＝空白位，滚完后收窄） ── */
    const nums = $('#c-nums');
    if (nums) {
      const ods = $$('.c-od', nums);
      ods.forEach((el) => {
        const w = Math.max(el.dataset.to.length, el.dataset.from.length);
        const to = el.dataset.to.padStart(w, ' '), from = el.dataset.from.padStart(w, '0');
        const idx = (ch) => (ch === ' ' ? 10 : +ch);
        el.setAttribute('role', 'img'); el.setAttribute('aria-label', el.dataset.to.trim());
        el.textContent = '';
        el._cols = [...to].map((ch, k) => {
          const dg = document.createElement('span'); dg.className = 'c-dg'; dg.setAttribute('aria-hidden', 'true');
          const col = document.createElement('span'); col.className = 'c-dgi';
          col.style.setProperty('--k', k); col.style.setProperty('--d', idx(from[k]));
          col.innerHTML = '0123456789 '.split('').map((n) => '<i>' + (n === ' ' ? '&nbsp;' : n) + '</i>').join('');
          dg.appendChild(col); el.appendChild(dg);
          return [col, ch, dg];
        });
      });
      const go = () => ods.forEach((el) => el._cols.forEach(([col, ch, dg]) => {
        if (!rm) col.classList.add('go');
        col.style.setProperty('--d', ch === ' ' ? 10 : ch);
        if (ch === ' ') {
          const fin = () => { dg.style.width = dg.offsetWidth + 'px'; void dg.offsetWidth; dg.classList.add('c-gone'); dg.style.width = '0'; };
          if (rm) dg.style.width = '0'; else setTimeout(fin, 1300 + (+col.style.getPropertyValue('--k')) * 110);
        }
      }));
      if (!hasIO || rm) go();
      else {
        const io = new IntersectionObserver((es) => { if (es.some((e) => e.isIntersecting)) { io.disconnect(); setTimeout(go, 250); } }, { threshold: .4 });
        io.observe(nums);
      }
    }

    /* ── 性能条：进入视口时旧条缩到新值 ── */
    const perf = $('#c-perf');
    if (perf) {
      if (!hasIO || rm) perf.classList.add('c-in');
      else {
        const io = new IntersectionObserver((es) => { if (es.some((e) => e.isIntersecting)) { io.disconnect(); perf.classList.add('c-in'); } }, { threshold: .35 });
        io.observe(perf);
      }
    }

    /* ── 卡片进入视口：点亮、播放；离开：暂停 ── */
    const cards = $$('.c-card');
    const onEnter = {};
    let loopWant = false;
    if (hasIO) {
      const cio = new IntersectionObserver((es) => es.forEach((e) => {
        const c = e.target;
        c.classList.toggle('c-off', !e.isIntersecting);
        c._vis = e.isIntersecting;
        if (e.isIntersecting && !c.classList.contains('c-on')) { c.classList.add('c-on'); const f = onEnter[c.dataset.demo]; if (f) f(c); }
        if (loopWant) loopCheck();
      }), { threshold: .25 });
      cards.forEach((c) => cio.observe(c));
    } else cards.forEach((c) => { c.classList.add('c-on'); c._vis = true; });

    /* ── 旧版 / 新版 开关 ── */
    const modeHooks = {};
    cards.forEach((card) => {
      const btns = $$('.c-seg button', card);
      if (!btns.length) return;
      const set = (m) => {
        card.dataset.mode = m;
        btns.forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.set === m)));
        const f = modeHooks[card.dataset.demo]; if (f) f(card, m);
      };
      btns.forEach((b) => b.addEventListener('click', () => set(b.dataset.set)));
    });

    /* ── 分割线 ── */
    const splits = $$('.c-split').map((sp) => {
      const knob = $('.knob', sp);
      let p = 50, drag = false;
      const set = (v) => { p = clamp(v, 0, 100); sp.style.setProperty('--p', p.toFixed(2)); knob.setAttribute('aria-valuenow', Math.round(p)); };
      const fromX = (x) => { const r = sp.getBoundingClientRect(); set((x - r.left) / r.width * 100); };
      sp.addEventListener('pointerdown', (e) => {
        if (e.pointerType === 'mouse' && e.button !== 0) return;
        const r = sp.getBoundingClientRect();
        if (e.pointerType !== 'mouse' && Math.abs(e.clientX - (r.left + r.width * p / 100)) > 44) return; // 触屏：只在圆钮附近抓取，别和上下滑页面抢
        drag = true; sp.classList.add('drag'); sp.setPointerCapture(e.pointerId); fromX(e.clientX); sp._touched = true;
      });
      sp.addEventListener('pointermove', (e) => { if (drag) fromX(e.clientX); });
      const end = () => { drag = false; sp.classList.remove('drag'); };
      sp.addEventListener('pointerup', end); sp.addEventListener('pointercancel', end);
      knob.addEventListener('keydown', (e) => {
        const k = { ArrowLeft: -5, ArrowRight: 5 }[e.key];
        if (k) { e.preventDefault(); set(p + k); sp._touched = true; }
        else if (e.key === 'Home') { e.preventDefault(); set(0); } else if (e.key === 'End') { e.preventDefault(); set(100); }
      });
      sp._set = set;
      return sp;
    });
    // 第一次进入视口时轻轻晃一下，提示可以拖
    const nudge = (sp) => {
      if (rm || sp._touched) return;
      const t0 = performance.now(), Dur = 1500;
      const f = (now) => {
        if (sp._touched) return;
        const u = Math.min(1, (now - t0) / Dur);
        sp._set(50 + Math.sin(u * Math.PI * 2) * 16 * (1 - u * .3));
        if (u < 1) requestAnimationFrame(f); else sp._set(50);
      };
      requestAnimationFrame(f);
    };
    cards.forEach((c) => { const sp = $('.c-split', c); if (sp && !c.dataset.demo) { c.dataset.demo = 'sp' + sp.dataset.split; onEnter[c.dataset.demo] = () => setTimeout(() => nudge(sp), 300); } });

    /* ── 1 补帧：同一个动画，30 与 60 帧/秒两种出帧间隔 ── */
    const fpsRoot = $('[data-split="fps"]');
    let loopOn = false, FW = 400;
    function loopCheck() {
      const vis = !!(fpsRoot && fpsRoot.closest('.c-card')._vis) && !document.hidden;
      if (vis && !loopOn) { loopOn = true; requestAnimationFrame(tick); }
    }
    const parts = fpsRoot ? $$('.c-layer', fpsRoot).slice(0, 2).map((l) => ({ bars: $('.c-bars', l), ball: $('.c-ball', l) })) : [];
    const draw = (pt, tt) => {
      const x = -((tt * 380) % 48);
      const ph = (tt / 1.7) % 1, tri = ph < .5 ? ph * 2 : 2 - ph * 2;
      const bx = tri * (FW - 30), by = Math.abs(Math.sin(tt * Math.PI / .62)) * 78;
      pt.bars.style.transform = 'translate3d(' + x.toFixed(2) + 'px,0,0)';
      pt.ball.style.transform = 'translate3d(' + bx.toFixed(2) + 'px,' + (-by).toFixed(2) + 'px,0)';
    };
    function tick(now) {
      const c = fpsRoot.closest('.c-card');
      if (!c._vis || document.hidden) { loopOn = false; return; }
      const t = now / 1000;
      draw(parts[0], Math.floor(t * 30) / 30);
      draw(parts[1], Math.floor(t * 60) / 60);
      requestAnimationFrame(tick);
    }
    if (fpsRoot) {
      loopWant = !rm;
      if ('ResizeObserver' in window) new ResizeObserver(() => { FW = fpsRoot.clientWidth; if (rm) { draw(parts[0], .42); draw(parts[1], .42); } }).observe(fpsRoot);
      FW = fpsRoot.clientWidth || 400;
      if (rm) { draw(parts[0], .42); draw(parts[1], .42); }
      document.addEventListener('visibilitychange', () => loopWant && loopCheck());
    }

    /* ── 4 投屏：设备一台台出现，点一下选中 ── */
    const cast = $('[data-demo="cast"]');
    if (cast) $$('.c-dev', cast).forEach((d) => d.addEventListener('click', () => {
      if (cast.dataset.mode !== 'new') return;
      const was = d.classList.contains('conn');
      $$('.c-dev', cast).forEach((x) => x.classList.remove('conn'));
      if (!was) d.classList.add('conn');
    }));
    modeHooks.cast = (c) => $$('.c-dev', c).forEach((x) => x.classList.remove('conn'));

    /* ── 5 一句话搜：打字机 + 条件逐个亮起 ── */
    const nl = $('[data-demo="nl"]');
    if (nl) {
      const typed = $('.c-typed', nl), cnt = $('.c-cnt', nl), chips = $$('.c-fc', nl);
      const chipOf = (id) => chips.find((c) => c.dataset.id === id);
      let timers = [], gen = 0;
      const clear = () => { timers.forEach(clearTimeout); timers = []; };
      const steps = () => { const t = T(D.nlText); return [['mo', D.keyMonth], ['hot', D.keyHot], ['tg', D.keyTag]].map(([id, k]) => [t.indexOf(T(k)) + T(k).length, id]); };
      const count = () => {
        const n = chips.filter((c) => c.getAttribute('aria-pressed') === 'true').length;
        cnt.innerHTML = N(nl.dataset.mode === 'new' ? D.cntNew : D.cntOld, n);
      };
      const showText = (t) => { typed.textContent = t || T(D.ph); typed.classList.toggle('empty', !t); };
      const reset = () => { clear(); chips.forEach((c) => c.setAttribute('aria-pressed', 'false')); };
      const play = () => {
        reset();
        const TEXT = T(D.nlText), ST = steps();
        if (rm) { showText(TEXT); ST.forEach((s) => chipOf(s[1]).setAttribute('aria-pressed', 'true')); count(); return; }
        showText(''); count(); typed.classList.remove('empty'); typed.textContent = '';
        let i = 0;
        const step = () => {
          i++; typed.textContent = TEXT.slice(0, i);
          ST.forEach((s) => { if (s[0] === i) timers.push(setTimeout(() => { chipOf(s[1]).setAttribute('aria-pressed', 'true'); count(); }, 220)); });
          if (i < TEXT.length) timers.push(setTimeout(step, 95));
        };
        timers.push(setTimeout(step, 500));
      };
      chips.forEach((c) => c.addEventListener('click', () => { c.setAttribute('aria-pressed', String(c.getAttribute('aria-pressed') !== 'true')); count(); }));
      modeHooks.nl = (c, m) => { if (m === 'new') play(); else { reset(); showText(''); count(); } };
      onEnter.nl = () => play();
      // 换语言：新版重新打一遍，旧版只换文字
      langHooks.push(() => { if (!nl.classList.contains('c-on')) { showText(T(D.nlText)); count(); return; } if (nl.dataset.mode === 'new') play(); else { showText(''); count(); } });
    }

    /* ── 6 Quest：旧版瞄准细条，新版直接在幕布上拖 ── */
    const vr = $('[data-demo="vr"]');
    if (vr) {
      const scr = $('.c-vscr', vr), hud = $('.c-hud', vr), tEl = $('.t', hud), hudS = $('small', hud), vol = $('.c-vol', vr), volF = $('.f', vol), volN = $('.n', vol);
      const miss = $('.c-miss', vr), ray = $('.c-ray', vr), fill = $('.c-fill', vr), kn = $('.c-kn', vr), trk = $('.c-trk', vr);
      const TOTAL = 720, SPAN = 240;
      let cur = 84, v = .6, st = null, hideT = 0, missT = 0;
      const fmt = (s) => { s = Math.max(0, Math.round(s)); return String(Math.floor(s / 60)).padStart(2, '0') + ':' + String(s % 60).padStart(2, '0'); };
      const render = (t) => {
        fill.style.transform = 'scaleX(' + (t / TOTAL).toFixed(4) + ')';
        kn.style.transform = 'translateX(' + (t / TOTAL * trk.clientWidth - 6).toFixed(1) + 'px)';
      };
      const showVol = () => { volF.style.transform = 'scaleY(' + v.toFixed(3) + ')'; volN.textContent = Math.round(v * 100); };
      const flash = (el, on) => el.classList.toggle('show', on);
      const later = () => { clearTimeout(hideT); hideT = setTimeout(() => { flash(hud, false); flash(vol, false); }, 700); };
      const skipTxt = () => { hudS.textContent = T(D.skipTo); };
      render(cur); showVol();
      if ('ResizeObserver' in window) new ResizeObserver(() => render(cur)).observe(trk);
      langHooks.push(skipTxt);
      modeHooks.vr = () => { flash(hud, false); flash(vol, false); ray.classList.remove('on'); render(cur); };
      scr.addEventListener('pointerdown', (e) => {
        if (e.pointerType === 'mouse' && e.button !== 0) return;
        if (vr.dataset.mode === 'old') {
          const b = trk.getBoundingClientRect();
          const hit = Math.abs(e.clientY - (b.top + b.height / 2)) <= 9 && e.clientX >= b.left - 10 && e.clientX <= b.right + 10;
          if (!hit) { flash(miss, true); clearTimeout(missT); missT = setTimeout(() => flash(miss, false), 1300); return; }
          st = { bar: true }; scr.setPointerCapture(e.pointerId);
          cur = clamp((e.clientX - b.left) / b.width, 0, 1) * TOTAL; render(cur); tEl.textContent = fmt(cur); skipTxt(); flash(hud, true); return;
        }
        st = { x: e.clientX, y: e.clientY, axis: null, cur0: cur, v0: v }; scr.setPointerCapture(e.pointerId);
      });
      scr.addEventListener('pointermove', (e) => {
        const r = scr.getBoundingClientRect();
        if (vr.dataset.mode === 'old' && (st || e.pointerType === 'mouse')) {
          const ox = r.width / 2, oy = r.height, dx = e.clientX - r.left - ox, dy = e.clientY - r.top - oy;
          ray.style.transform = 'rotate(' + Math.atan2(dx, -dy).toFixed(4) + 'rad) scaleY(' + (Math.hypot(dx, dy) / 1000).toFixed(4) + ')';
          ray.classList.add('on');
        }
        if (!st) return;
        if (st.bar) { const b = trk.getBoundingClientRect(); cur = clamp((e.clientX - b.left) / b.width, 0, 1) * TOTAL; render(cur); tEl.textContent = fmt(cur); return; }
        const dx = e.clientX - st.x, dy = e.clientY - st.y;
        if (!st.axis && Math.max(Math.abs(dx), Math.abs(dy)) > 8) st.axis = Math.abs(dx) >= Math.abs(dy) ? 'h' : 'v';
        if (st.axis === 'h') {
          const t = clamp(st.cur0 + dx / r.width * SPAN, 0, TOTAL); st.t = t;
          hudS.textContent = N(dx >= 0 ? D.fwd : D.back, Math.abs(Math.round(t - st.cur0))); tEl.textContent = fmt(t);
          flash(hud, true); flash(vol, false); render(t);
        } else if (st.axis === 'v') {
          v = clamp(st.v0 - dy / (r.height * .7), 0, 1); showVol(); flash(vol, true); flash(hud, false);
        }
      });
      const up = () => {
        if (!st) return;
        if (st.t != null) cur = st.t;
        st = null; later(); ray.classList.remove('on');
      };
      scr.addEventListener('pointerup', up); scr.addEventListener('pointercancel', up);
      scr.addEventListener('pointerleave', () => { if (!st) ray.classList.remove('on'); });
      scr.addEventListener('keydown', (e) => {
        const k = e.key;
        if (k === 'ArrowLeft' || k === 'ArrowRight') { e.preventDefault(); cur = clamp(cur + (k === 'ArrowRight' ? 10 : -10), 0, TOTAL); render(cur); skipTxt(); tEl.textContent = fmt(cur); flash(hud, true); later(); }
        else if (k === 'ArrowUp' || k === 'ArrowDown') { e.preventDefault(); v = clamp(v + (k === 'ArrowUp' ? .05 : -.05), 0, 1); showVol(); flash(vol, true); later(); }
      });
    }

    /* ── 完整清单：全部展开 / 收起（清单由页面按分组画在本版块里） ── */
    const all = $('#c-all');
    if (all) {
      const grps = $$('.rn-grp', all.closest('article'));
      const sync = () => { all.textContent = T(grps.every((g) => g.open) ? D.close : D.open); };
      all.addEventListener('click', () => { const o = !grps.every((g) => g.open); grps.forEach((g) => { g.open = o; }); sync(); });
      grps.forEach((g) => g.addEventListener('toggle', sync));
      langHooks.push(sync); sync();
    }
  })();`.replace('/*@D*/{}', JSON.stringify(D));

  return { html, css, js, groups };
}
