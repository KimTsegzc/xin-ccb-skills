---
name: xin-html-style-box
version: 1
description: 政企离线HTML版式箱
changelog: 初版:内联CSS填空模板
descriptionFull: 藏青外框+白色纸张+蓝色小节标题+楷体小标题+Word细边框表格+红色数字强调+楷体图注/来源。内联 CSS、零外部依赖、可打印。生成 HTML 报告时套用，内容自定。
whenToUse: 需要生成或重排 HTML 报告（银行周报/月报、经营分析、制度汇报、公文展示等）时使用；离线政企环境，禁止 CDN/外链/框架；本技能只套版式，内容由调用方提供。
---

# HTML 版式箱（xin-html-style-box）—— 政企离线环境专用

> **只约束版式与视觉风格，不约束任何内容。**
> 本技能是**单文件自包含**：完整 CSS 与骨架模板已内联在本文档中。生成时**复制下方模板 → 替换 ⬇占位符⬇ → 另存为 .html** 即可，无需读取任何外部文件、无需联网。

## 为什么快（生成提速要点）

- **单文件**：CSS 与模板全部内联，模型一次加载本技能即可直接产出，不再逐个读取 css / skeleton / guide 参考文件（旧版慢的根源）。
- **填空式模板**：占位符标出替换处，其余原样保留，零样式决策、零重写。
- **零外部依赖**：无 CDN、无外链字体/图片、无图表库、无 JS——离线双击即开，打印即用。

## 政企环境红线（必须遵守）

1. **禁止联网**：不用任何 CDN（Bootstrap/jQuery/字体/图标 CDN 一律禁止）、不引外链图片、不加载远程字体；生成后全文不应出现 `http://`/`https://` 外链。
2. **字体只用系统字体**：微软雅黑 / 黑体 / 楷体 / 宋体；**禁止 `@font-face` 远程字体**（信创/内网机器可能没有且无法下载）。
3. **浏览器兼容**：目标可能是 IE11 / 老版 Edge / 360 安全浏览器 / 信创浏览器（奇安信、红莲花等）。不用 `:has()` 等新选择器，不用 ES6+ JS；本项目 CSS 已按兼容写法编写，勿自行添加新特性。
4. **不依赖 JavaScript**：纯 HTML+CSS 呈现；如确需 JS，必须内联且 ≤ES5。
5. **打印优先**：报告常需纸质报送，模板已带 `@media print`（去阴影、保留底色），生成后用打印预览核对。
6. **文件规范**：保存为 **UTF-8 编码** 的 `.html`，文件名建议含日期（如 `2026年直营周报_0814.html`）。
7. **数据安全**：内部数据先脱敏再入模板；页脚默认"仅供内部参考"，不要外传。

## 设计令牌（必须遵守，勿自造配色/字体）

| 令牌 | 值 | 用途 |
|---|---|---|
| 藏青 `--navy` | `#244171` | 外框/报头底、强调、图表主色 |
| 深藏青 `--navy-deep` | `#1a3056` | 外框渐变深端 |
| 小节蓝 `--section-blue` | `#538dd5` | 小节标题 |
| 强调红 `--red` | `#f01818` | 关键/对比数字 |
| 页面底 `--page-bg` | `#e7ebf1` | 纸张外页面底色 |
| 细边框 `--border` | `#a6a6a6` | 表格边框 |
| 正文 | 微软雅黑 13px 行高 1.8 两端对齐 | — |
| 小节标题 | 黑体加粗、蓝色 | — |
| 小标题/图注/来源 | 楷体 | — |

图表色板（低饱和沉稳）：`#244171` 藏青 · `#8fa3bf` 钢蓝 · `#d9922f` 琥珀 · `#2f8f6b` 墨绿 · `#7d5bb6` 紫罗兰 · 网格 `#e2e8f0`。

## 版式结构（快速核对，模板已实现）

1. `body` 浅灰底 `#e7ebf1` + 居中 `.report` 藏青渐变外框（无圆角、有投影、底部藏青页脚条）。
2. `.report-head`：白字居中标题、`letter-spacing:12px` 加宽字距；第二行日期/口径信息，`｜` 分隔。
3. `.paper` 白色纸张承载正文。
4. `.section` 小节标题（一、二、…）：蓝、黑体、加粗、底部 2px 蓝线。
5. `.subhead` 小标题（（1）（2）…）：楷体加粗、藏青。
6. `.body-copy` 正文：雅黑 13px、行高 1.8、两端对齐；`<strong>` 藏青，重点数字 `<span class="red">`。
7. `.tbl` 表格：全细边框 `1px solid #a6a6a6`、居中、表头浅蓝灰加粗；KPI 表加 `class="kpi"`（藏青底白字表头）；重点行加 `class="gz-row"`（浅蓝底+首列藏青竖条）。
8. 图表：白色卡片 + **内联 SVG**（禁止外链图）；图下楷体灰字图注（图1：…）；两列网格 `.charts`，通栏加 `wide`。
9. 节末楷体灰字 `.source`：「数据来源：…」。
10. 响应式 ≤900px 单列；打印去阴影、报头/表头底色保留。

