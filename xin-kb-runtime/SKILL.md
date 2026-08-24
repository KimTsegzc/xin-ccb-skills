---
name: xin-kb-runtime
version: 2
description: 知识库运行库(引擎+文档)
changelog: 新增技能目录可见入口
descriptionFull: 知识库运行环境：kb.ps1（文档解析/检索脚本）+ 内嵌 pdftotext 引擎与中文 CMap + 内置文档（如《广州十五五规划.pdf》）。装到 <DSH主目录>\knowledge-base\；本技能条目是目录可见说明（非技能本体），方便确认运行库已安装。
whenToUse: 需要确认知识库运行库是否已安装、查看内置引擎与文档情况时使用；配合 xin-kb-parser / xin-kb-search 使用。
---

# 知识库运行库（xin-kb-runtime）

> 本条目为**目录可见说明**：运行库本体装在 `<DSH主目录>\knowledge-base\`（kb.ps1 + bin\ 引擎 + 内置文档），不是技能。

## 已安装内容

- `kb.ps1`：文档解析/检索脚本（-List / -Info / -Read / -Search）。
- `bin\pdftotext.exe`：内嵌 PDF 引擎（4.06）+ `xpdf-data\chinese-simplified\` 中文 CMap。
- 内置文档：如《广州十五五规划.pdf》（装包即自带）。
- 版本号见本条目 frontmatter `version:`（与 zip 包名一致）。

## 验证方式

```powershell
& "C:\Users\CCB\.dsh\knowledge-base\kb.ps1" -List
```

## 依赖技能

- `xin-kb-parser`：把 docx/ofd/pdf/md/txt 转成可读文本。
- `xin-kb-search`：检索定位 + 基于原文作答（含开箱示例问题页）。

## 维护

- 升级/补装：把新版 `xin-kb-runtime-v*.zip` 放进 skills-zip 后跑 `super_install`（自动检测缺文件补装）。
- 卸载：删除 `<DSH主目录>\knowledge-base\`（业务文档先备份）。
