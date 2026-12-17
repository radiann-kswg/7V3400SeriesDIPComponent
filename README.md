# 7V3400SeriesDIPComponent

LustrousTechnica 7V34 series: ternary logic ICs as DIP-compatible PCB components (12V, 0/5/10V levels).

ラストラステクニカ・インストゥルメントの3値論理IC基板 `7V34` 系列です。小さなPCB基板をDIP互換部品として扱い、7400シリーズや4000シリーズのようなロジックICとして使える形を目指します。

4値系は別規格として [7V4400SeriesDIPComponent](https://github.com/radiann-kswg/7V4400SeriesDIPComponent) で、5値系は [7V5400SeriesDIPComponent](https://github.com/radiann-kswg/7V5400SeriesDIPComponent) で展開します。

## 現在の状態

構想・試作設計段階です。基板設計、試作、実測はまだ行われていません。本リポジトリに記載する電気的数値は設計目標であり、実測値や保証値ではありません。

## 電気的仕様の目標

| 項目 | 目標 |
|---|---|
| 電源 | 12V単電源（動作範囲の目標: 10.8〜13.2V） |
| 論理レベル | 0V / 5V / 10V |
| 入力しきい値 | 2.5V / 7.5V |
| 出力レベル誤差 | 定格負荷時 ±0.25V以内 |
| ノイズマージン | 約2.25V |
| 基板形状 | 列間隔7.62mm、2.54mmピッチ、長さはDIP28相当まで |
| 電源ピン | 右上 |
| GNDピン | 左下 |

![図1 論理レベルと判定しきい値](docs/images/levels.png)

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

論理の定義は、サブモジュール `logic/`（[trit-logic](https://github.com/radiann-kswg/trit-logic)）を参照します。L／M／H は `False`／`None`／`True`（JavaScript では `false`／`null`／`true`）に対応し、04 は `not_`、00（NMIN）は `nand`、02（NMAX）は `nor` と照合します。取得は `git submodule update --init logic` です。

![図8 論理検証用サブモジュール logic/ と値・関数の対応](docs/images/logic_map.png)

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
└── hardware/         # 型番ごとのKiCadプロジェクト骨格、BOM（回路は未設計）
```

## ライセンス

対象ごとにライセンスを分けています。

| 対象 | ライセンス |
|---|---|
| KiCad設計データ、ガーバー、BOM | [MIT License](LICENSE) |
| データシート、組立手順、仕様文書などの文書 | [CC BY 4.0](LICENSE-DOCS.md) |
| 開発時の会話のペルソナ（[`SOUL.md`](SOUL.md)） | [CC BY-NC 4.0](ROLEPLAY-LICENSE.md) |
| 烙印（ロゴ・刻印デザイン） | [CC BY-NC](LICENSE-BRANDING.md)（版は烙印デザインの公開前に確定） |

## 無保証

本リポジトリの設計データと文書は現状のまま提供され、動作、性能、特定用途への適合性について保証しません。基板製造、部品実装、電源投入を含む利用は、利用者自身の責任で行ってください。