## 填空式模板（复制整段 → 替换 ⬇…⬇ → 另存为 .html）

```html
<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>⬇报告标题｜报告期⬇</title>
<style>
/* ===== 版式箱内联 CSS（原样保留，勿删）===== */
* { box-sizing: border-box; margin: 0; padding: 0; }
html, body { min-height: 100%; }
body { background: #e7ebf1; color: #22304a; font-family: "Microsoft YaHei", "微软雅黑", Arial, sans-serif; }
.report { max-width: 1120px; margin: 26px auto; background: linear-gradient(180deg, #2e5288 0%, #244171 46%, #1a3056 100%); box-shadow: 0 12px 34px rgba(21,37,63,.2); padding-bottom: 30px; }
.report-head { padding: 30px 24px 20px; text-align: center; }
.report-head h1 { color: #fff; font-size: 27px; font-weight: 700; letter-spacing: 12px; text-indent: 12px; }
.header-date { color: #dbe6f5; margin-top: 12px; font-size: 13px; display: flex; justify-content: center; gap: 8px 22px; flex-wrap: wrap; }
.header-date .sep { opacity: .55; }
.paper { background: #fff; margin: 0 28px; padding: 34px 42px 38px; box-shadow: 0 8px 24px rgba(0,0,0,.22); }
.section { color: #538dd5; font-family: SimHei, "黑体", "Microsoft YaHei", sans-serif; font-size: 17.5px; font-weight: 700; line-height: 1.2; margin: 28px 0 8px; padding-bottom: 7px; border-bottom: 2px solid #538dd5; }
section:first-of-type .section { margin-top: 0; }
.subhead { font-family: KaiTi, "楷体", "STKaiti", serif; font-size: 14.5px; font-weight: 700; color: #244171; margin: 14px 0 3px; }
.body-copy { font-size: 13px; line-height: 1.8; text-align: justify; text-justify: inter-ideograph; margin: 3px 0 6px; overflow-wrap: break-word; }
.body-copy strong { color: #244171; }
.red { color: #f01818; font-weight: 700; }
.tbl { width: 100%; border-collapse: collapse; font-size: 12.5px; margin: 10px 0 4px; }
.tbl th, .tbl td { border: 1px solid #a6a6a6; padding: 5px 8px; text-align: center; vertical-align: middle; }
.tbl th { background: #eef3f9; font-weight: 700; }
.tbl td { font-variant-numeric: tabular-nums; }
.tbl td.l { text-align: left; }
.tbl .gz-row { background: #f4f8fd; }
.tbl .gz-row td:first-child { box-shadow: inset 3px 0 0 #244171; }
.tbl.kpi th { background: #244171; color: #fff; border-color: #244171; }
.charts { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin: 12px 0 4px; }
.charts.wide { grid-template-columns: 1fr; }
.chart { background: #fbfcfe; border: 1px solid #e0e7f0; padding: 10px 12px 8px; }
.chart-title { text-align: center; font-size: 12.5px; color: #33445e; font-weight: 700; margin-bottom: 4px; }
.chart figcaption { text-align: center; font-family: KaiTi, "楷体", serif; font-size: 12px; color: #5a6a80; margin-top: 6px; }
.chart svg { width: 100%; height: auto; display: block; }
.legend { display: flex; flex-wrap: wrap; gap: 16px; font-size: 12px; color: #3a4a63; margin: 6px 0 0; }
.legend i { display: inline-block; width: 11px; height: 11px; border-radius: 2px; margin-right: 5px; vertical-align: -1px; }
.source { font-family: KaiTi, "楷体", "STKaiti", serif; font-size: 12.5px; color: #5a6a80; margin-top: 8px; }
.notes { font-size: 12.5px; color: #5a6a80; margin: 4px 0 0 18px; }
.notes li { margin: 5px 0; }
.footer { text-align: center; color: #b9c8de; font-size: 12px; margin-top: 18px; letter-spacing: 1px; }
@media (max-width: 900px) { .report { margin: 0; } .paper { margin: 0 10px; padding: 22px 14px 26px; } .charts { grid-template-columns: 1fr; } }
@media print { @page { margin: 12mm; } body { background: #fff; } .report { max-width: none; margin: 0; box-shadow: none; background: #fff; padding-bottom: 0; } .report-head { background: #244171; -webkit-print-color-adjust: exact; print-color-adjust: exact; } .paper { margin: 0; box-shadow: none; } .tbl.kpi th, .tbl .gz-row { -webkit-print-color-adjust: exact; print-color-adjust: exact; } }
</style>
</head>
<body>
<main class="report" aria-label="⬇报告标题⬇">
  <header class="report-head">
    <h1>⬇报 告 标 题（字间可留空格加宽）⬇</h1>
    <div class="header-date">
      <span>报告期：⬇2026/8/14⬇</span><span class="sep">|</span>
      <span>⬇对比期/口径⬇</span><span class="sep">|</span>
      <span>数据源：⬇…⬇</span>
    </div>
  </header>
  <div class="paper">
    <section>
      <h2 class="section">一、⬇小节名⬇</h2>
      <div class="subhead">（1）⬇小标题⬇：</div>
      <p class="body-copy">⬇正文；重点数字用 <span class="red">红色加粗</span>，强调词用 <strong>藏青</strong>。⬇</p>
      <p class="source">数据来源：⬇…⬇</p>
    </section>
    <section>
      <h2 class="section">二、⬇小节名⬇</h2>
      <table class="tbl kpi">
        <thead><tr><th style="text-align:left">⬇指标⬇</th><th>⬇本期⬇</th><th>⬇新增⬇</th><th>⬇占比⬇</th></tr></thead>
        <tbody><tr><td class="l">⬇…⬇</td><td>⬇…⬇</td><td>⬇…⬇</td><td>⬇…⬇</td></tr></tbody>
      </table>
      <div class="charts">
        <figure class="chart">
          <div class="chart-title">⬇图题⬇</div>
          <svg viewBox="0 0 620 280" xmlns="http://www.w3.org/2000/svg" font-family="inherit">
            <rect x="60" y="120" width="70" height="120" rx="2" fill="#244171"/>
            <text x="95" y="112" font-size="11.5" font-weight="700" fill="#244171" text-anchor="middle">⬇值⬇</text>
            <text x="95" y="262" font-size="12.5" fill="#33445e" text-anchor="middle">⬇类别⬇</text>
          </svg>
          <figcaption>图1：⬇图注⬇</figcaption>
        </figure>
      </div>
      <p class="source">数据来源：⬇…⬇</p>
    </section>
    <section>
      <h2 class="section">附、数据口径说明</h2>
      <ul class="notes"><li>⬇说明一⬇</li><li>⬇说明二⬇</li></ul>
    </section>
  </div>
  <div class="footer">⬇单位名⬇ · 仅供内部参考</div>
</main>
</body>
</html>
```

