# Edit Screen Tutorial Video Skill

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

一个面向 Codex 的录屏教程剪辑 Skill：把录屏和口播整理成节奏清晰、字幕易读、隐私安全的教程视频。

它不是固定的一键剪辑器，而是一套可重复执行的制作规范。Codex 会根据具体素材建立口播主导的时间线，使用 FFmpeg、Whisper 和 Remotion 完成代理素材、转写、调速、定格、字幕、章节标签、信息卡、动态磨砂打码和最终质检。

## 核心能力

- 以口播为主时钟，解决“操作画面远快于讲解”的问题
- 将等待、点击、结果页分别处理为加速、减速或定格
- 使用 Whisper/MLX Whisper 生成带时间戳的转写稿
- 生成清晰的中文字幕、双语章节标签和信息卡
- 对邮箱、地址、礼品码、余额等信息做局部磨砂打码
- 页面滚动时，通过关键帧让遮罩跟随敏感信息
- 先生成 20–40 秒样片，确认风格后再制作完整版
- 对最终 MP4 做完整解码、音量检测和等间隔抽帧检查

## 工作流程

```mermaid
flowchart LR
  A[整理素材] --> B[媒体体检]
  B --> C[口播转写]
  C --> D[定位关键操作]
  D --> E[口播主导时间线]
  E --> F[字幕与隐私打码]
  F --> G[短样片确认]
  G --> H[完整渲染]
  H --> I[解码与抽帧质检]
```

## 安装

### 让 Codex 安装

在 Codex 中发送：

```text
请安装这个 Skill：
https://github.com/wannyyunt2025-cpu/edit-screen-tutorial-video-skill/tree/main/skill/edit-screen-tutorial-video
```

### 手动安装

```bash
git clone https://github.com/wannyyunt2025-cpu/edit-screen-tutorial-video-skill.git
mkdir -p ~/.codex/skills
cp -R edit-screen-tutorial-video-skill/skill/edit-screen-tutorial-video ~/.codex/skills/
```

重新打开 Codex 后即可在新任务中调用。

## 调用示例

```text
使用 $edit-screen-tutorial-video，
把工作文件夹里的录屏和口播剪成一条 16:9 中文教程视频。
先输出 30 秒样片；确认后再制作完整版。
邮箱、地址、兑换码和余额使用小范围磨砂打码。
```

也可以直接描述需求，Codex 会在匹配到录屏教程剪辑任务时自动加载该 Skill。

## 环境要求

| 工具 | 用途 | 是否必需 |
|---|---|---|
| FFmpeg / FFprobe | 素材检测、代理、抽帧、音量和解码检查 | 是 |
| Node.js + pnpm | 运行 Remotion 工程 | 是 |
| Remotion 4 | 时间线、字幕、卡片和磨砂遮罩 | 是 |
| Whisper | 口播转写 | 推荐 |
| MLX Whisper | Apple Silicon Mac 上的本地快速转写 | 可选 |

在 M 系列 Mac 上可使用：

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install mlx-whisper
```

## 自带脚本

| 脚本 | 作用 |
|---|---|
| `inspect-media.sh` | 查看媒体规格和流信息 |
| `make-proxy.sh` | 生成统一尺寸和帧率的代理视频 |
| `normalize-narration.sh` | 清理并标准化口播音量 |
| `transcribe-narration.sh` | 使用 MLX Whisper 输出 JSON/SRT 等格式 |
| `extract-review-frames.sh` | 抽帧并生成联系表 |
| `verify-render.sh` | 完整解码、音量检测和成片抽帧 |

脚本负责可重复的机械步骤，真正的剪辑决策仍由 Skill 中的时间线、视觉和隐私规范控制。

## 隐私设计

默认隐藏姓名、邮箱、头像、账户标识、账单地址、礼品码、订单号、完整余额和无关通知。

遮罩使用局部视频复制、模糊和低透明度中性色覆盖，而不是大块纯黑矩形。只要页面发生滚动或窗口移动，就必须把打码视为一段动画，并检查敏感信息出现前后及每个移动关键点。

## 仓库结构

```text
.
├── README.md
├── LICENSE
├── tools/validate_skill.py
└── skill/
    └── edit-screen-tutorial-video/
        ├── SKILL.md
        ├── agents/openai.yaml
        ├── scripts/
        ├── references/
        └── assets/remotion-template/
```

仓库不包含任何原始录屏、口播、账户截图、转写结果、模型缓存或成片文件。

## 本地校验

```bash
python3 tools/validate_skill.py
find skill/edit-screen-tutorial-video/scripts -name '*.sh' -exec bash -n {} \;
```

## English

This repository packages a Codex skill for narration-synced screen tutorial editing. It combines FFmpeg, Whisper, and Remotion with sample-first review, readable captions, dynamic privacy-safe frosted masks, and end-to-end render QA.

## License

[MIT](LICENSE)
