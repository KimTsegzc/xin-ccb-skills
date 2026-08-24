---
name: xin-rag-search
version: 1
description: RAG-MCP两段式检索作答
changelog: 两段式检索精读
descriptionFull: 通过 RAG-MCP 工具做两段式检索（search 粗定位 + read_range 精读原文），基于原文回答并标注出处（文件+页码+行号）。回答涉及业务规则、考核办法、制度、公文口径的问题时使用。
whenToUse: 需要从知识库查找业务规则、考核办法、制度、公文、产品资料并基于原文回答时使用；先 search 粗定位再 read_range 精读原文，禁止凭记忆编造；文档格式解析/乱码由 xin-kb-parser 负责。
---

# RAG-MCP 两段式检索与作答（xin-rag-search）

## 定位

- 本技能负责**查询层**：通过 RAG-MCP 工具做**两段式检索**（粗定位 + 精读），并基于原文作答。
- 文档格式解析/乱码处理由 `xin-kb-parser` 负责；文档入库由知识库插件/运行库负责（MinIO → 解析 → Chroma + 全文索引）。
- 数据链路：`MinIO → 解析层 → Chroma(向量片段) + fulltext.sqlite3(全文索引) → FastMCP 工具 → agent`。

## 为什么必须两段式（硬道理）

- 向量库里只有**片段**，`search` 只能粗定位（哪份文档、哪几页相关），回答不了"原文怎么写、上下文是什么"。
- 表格/跨页内容被切碎后语义断裂：**指标名与数值分属不同片段**（例：GDP 指标名在第 17 页 42–52 行、数值"5.0 左右"在第 17 页 94–104 行）。只看片段极易张冠李戴。
- 因此：`search` 命中后**必须** `read_range` 回原文精读，绝不只凭片段作答。

## MCP 工具清单（4 个）

工具名形如 `mcp__<server>__<tool>`，本环境 server 名为 `chroma`：

| 工具 | 参数 | 阶段 |
|---|---|---|
| `mcp__chroma__search` | `query: str`, `top_k: int = 6` | ① 粗定位：返回片段 + 出处（文件/页码/行号） |
| `mcp__chroma__read_range` | `source: str`, `page: int`, `line_start: int = 1`, `line_end: int = -1`, `context: int = 0` | ② 精读：按 来源+页+行区间 读原文（带行号） |
| `mcp__chroma__ingest_file` | `path: str`, `source_name: str = ""` | 入库（分块 + 建全文索引） |
| `mcp__chroma__list_sources` | — | 来源清单（页数/片段数/解析工具） |

## 标准流程（必须遵守）

1. **粗定位**：`search("关键词", top_k=6)` → 得到命中片段的 `source` + `page` + `line_start` + `line_end`。
2. **精读**：对命中片段逐个 `read_range(source, page, line_start, line_end, context=2~5)` → 读原文及上下文（带行号）。
3. **作答**：基于精读到的原文回答，**标注出处**（文件 + 页码 + 行号）。
4. **命中过多/不准**：缩小关键词或精确 query（如加引号短语、限定专有名词）；多个命中指向不同页时，逐个 `read_range` 精读，不要混读。

## 上下文安全（硬性规则，违反会压爆上下文）

- `read_range` **按需读**：指定 `page` + `line` 区间，`context` 建议 2~5（看上下文够用即可），**禁止**无限放大 context 或整篇整页灌入。
- `search` 默认 `top_k=6` 已够定位，不要盲目调大 top_k 拉一堆片段。
- 大文档 = `search` 定位页码 + `read_range` 分段精读，**绝不一次性读全文**。

## 作答纪律

- **原文是唯一事实来源**：制度/考核/业务口径类问题不得凭记忆或推断作答。
- 引用格式："依据《文件.pdf》第 N 页第 X–Y 行"（页码/行号取自 `read_range` 返回值）。
- 查不到就明说查不到，先 `list_sources` 确认文件名；必要时向用户确认关键词或文档位置。
- `read_range` 报错时：
  - "未找到来源 / 无全文索引" → 该文档是旧数据，需先 `ingest_file` 重新入库建立全文索引；
  - 读出的原文乱码 → 转 `xin-kb-parser` 处理格式问题后再查。

## 开箱示例

- 本技能文件夹内附 `示例问题.html`（离线页面，点击复制问题）：基于《广州十五五规划.pdf》给出 4 个示例问题，覆盖**人工智能 / 经济增长 / 民生保障 / 综合**。
- 用户开箱后：浏览器打开 `示例问题.html` → 点【复制】→ 粘贴到会话提问，agent 即按本技能两段式流程作答。
