# 7V34系列 図版

仕様書・データシート・設計資料に貼る図です。白地の印刷用紙面（ラストラステクニカ・インストゥルメント）で、型番・信号名・数値は等幅書体、琥珀色は要点だけに使います。

| 図 | ファイル | 内容 | 掲載先 | 原稿 |
|:---|:---|:---|:---|:---|
| 図1 | [levels.png](levels.png) | 論理レベルと判定しきい値（出力レベル、IS の参考計算、AL の遷移点の目標） | README、SPEC | `docs/SPEC.md` |
| 図2 | [pinout.png](pinout.png) | 端子配置（04・00・02、AL／IS 共通、上面図） | SPEC、各データシート 3 章 | `docs/datasheets/7V34*.md` |
| 図3 | [truth_table.png](truth_table.png) | 真理値表（04・00・02） | 各データシート 4 章 | `docs/datasheets/7V34*.md` |
| 図4 | [al_vs_is.png](al_vs_is.png) | AL と IS の信号の通り道（1 回路分） | SPEC、DESIGN | `docs/DESIGN.md` |
| 図5 | [al04_cell.png](al04_cell.png) | 7V34AL04P 1 回路分の構成と導通（Rev.0 の採用案：1.45倍増幅・上側V10クランプ・BUF）、入力段3案の比較 | `hardware/7V34AL04P/DESIGN.md` | `hardware/7V34AL04P/DESIGN.md` |
| 図6 | [timing.png](timing.png) | 伝搬遅延の定義（3値インバータの例） | 各データシート 8 章 | `docs/SPEC.md`、`docs/datasheets/7V34AL04P.md` |
| 図7 | [part_number.png](part_number.png) | 型番の読み方とロジック番号（番号の決まり、割当済・予約・仮予約・欠番、番号帯） | README、SPEC | [番号台帳](../LOGIC_NUMBERS.md) |
| 図8 | [logic_map.png](logic_map.png) | 論理検証用サブモジュール `logic/`（trit-logic）と値・関数の対応、真理値表との照合結果 | README、SPEC | `logic/`、`docs/datasheets/7V34*.md` |
| 図9 | [al_margin.png](al_margin.png) | 7V34AL04P の遷移点と実効ノイズマージン（遷移点の窓 2.5／7.5 V ± 0.75 V、Case 2 の予想と実測欄）、入力段3案の遷移点 | DESIGN「試作前の判定案」、AL04 DESIGN「入力段の比較」 | `docs/DESIGN.md`、`hardware/7V34AL04P/DESIGN.md` |
| 図10 | [is_budget.png](is_budget.png) | IS 方式の遅延予算（1,000 ns の配分）と候補部品の典型値・最大値、IS04 の2段選択（比較案） | DESIGN「遅延予算と出力選択」、IS04 DESIGN | `docs/DESIGN.md`、`hardware/7V34IS04P/DESIGN.md` |
| 図11 | [power_off_input.png](power_off_input.png) | 電源断入力：送信側が10 Vのまま受信側の電源が切れたときの回り込みと、受信側での遮断（Rev.0の設計要求）、V10の上昇の計算 | DESIGN「電源断入力」 | `docs/DESIGN.md`、`hardware/7V34AL04P/al-backfeed.cir` |
| 図12 | [receiver_cutoff.png](receiver_cutoff.png) | 7V34AL04P 受信側の遮断と放電（比較案）：1入力分の構成、電源が落ちるときの順番、遮断後に残る電圧 | AL04 DESIGN | `hardware/7V34AL04P/DESIGN.md`、`receiver-off.cir` |
| 図13 | [is04_selector.png](is04_selector.png) | 7V34IS04P 選択段の電圧差と遅延（比較案）：直列抵抗とオン抵抗、0.6 V／1.2 Vの注記、200 ns目標 | IS04 DESIGN | `hardware/7V34IS04P/DESIGN.md`、`selector.cir` |
| 図14 | [brand.png](brand.png) | 烙印：紋章と型番（基板のシルク）、紋章と社名の銘板（README・表紙）、暗い基板での反転。2026-12-21所有者指示 | README「基板の烙印文字」 | `docs/brand/`、`branding/` |

