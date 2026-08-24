# 已退役技能归档

本目录存放**已退役**的技能，仅作历史归档，不再维护、不再安装。

## xin-kb-search（已退役）

- **替代者**：`xin-rag-search`（RAG-MCP 两段式检索：search 粗定位 + read_range 精读）。
- **退役原因**：检索架构从「本地 `kb.ps1` 脚本（-Search/-Read）」迁移到「RAG-MCP 两段式（MinIO → 解析 → Chroma 向量 + 全文索引 → FastMCP 工具）」。
- **归档文件**：`SKILL.md`（frontmatter 含 `retired: true` / `replacedBy: xin-rag-search`）、`示例问题.html`。
