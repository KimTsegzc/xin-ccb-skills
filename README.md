# xin-ccb-skills

政企离线 DSH 技能生态（`xin-` 前缀家族）的源码仓库。每个技能一个顶层目录，含 `SKILL.md`（frontmatter `name/version/description/changelog`）+ 附件；`retired/` 存放已退役技能（历史归档）。

## 技能清单

### 活跃技能

| 技能 | 版本 | 简介 |
|---|---|---|
| `xin-rag-search` | 1 | RAG-MCP 两段式检索作答（search 粗定位 + read_range 精读） |
| `xin-kb-parser` | 2 | 知识库文档解析（多格式） |
| `xin-kb-runtime` | 2 | 知识库运行库（引擎 + 文档） |
| `xin-mami-nvwa` | 15 | 技能创作与运维总规范 |
| `xin-html-style-box` | 1 | 政企离线 HTML 版式箱 |

### 已退役技能（`retired/`）

| 技能 | 版本 | 退役说明 |
|---|---|---|
| `xin-kb-search` | 2 | 由 `xin-rag-search` 取代（本地 kb.ps1 脚本 → RAG-MCP 两段式） |

## 目录结构

```
xin-ccb-skills/
├── README.md                    # 本说明
├── xin-rag-search/              # 活跃：RAG-MCP 两段式检索（含安装器）
│   ├── SKILL.md
│   ├── install.ps1 / 安装.bat / 安装说明.txt
│   └── 示例问题.html
├── xin-kb-parser/               # 活跃：文档解析
├── xin-kb-runtime/              # 活跃：运行库（引擎+文档）
├── xin-mami-nvwa/               # 活跃：技能创作与运维规范
├── xin-html-style-box/          # 活跃：HTML 版式箱
└── retired/                     # 已退役归档
    └── xin-kb-search/
```

## 安装

- 单个技能：进入技能目录，双击 `安装.bat`（或 `powershell -ExecutionPolicy Bypass -File install.ps1`）。
- 批量：用 `xin-mami-nvwa` 的 `super_install` 扫描 `skills-zip` 批量安装/更新。
- 安装目标：`<DSH 主目录>\skills\<技能名>\SKILL.md`；运行库装到 `<DSH 主目录>\knowledge-base\`。

## 约定（见 xin-mami-nvwa）

- 命名：kebab-case + `xin-` 前缀；frontmatter `name` 与目录名一致；`version` 以 frontmatter 为准。
- 零外网、系统字体、PS 5.1 兼容、install.ps1 UTF-8 BOM、zip 用 .NET ZipFile。
