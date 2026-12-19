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

## 状態と数値の扱い

- 図の数値は原稿のコミット `561067d` 時点の設計目標です。実測値・保証値ではありません。
- AL の遷移点、遅延の実測値は「未測定」、AL04 の入力クランプ上側（`V10` か `VDD_INT` か）は「未決」と図中に明記しています。決まったら図も直します。
- 図8の `logic/` は trit-logic の `e34988f`（0.5.0）時点です。真理値表42行の照合は2026-12-17にPython版で行いました。サブモジュールを更新したとき、または真理値表を変えたときは照合し直します。
- 烙印は場所（点線枠）だけを確保しています。意匠は未決です。

2026-12-19に [6型番の照合記録](../datasheets/README.md#真理値の照合記録) を更新しました。**Claude Designで清書待ち**。図8は現行の固定版 `ec164e0` とNode.js・Pythonの42行一致へ更新します。図1・4～6は従来の電圧・信号名・中点定義を維持し、図5のクランプ先は未決とします。横1040 pxの編集元を使い、データシート0.2の7～8章と設計案の測定条件を再照合します。

## 編集元と再出力

- 編集元は Claude Design のキャンバス「7V3400SeriesDIPComponent 図解」です。頁は「系列の約束」（図1・図7・図8）、「端子と論理」（図2・図3）、「回路と測定」（図4〜図6）。
- PNG は各アートボードを幅 1040 px の 2 倍で撮影し、64 色に減色しています。
- 原稿（仕様・データシート・設計資料）の数値やピン配置を変えたときは、キャンバスの該当図を直して PNG を書き出し直し、原稿と図の両方を照合します。
