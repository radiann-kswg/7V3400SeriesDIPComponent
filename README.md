<a href="https://github.com/radiann-kswg/LustrousTechnica_Instrument"><picture><source media="(prefers-color-scheme: dark)" srcset="branding/nameplate/LustrousTechnica-Instrument-nameplate-light.svg"><img src="branding/nameplate/LustrousTechnica-Instrument-nameplate.svg" alt="LustrousTechnica Instrument" width="300"></picture></a>

# 7V3400SeriesDIPComponent

LustrousTechnica 7V34 series: ternary logic ICs as DIP-compatible PCB components (0/5/10 V logic levels, supply voltage under review).

ラストラステクニカ・インストゥルメントの3値論理IC基板 `7V34` 系列です。小さなPCB基板をDIP互換部品として扱い、7400シリーズや4000シリーズのようなロジックICとして使える形を目指します。

4値系は別規格として [7V4400SeriesDIPComponent](https://github.com/radiann-kswg/7V4400SeriesDIPComponent) で、5値系は [7V5400SeriesDIPComponent](https://github.com/radiann-kswg/7V5400SeriesDIPComponent) で展開します。

## ひと目でわかる 7V34

| 問い | 答え |
|---|---|
| どんな部品か | 0 V・5 V・10 V の3段の電圧で、1桁の3値（L／M／H）を表す論理ICです。DIPと同じ足並びの小さな基板で作ります |
| 何ができるか | 04 インバータ、00 NMIN、02 NMAX、900 表示・入力の4種類を、それぞれAL／ISの2方式で用意します（計8型番）。外部論理の期待値は [真理値表CSV](docs/datasheets/truth-table.csv) が正本です |
| 2つの方式 | AL は最後まで多値電圧のまま処理し、IS は内部で二値に符号化してから出力で3値に戻します（図4） |
| 今どこまで | 設計案と簡易モデルの計算までです。KiCadは骨格のみで、試作・実測はまだです |
| 読む順番 | この README → [仕様概要](docs/SPEC.md)（約束ごと）→ [試作設計](docs/DESIGN.md)（作り方と決定）→ [データシート](docs/datasheets/README.md)（型番ごと） |

![図4 AL と IS の信号の通り道（1 回路分、Rev.0 の採用案）](docs/images/al_vs_is.png)

## 現在の状態

構想・試作設計段階です。AL04・00・02は1.45倍入力段、線形出力フォロワと内部V10を採用し、上側クランプをV10に接続します。[AL04の入力段・負荷・保護](hardware/7V34AL04P/DESIGN.md) と [IS04の出力選択](hardware/7V34IS04P/DESIGN.md) を簡易モデルで比較しています。KiCadは骨格のみで、試作・実測は未実施です。設計目標や解析値は保証値ではありません。

Rev.0で追加した検討は、[電源断入力（図11）](docs/DESIGN.md#電源断入力)、[AL04の受信側の遮断と放電（図12）](hardware/7V34AL04P/DESIGN.md#受信側の遮断と放電)、[IS04の選択段の電圧差と遅延（図13）](hardware/7V34IS04P/DESIGN.md#選択段の電圧差と遅延) にあります。いずれも比較案で、未実装・未測定です。

## 電気的仕様の目標

| 項目 | 目標 |
|---|---|
| 電源 | [全型番で再検討中](docs/DESIGN.md#電源電圧の再検討)。KiCadに残る12 V表記を給電条件に使わない |
| 電源断入力 | [Rev.0から送信側が10 Vを維持しても受信側だけで保護する](docs/DESIGN.md#電源断入力)。要求段階、未実装・未測定 |
| 論理レベル | 0V / 5V / 10V |
| ISの判定しきい値 | 下側・上側とも未確定 |
| ALの入力 | 公称0／5／10 Vで評価。実際の遷移点は未測定 |
| 出力レベル誤差 | 定格負荷時 ±0.25V以内 |
| ノイズマージン | ISは判定しきい値の確定後に再計算、ALは各側1.5 V以上が目標。[ALの遷移点と判定案](docs/DESIGN.md#入力仕様の定義) を参照 |
| 基板形状 | 列間隔7.62mm、2.54mmピッチ、幅20 mm以下、長さはDIP28相当まで |
| 電源ピン | 右上 |
| GNDピン | 左下 |

図版の一覧と改訂の記録は [docs/images/README.md](docs/images/README.md) にあります。

![図1 論理レベルと判定しきい値（IS のしきい値は参考計算、VDD は再検討中）](docs/images/levels.png)

詳細は [docs/SPEC.md](docs/SPEC.md)、試作設計の方式と決定事項は [docs/DESIGN.md](docs/DESIGN.md)、型番ごとのデータシートは [docs/datasheets/README.md](docs/datasheets/README.md)、KiCadプロジェクトの骨格は [hardware/README.md](hardware/README.md) を参照してください。

## 型番体系

型番は `7V34` ＋ 実装方式記号 ＋ ロジック番号 ＋ `P` です。DIPの本数は74x00シリーズと同様に型番から省略し、ピン数はデータシートとピン配置図で明示します。

![図7 型番の読み方とロジック番号（番号の状態と番号帯は番号台帳による）](docs/images/part_number.png)

番号ごとの状態・根拠・混同点検は [ロジック番号台帳](docs/LOGIC_NUMBERS.md) にあります。

- `AL`: 純多値方式。`ALpha` の略。信号が最初から最後まで多値電圧で進む
- `IS`: 実用方式。内部は二値符号化で処理し、出力で多値電圧を再生する。命名は自創作「アンオースドロジカ」の `7274IS` と同じ

例:

- `7V34AL04P` / `7V34IS04P`: インバータ（74x04対応）
- `7V34AL00P` / `7V34IS00P`: NMIN（74x00対応）
- `7V34AL02P` / `7V34IS02P`: NMAX（74x02対応）
- `7V34AL900P` / `7V34IS900P`: 表示・入力インターフェース（表示4ch・入力4ch）

補助部品でも別記号は作らず、`AL` / `IS` で統一します。詳細なロジック仕様は、7400/4000シリーズICと同様に後ろのロジック番号で定義します。

ロジック番号は数字だけを使い、先頭のゼロを保持します。同じ機能には同じ番号を使い、定義できない場合は保留します。7400・4000系の対応番号、独自機能の仮予約、欠番と照合結果は[ロジック番号台帳](docs/LOGIC_NUMBERS.md)で管理します。 `900` は表示・入力用です。独自機能の候補は既存ICとの混同を個別に調べます。

## 最初の試作範囲

- 04（インバータ）のAL／IS
- 00（NMIN）のAL／IS
- 02（NMAX）のAL／IS
- 900（表示・入力インターフェース、表示4ch・入力4ch）のAL／IS

## 論理の定義と検証

04・00・02のAL／IS計6型番について、公称定常入力に対する外部論理の期待値は[真理値表CSV](docs/datasheets/truth-table.csv)を正本とします。[型番別データシートの第4章](docs/datasheets/README.md#一覧)は閲覧用の表示、[照合結果](docs/datasheets/logic-check.csv)は検証記録です。

論理演算の照合には、サブモジュール `logic/`（[trit-logic](https://github.com/radiann-kswg/trit-logic)）を参照します。L／M／H は `False`／`None`／`True`（JavaScript では `false`／`null`／`true`）に対応し、04 は `not_`、00（NMIN）は `nand`、02（NMAX）は `nor` と照合します。取得は `git submodule update --init logic` です。

![図8 論理検証用サブモジュール logic/ と値・関数の対応](docs/images/logic_map.png)

## 基板の烙印文字

基板表面の型番には [PenchantManufacture](branding/PenchantManufacture/) の字形を使います。既存8型番の[単色SVG](branding/silkscreen/)を用意しています。例として [7V34AL04P](branding/silkscreen/7V34AL04P.svg) を参照してください。

```sh
git submodule update --init -- branding/PenchantManufacture
```

KiCadの基板エディターでSVGをグラフィックとして `F.SilkS` に取り込み、原寸で字間、1番ピン表示、電源表示との間隔を確認します。烙印は、ラストラステクニカ・インストゥルメントの紋章（[`docs/brand/`](docs/brand/README.md)）と型番を組み合わせます（図14）。紋章の SVG も単色なので、同じ手順で `F.SilkS` に取り込めます。8型番のKiCad骨格には、紋章（DIP14は高さ5 mm、DIP28の900は列の間に高さ4 mm）とPenchantManufactureの型番を塗りのシルクとして取り込みました（[配置](hardware/README.md#シルクの配置)）。部品配置が決まったら大きさと位置を見直します。README の冒頭と資料の表紙には、紋章と社名を並べた[銘板](branding/nameplate/README.md)を使います。

![図14 烙印（紋章と PenchantManufacture の字）](docs/images/brand.png)

**900の型番は左辺に沿って90°回して置きました。** 7V34AL900P・7V34IS900Pは型番が仮の1番・28番パッドに重なっていたため、[配置案](hardware/README.md#シルクの配置)の位置へ移しました。端子・部品配置の決定後に再確認します。

## 位置づけ

7400sCCP等の他自作CPUとの共存は目的としません。3値ICは将来の3値CPUへつながる独立したファミリとして扱います。

## リポジトリ構成

```text
.
├── README.md
├── LICENSE
├── LICENSE-DOCS.md
├── LICENSE-BRANDING.md
├── docs/
│   ├── SPEC.md
│   ├── DESIGN.md
│   └── datasheets/   # 型番ごとのデータシート
├── logic/            # 論理検証用サブモジュール（trit-logic）
├── branding/
│   ├── PenchantManufacture/  # 烙印文字の素材（サブモジュール）
│   └── silkscreen/           # KiCad取込用の単色SVG
└── hardware/         # 型番ごとのKiCad骨格、BOM、04の回路案と簡易モデル
```

## ライセンス

対象ごとにライセンスを分けています。

| 対象 | ライセンス |
|---|---|
| KiCad設計データ、ガーバー、BOM | [MIT License](LICENSE) |
| データシート、組立手順、仕様文書などの文書 | [CC BY 4.0](LICENSE-DOCS.md) |
| 開発時の会話のペルソナ（[`SOUL.md`](SOUL.md)） | [CC BY-NC 4.0](ROLEPLAY-LICENSE.md) |
| PenchantManufactureの字形・組版したSVG | [CC BY 4.0・出典と変更内容](LICENSE-BRANDING.md) |
| ラストラステクニカ・インストゥルメントの紋章・ロゴ（[`docs/brand/`](docs/brand/README.md)）と銘板（[`branding/nameplate/`](branding/nameplate/README.md)） | [CC BY-NC 4.0](LICENSE-BRANDING.md) |

## 無保証

本リポジトリの設計データと文書は現状のまま提供され、動作、性能、特定用途への適合性について保証しません。基板製造、部品実装、電源投入を含む利用は、利用者自身の責任で行ってください。
