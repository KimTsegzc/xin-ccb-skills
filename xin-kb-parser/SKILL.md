---
name: xin-kb-parser
version: 2
description: 知识库文档解析(多格式)
changelog: 全量同步安装器与技能资源
descriptionFull: 把 docx/ofd/pdf/md/txt 转成可读文本的方法（kb.ps1 用法、格式原理、编码与引擎注意事项）。需要读取知识库文档内容、查看文档规模、按行读取时使用本技能。
whenToUse: 需要把知识库里的 Word/OFD/PDF/文本文件转成可读文本、查看文档规模、按行分段读取内容时使用；检索定位与作答由 xin-kb-search 负责，两者配合。
---

# 知识库文档解析（xin-kb-parser）

## 定位

- 本技能负责**解析层**：把文档变成可读文本。
- 检索定位、基于原文作答由 `xin-kb-search` 负责；回答业务问题通常是 `xin-kb-search` 检索 → `xin-kb-parser` 精读。
- 脚本：`C:\Users\CCB\.dsh\knowledge-base\kb.ps1`（简写 `$kb`）。

## 支持格式与解析原理

| 格式 | 原理 | 依赖 |
|---|---|---|
| `.docx` | zip+XML，读 `word/document.xml`，标签转行（表格单元格分行） | 无 |
| `.ofd`（国标公文） | zip+XML，提取 `TextCode`，按页码排序 | 无 |
| `.md` / `.txt` | 纯文本，自动识别 UTF-8 / GBK | 无 |
| `.pdf` | 优先内嵌 `bin\pdftotext.exe`，其次 Word/WPS COM（20 秒超时保护） | 内嵌引擎或 Office |
| `.doc`（旧版） | Word/WPS COM（20 秒超时保护） | Office |

## 用法（pwsh 中执行）

| 需求 | 命令 |
|---|---|
| 列出知识库文档 | `& "$kb" -List` |
| 看规模（行数/字符/估算 token，不输出内容） | `& "$kb" -Info "文件.docx"` |
| 分段读（默认前 200 行） | `& "$kb" -Read "文件.docx"` |
| 从第 N 行读 M 行 | `& "$kb" -Read "文件.docx" -From N -Count M` |
| 整篇读取（仅限小文档） | `& "$kb" -Read "文件.docx" -All` |

## 关键注意

- **`.docx`/`.ofd` 是 zip 二进制，不能直接 read**，必须走 kb.ps1。
- **PDF 出现乱码符号**（如 ‰、†、¿、˘）：说明 PDF 用了 Adobe-GB1 中文字体编码，缺 CMap 中文支持包。修复：把 `xpdf-chinese-simplified` 解压后的 `chinese-simplified` 文件夹放到 `kb.ps1` 同级的 `bin\xpdf-data\` 下，kb.ps1 会自动生成配置使用。
- **PDF 提取使用 raw 流顺序模式**：可避开水印/旋转字符导致的穿插乱序；行号即内容流顺序，与 -Search 输出一致。个别 PDF 正文后可能带水印字符行（如"CFP金财研究院"逐字），属正常现象，非正文内容。
- `.md/.txt` 自动识别编码，无需指定；GBK 老文本也正常。
- 只读沙箱下 kb.ps1 自动回退 bsdtar 解包，无需额外权限。
- PDF/.doc 无引擎时，kb.ps1 会给出指引：用 WPS/Word 另存为 .docx/.ofd。
