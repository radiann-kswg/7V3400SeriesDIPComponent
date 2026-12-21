# 7V3400SeriesDIPComponent

LustrousTechnica 7V34 series: ternary logic ICs as DIP-compatible PCB components (0/5/10 V logic levels, supply voltage under review).

ラストラステクニカ・インストゥルメントの3値論理IC基板 `7V34` 系列です。小さなPCB基板をDIP互換部品として扱い、7400シリーズや4000シリーズのようなロジックICとして使える形を目指します。

4値系は別規格として [7V4400SeriesDIPComponent](https://github.com/radiann-kswg/7V4400SeriesDIPComponent) で、5値系は [7V5400SeriesDIPComponent](https://github.com/radiann-kswg/7V5400SeriesDIPComponent) で展開します。

## 現在の状態

構想・試作設計段階です。AL04・00・02は1.45倍入力段、線形出力フォロワと内部V10を採用し、上側クランプをV10に接続します。[AL04の入力段・負荷・保護](hardware/7V34AL04P/DESIGN.md) と [IS04の出力選択](hardware/7V34IS04P/DESIGN.md) を簡易モデルで比較しています。KiCadは骨格のみで、試作・実測は未実施です。設計目標や解析値は保証値ではありません。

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

図版の電源表記は改訂前のものです。[改訂項目](docs/images/README.md) を参照してください。

![図1 論理レベルと判定しきい値（IS のしきい値は参考計算、VDD は再検討中）](docs/images/levels.png)

詳細は [docs/SPEC.md](docs/SPEC.md)、試作設計の方式と決定事項は [docs/DESIGN.md](docs/DESIGN.md)、型番ごとのデータシートは [docs/datasheets/README.md](docs/datasheets/README.md)、KiCadプロジェクトの骨格は [hardware/README.md](hardware/README.md) を参照してください。

## 型番体系

型番は `7V34` ＋ 実装方式記号 ＋ ロジック番号 ＋ `P` です。DIPの本数は74x00シリーズと同様に型番から省略し、ピン数はデータシートとピン配置図で明示します。

![図7 型番の読み方と番号枠](docs/images/part_number.png)

- `AL`: 純多値方式。`ALpha` の略。信号が最初から最後まで多値電圧で進む
- `IS`: 実用方式。内部は二値符号化で処理し、出力で多値電圧を再生する。命名は自創作「アンオースドロジカ」の `7274IS` と同じ

例:

- `7V34AL04P` / `7V34IS04P`: インバータ（74x04対応）
- `7V34AL00P` / `7V34IS00P`: NMIN（74x00対応）
- `7V34AL02P` / `7V34IS02P`: NMAX（74x02対応）
- `7V34AL900P` / `7V34IS900P`: 表示・入力インターフェース（表示4ch・入力4ch）

補助部品でも別記号は作らず、`AL` / `IS` で統一します。詳細なロジック仕様は、7400/4000シリーズICと同様に後ろのロジック番号で定義します。

ラストラステクニカ独自機能の番号枠として、900の倍数を起点とする番号帯を採用します。7400/4000シリーズに対応する機能は対応ロジック番号を使い、次の枠は独自機能のために使います。各枠内の個別番号の割り当ては、`900` 以外は未決です。

| 番号枠 | 用途 |
|---|---|
| 900番台 | 表示・入力インターフェースなど補助・入出力系。`900` は表示・入力インターフェースに割り当て済み |
| 1800番台 | 基準電源、クロック生成、保護・監視など電源・アナログ補助系 |
| 2700番台 | レベル変換、通信、外部インターフェース系 |
| 3600番台 | メモリ、レジスタファイル、ストレージ系 |
| 5M00番台 | 乗算・除算など拡張演算系。4500番台は既存の4000シリーズICとロジック番号が重複するため使わず、例外的に5M00あたりで代用する。例: `7V34AL5M00P` / `7V34IS5M00P` |
| 5400番台 | カウンタ、シフトレジスタ、順序制御系 |
| 6300番台 | バス、MMIO、システム制御系 |
| 7200番台 | CPU級・システム級の機能。7274オートマトンや7400シリーズへの目配せも置ける |

4500番台を避けて `5M00` 番台で代用するのは、4000シリーズ系CMOSと重複するためです。ロジック番号の新規割り当てでは、既存DIP IC番号との混同を恒常的にレビューします。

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

KiCadの基板エディターでSVGをグラフィックとして `F.SilkS` に取り込み、原寸で字間、1番ピン表示、電源表示との間隔を確認します。紋章は意匠が決まるまで予約欄を残します。

**900は配置の見直しが必要です。** 7V34AL900P・7V34IS900Pの仮の1番・28番パッドが現在の型番位置に重なります。[基板ごとの注意点と配置案](hardware/README.md#シルクの配置) を参照してください。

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
| 独自の紋章・ロゴ | [CC BY-NC](LICENSE-BRANDING.md)（版は公開前に確定） |

## 無保証

本リポジトリの設計データと文書は現状のまま提供され、動作、性能、特定用途への適合性について保証しません。基板製造、部品実装、電源投入を含む利用は、利用者自身の責任で行ってください。
