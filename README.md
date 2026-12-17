# 7V3400SeriesDIPComponent

LustrousTechnica 7V34 series: ternary logic ICs as DIP-compatible PCB components (12V, 0/5/10V levels).

ラストラステクニカ・インストゥルメントの3値論理IC基板 `7V34` 系列です。小さなPCB基板をDIP互換部品として扱い、7400シリーズや4000シリーズのようなロジックICとして使える形を目指します。

4値系は別規格として、[7V4400SeriesDIPComponent](https://github.com/radiann-kswg/7V4400SeriesDIPComponent) で展開します。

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

詳細は [docs/SPEC.md](docs/SPEC.md)、試作設計の方式と決定事項は [docs/DESIGN.md](docs/DESIGN.md)、型番ごとのデータシートは [docs/datasheets/README.md](docs/datasheets/README.md) を参照してください。

## 型番体系

型番は `7V34` ＋ 実装方式記号 ＋ ロジック番号 ＋ `P` です。DIPの本数は74x00シリーズと同様に型番から省略し、ピン数はデータシートとピン配置図で明示します。

- `AL`: 純多値方式。`ALpha` の略。信号が最初から最後まで多値電圧で進む
- `IS`: 実用方式。内部は二値符号化で処理し、出力で多値電圧を再生する。命名は自創作「アンオースドロジカ」の汎用素子と同じ

例:

- `7V34AL04P` / `7V34IS04P`: インバータ（74x04対応）
- `7V34AL00P` / `7V34IS00P`: NMIN（74x00対応）
- `7V34AL02P` / `7V34IS02P`: NMAX（74x02対応）

## 最初の試作範囲

- 04（インバータ）のAL／IS
- 00（NMIN）のAL／IS
- 02（NMAX）のAL／IS
- 表示用インターフェース

## 位置づけ

7400sCCP等の他自作CPUとの共存は目的としません。3値ICは将来の3値CPUへつながる独立したファミリとして扱います。

## リポジトリ構成（予定）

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
├── hardware/         # 型番ごとのKiCadプロジェクト、ガーバー、BOM、組立手順
├── symbols/          # KiCad用シンボル
└── footprints/       # KiCad用フットプリント
```

## ライセンス

対象ごとにライセンスを分けています。

| 対象 | ライセンス |
|---|---|
| KiCad設計データ、ガーバー、BOM | [MIT License](LICENSE) |
| データシート、組立手順、仕様文書などの文書 | [CC BY 4.0](LICENSE-DOCS.md) |
| 烙印（ロゴ・刻印デザイン） | [CC BY-NC](LICENSE-BRANDING.md)（版は烙印デザインの公開前に確定） |

## 無保証

本リポジトリの設計データと文書は現状のまま提供され、動作、性能、特定用途への適合性について保証しません。基板製造、部品実装、電源投入を含む利用は、利用者自身の責任で行ってください。