## 状態と数値の扱い

- 図の数値は設計目標・設計案です。実測値・保証値ではありません。2026-12-21（`ad3eff4`）に、2026-12-19の採用決定（`40c7ec6`・`d7a3aa5`・`e9f3039`）に合わせて図1・2・4・5・9・10を改訂し、図11〜13を追加しました。図3・6・8は見出しの電源表記だけを直しました。図7は同日、[番号台帳](../LOGIC_NUMBERS.md)（`d6457dc`）に合わせて描き直し、旧番号枠（`5M00` など）を除きました。
- 図中の「未測定」は現在も有効です。VDDの公称値・範囲とISの上下しきい値は再検討中で、図では「参考」「再検討中」と表記しています。
- AL のノイズマージンの目標は、遷移点の窓 T1 = 2.5 ± 0.75 V、T2 = 7.5 ± 0.75 V による各側1.5 V以上です（2026-12-19所有者決定）。図9はCase 2（採用）の簡易モデルの予想、目標の窓、実測欄（未測定）を分けて並べています。
- 図8の `logic/` は trit-logic の `ec164e0` 時点です。真理値表42行の照合は2026-12-19にNode.js版とPython版で行いました（[照合記録](../datasheets/README.md#真理値の照合記録)）。サブモジュールを更新したとき、または真理値表を変えたときは照合し直します。
- 図10の部品の遅延は DESIGN に転記した資料の代表値（CD4052B は最大値も）で、条件は DESIGN の表のとおりです。配分案との比較用です。CD4052B の最大値が選択の配分を超えることを図中に示しています。
- 各図の頁頭は烙印です。左上の社名を PenchantManufacture の輪郭、右上をラストラステクニカの紋章（`docs/brand/`）にしました（2026-12-21、それまでは点線枠で場所だけを確保）。図14に烙印の組み方をまとめています。紋章は CC BY-NC 4.0 で、図の CC BY 4.0 の対象に含みません。

## 2026-12-19の採用決定と2026-12-21の追加検討

- 図4・5: ALの経路を入力保護（RIN＋上側V10・下側GNDのクランプ）→ 1.45倍増幅（中心V10/2）→ MOSFET網 → 分圧 → 線形フォロワBUF（標準）にそろえました。V10は通常INT給電です。図5の下段はCase 2の採用を明示し、Case 0・1は比較用です。
- 図9: 上のグラフをCase 2の予想（T1 2.11〜2.59 V、T2 7.05〜7.88 V）に替え、余裕の表に実測欄を設けました。
- 図1・2・10: VDDを「再検討中」、ISのしきい値を「参考計算」とし、図10は選択方式と01の出力が比較案に依存することを示しました。図6の測定中点と公称0／5／10 Vは維持しています。
- 図11〜13: [電源断入力](../DESIGN.md)の要求（受信側だけで防ぐ）、AL04の遮断・放電の比較、IS04の選択段の比較を清書しました。いずれも未実装・未測定の比較案で、部品名は候補です。数値はngspice 47の計算で、資料の保証値ではありません。

## 編集元と再出力

- 編集元は Claude Design のキャンバス「7V3400SeriesDIPComponent 図解」です。頁は「系列の約束」（図1・図7・図8）、「端子と論理」（図2・図3）、「回路と測定」（図4〜図6、図9・図10）、「Rev.0 の追加検討」（図11〜図13）。
- PNG は各アートボードを幅 1040 px の 2 倍で撮影し、64 色に減色しています。
- 原稿（仕様・データシート・設計資料）の数値やピン配置を変えたときは、キャンバスの該当図を直して PNG を書き出し直し、原稿と図の両方を照合します。