## 表格 / 图表快速片段

- **细边框表**：`<table class="tbl"><thead><tr><th>…</th></tr></thead><tbody><tr><td>…</td></tr></tbody></table>`；KPI 表加 `class="kpi"`；重点行 `<tr class="gz-row">`；左对齐列 `<td class="l">`。
- **图表**：一个 `<figure class="chart">` 装一张内联 SVG（`fill` 用色板：主色 `#244171`、钢蓝 `#8fa3bf`、琥珀 `#d9922f`、墨绿 `#2f8f6b`、紫罗兰 `#7d5bb6`）；两张并排放 `<div class="charts">`，通栏加 `class="wide"`；图下必带 `<figcaption>图N：…</figcaption>`。

## 自查清单（生成后逐项核对）

- [ ] 全文无 `http://` / `https://` 外链（无 CDN、无远程字体/图片）
- [ ] 无 `<script>` 或为内联 ES5
- [ ] 字体只用系统字体（微软雅黑/黑体/楷体/宋体）
- [ ] 报头白字居中、字距加宽；小节标题蓝色黑体、小标题楷体
- [ ] 表格全部细边框、表头加粗（KPI 表藏青表头）
- [ ] 重点数字红色加粗、节末有楷体"数据来源"
- [ ] 图表为内联 SVG、图下有楷体图注
- [ ] 文件 UTF-8 保存；打印预览（Ctrl+P）底色保留、无阴影

## 边界（不做）

- 不改写内容、指标口径、文案（那是调用方的职责）。
- 不引入任何框架 / 库 / CDN / 远程资源。
- 不做像素级固定画布；默认响应式 + 打印方案。
