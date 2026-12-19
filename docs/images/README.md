# 7V34系列 図版

仕様書・データシート・設計資料に貼る図です。白地の印刷用紙面（ラストラステクニカ・インストゥルメント）で、型番・信号名・数値は等幅書体、琥珀色は要点だけに使います。

| 図 | ファイル | 内容 | 掲載先 | 原稿 |
|:---|:---|:---|:---|:---|
| 図1 | [levels.png](levels.png) | 論理レベルと判定しきい値（出力レベル、IS の判定境界、AL の公称入力） | README、SPEC | `docs/SPEC.md` |
| 図2 | [pinout.png](pinout.png) | 端子配置（04・00・02、AL／IS 共通、上面図） | SPEC、各データシート 3 章 | `docs/datasheets/7V34*.md` |
| 図3 | [truth_table.png](truth_table.png) | 真理値表（04・00・02） | 各データシート 4 章 | `docs/datasheets/7V34*.md` |
| 図4 | [al_vs_is.png](al_vs_is.png) | AL と IS の信号の通り道（1 回路分） | SPEC、DESIGN | `docs/DESIGN.md` |
| 図5 | [al04_cell.png](al04_cell.png) | 7V34AL04P 1 回路分の構成と導通（設計案） | `hardware/7V34AL04P/DESIGN.md` | `hardware/7V34AL04P/DESIGN.md` |
| 図6 | [timing.png](timing.png) | 伝搬遅延の定義（3値インバータの例） | 各データシート 8 章 | `docs/SPEC.md`、`docs/datasheets/7V34AL04P.md` |
| 図7 | [part_number.png](part_number.png) | 型番の読み方と独自機能の番号枠 | README、SPEC、データシート一覧 | `docs/SPEC.md` |
| 図8 | [logic_map.png](logic_map.png) | 論理検証用サブモジュール `logic/`（trit-logic）と値・関数の対応、真理値表との照合結果 | README、SPEC | `logic/`、`docs/datasheets/7V34*.md` |
| 図9 | [al_margin.png](al_margin.png) | 7V34AL04P の遷移点と実効ノイズマージン（遷移点の窓 2.5／7.5 V ± 0.75 V による判定案） | DESIGN「試作前の判定案」 | `docs/DESIGN.md`、`hardware/7V34AL04P/DESIGN.md` |
| 図10 | [is_budget.png](is_budget.png) | IS 方式の遅延予算（1,000 ns の配分）と候補部品の典型値・最大値 | DESIGN「遅延予算と出力選択」 | `docs/DESIGN.md` |

## 状態と数値の扱い

- 図の数値は設計目標・設計案です。実測値・保証値ではありません。図1・5・8は2026-12-19（7V34 `02bebbe`）時点の原稿に合わせて改訂し、図9・10を追加しました。図2〜4・6・7は従来の内容です。
- AL の遷移点、遅延の実測値は「未測定」、AL04 の入力クランプ上側（`V10` か `VDD_INT` か）は「未決」と図中に明記しています。決まったら図も直します。
- AL のノイズマージンの目標は、遷移点の窓 T1 = 2.5 ± 0.75 V、T2 = 7.5 ± 0.75 V による各側1.5 V以上です（2026-12-19所有者決定）。図1・図9はこの目標と、簡易モデルの予想（目標未達の2つを琥珀色）を並べています。
- 図8の `logic/` は trit-logic の `ec164e0` 時点です。真理値表42行の照合は2026-12-19にNode.js版とPython版で行いました（[照合記録](../datasheets/README.md#真理値の照合記録)）。サブモジュールを更新したとき、または真理値表を変えたときは照合し直します。
- 図10の部品の遅延は DESIGN に転記した資料の代表値（CD4052B は最大値も）で、条件は DESIGN の表のとおりです。配分案との比較用です。CD4052B の最大値が選択の配分を超えることを図中に示しています。
- 烙印は場所（点線枠）だけを確保しています。意匠は未決です。

## 編集元と再出力

- 編集元は Claude Design のキャンバス「7V3400SeriesDIPComponent 図解」です。頁は「系列の約束」（図1・図7・図8）、「端子と論理」（図2・図3）、「回路と測定」（図4〜図6、図9・図10）。
- PNG は各アートボードを幅 1040 px の 2 倍で撮影し、64 色に減色しています。
- 原稿（仕様・データシート・設計資料）の数値やピン配置を変えたときは、キャンバスの該当図を直して PNG を書き出し直し、原稿と図の両方を照合します。
