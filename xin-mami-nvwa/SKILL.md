---
name: xin-mami-nvwa
version: 15
description: 技能创作与运维总规范
changelog: 主目录强制输入+落位校验
descriptionFull: 命名/版本/政企红线/打包/一键安装/super_install 混合方案（元数据出清单→挨个跑包内 install.ps1）/主目录校验与运行库部署/发布路径（skills-zip=女娲作业区，安装目标=skills）/坑位记录。创建、打包、维护技能时按本技能执行；本技能自身也遵守该规范，super_install 同时常驻 skills-zip 根目录，扫描技能包与运行库自主更新。
whenToUse: 需要创建新技能、给技能打包、写安装脚本、同步更新技能包（super_install）、或维护 xin- 前缀技能系列时使用；把本技能的经验教训当作 checklist 逐条遵守。
---

# 技能创作与运维规范（xin-mami-nvwa · 妈咪女娲）

> 本规范来自实战积累（知识库 kb 技能、版式 html-style-box 技能的全过程踩坑）。
> **本技能自身也遵守本规范**，并内置 `super_install`：扫描技能包目录（skills-zip），有新版本自动更新，维护技能清单——因为我（女娲）要负责整个技能生态的"造人与照看"。

## 一、命名规则

- 技能名：**kebab-case**（小写连字符）；个人技能统一 `xin-` 前缀：`xin-<用途>`（如 `xin-kb-parser`、`xin-html-style-box`、`xin-mami-nvwa`、`xin-kb-runtime`）。
- **禁止中文入名**：技能名、包内顶层目录名、zip 名、清单显示名一律**纯 ASCII kebab-case**，禁止中文与括号后缀（如 `（运行库）`）；中文只允许出现在 `description` / 简介 / 文档正文。**显示名 = 顶层目录名**，类型信息用简介列说明（如运行库简介注明"知识库运行库：kb.ps1 + 引擎 + 内置文档"）。
- 目录名 = 技能名：`~/.dsh/skills/<技能名>/SKILL.md`；frontmatter 的 `name:` **必须与目录名完全一致**，否则技能不被识别。
- **frontmatter 必须声明 `version: N`**（如 `version: 2`），与 zip 包名**两处一致**——版本以 frontmatter 为准（v11 起**不再放 VERSION 文件**，无扩展名文件打不开且冗余；运行库无 frontmatter，用可打开的 `version.txt`）。
- **frontmatter 字段规范（v10）**：
  - `description`：**简介，≤20 字**——列表与技能目录显示用，一句话点明用途。
  - `changelog`：**本版本变更简介，≤20 字**——super_install 清单"简介｜变更"列显示。
  - `descriptionFull`：**详细说明（可选，不限长度）**——完整描述放这里，不入列表；需要时模型可读正文。
  - 超长的 description/changelog 由 super_install 显示时截断（20 字），但写的时候就要短。
- 技能名发布后不要改；改名 = 出全新技能，旧目录必须清理（见打包规则）。
- **包名 = 技能名 + 版本号**：`<技能名>-v<版本>.zip`（如 `xin-html-style-box-v1.zip`、`xin-mami-nvwa-v3.zip`）。
- 多技能合一的运行包（如知识库 xin-kb 包）用**族名**：`xin-kb-v1.zip`；但**单个技能本身一个 zip，不合并**。

## 二、版本管理规则

- **两处版本号一致**：① SKILL.md frontmatter `version: N`（技能与运行库都以此为准，权威来源）② zip 包名 `<技能名>-vN.zip`。**包内不放任何版本文件**（v11 删 VERSION、v14 删运行库 version.txt——运行库有 frontmatter 后同样只认 frontmatter）。
- 安装与更新按 **SHA-256 内容哈希 / 版本号比较**：相同→跳过；不同→备份 `<file>.bak` 后覆盖（可回滚）；zip 版本 > 已装版本→自动更新。
- 用户可能改过的文件（如 AGENTS.md）先备份再覆盖，不静默覆盖用户内容。
- 主版本变化才升版本号（v1→v2，frontmatter 与包名同步改）；小修直接换 SKILL.md 内容，哈希自动处理，无需升版本号。
- 回滚 = 把 `.bak` 改回原名。

## 三、政企环境红线

1. **零外网**：技能及其生成物禁止 CDN / 外链 / 远程字体 / 远程图片；自查"全文搜 `http` 应为 0"。
2. **只用系统字体**（微软雅黑/黑体/楷体/宋体），禁止 `@font-face` 远程字体（信创/内网机器无网）。
3. **浏览器兼容**：IE11 / 老版 Edge / 360 安全浏览器 / 信创浏览器；不用 `:has()`、ES6+ JS。
4. **PowerShell**：PS 5.1 兼容；**脚本必须 UTF-8 带 BOM**（无 BOM 被 PS5.1 按 ANSI 读 → 中文乱码，踩过）。
5. **执行策略限制**：配套 `安装.bat`（内置 `-ExecutionPolicy Bypass`）绕过域控限制。
6. **COM（Word/WPS）可能被安全软件拦截或卡死**：注册表探测 → 子进程执行 → 超时强杀 → 失败记忆，绝不裸调。
7. **文本编码**：.md/.txt 自动识别 UTF-8/GBK（政企老文本常见 GBK）。
8. **公文格式**：.ofd = zip+XML 提取 `TextCode`；中文 PDF 需 CMap（xpdf-chinese-simplified）；PDF 提取用 `-raw` 模式避开水印穿插乱序。
9. **杀软/EDR** 可能拦 powershell/新 exe → 加白名单；内网传输注意保密与脱敏。

## 四、打包及一键安装规则（v2：全部内聚到技能文件夹）

- **zip 内只有一个顶层目录 `<技能名>\`，所有文件都放技能文件夹内部**——多个 zip 解压到同一目录时互不冲突（v1 把 安装.bat/install.ps1 放 zip 根，多包解压到一起会互相覆盖，是坑）。
- 包结构（通用模板，技能文件夹自动探测）：
  ```
  <技能名>-v<N>.zip
  └── <技能名>\                      ← 顶层只有这一个文件夹
      ├── SKILL.md
      ├── VERSION
      ├── install.ps1               ← 安装器（位于技能文件夹内部，源=自身目录）
      ├── 安装.bat                  ← 双击即装（-ExecutionPolicy Bypass + chcp 65001 + pause）
      ├── 安装说明.txt
      └── super_install.ps1/.bat    ← 仅女娲（xin-mami-nvwa）内置：自主更新 + 清单
  ```
- 安装器职责：探测 `$env:DSH_HOME`（未设置则 `~\.dsh`）→ 把 SKILL.md + VERSION 装到 `<home>\skills\<技能名>\` → 哈希判断（跳过/备份覆盖/新增）→ 验证 → **结尾 pause**。
- **防闪退**：install.ps1 结尾必须 `Read-Host '按回车键退出...'`（封装 `Invoke-Pause` + `-NoPause` 开关）；**错误分支同样先 pause 再 `exit 1`**。
- install.ps1 必须 UTF-8 BOM；安装.bat 保持纯 ASCII + `chcp 65001`。
- 打 zip 用 **.NET ZipFile（CreateFromDirectory, includeBaseDirectory=true）**：中文文件名可靠、顶层目录正确；**不要用 bsdtar**（CP437 会把中文名打成 `????.md`）。
- 旧命名清理：由对应运行包安装器负责；单技能包只管自己目录。

## 五、super_install（女娲专属：技能清单 + 自主更新）

- 位置：`xin-mami-nvwa` 技能文件夹内 **且** `skills-zip` 根目录各放一份 `super_install.ps1` + `super_install.bat`（**女娲每次变更都必须同步副本到 skills-zip 根**，用户解压 skills-zip 后直接双击即可；两份行为一致）。
- 功能（**v8 混合方案：元数据出清单 → 挨个跑包内 install.ps1 → 汇总**）：
  1. 扫描技能包目录（自动识别：脚本所在目录有 `*.zip` → 用脚本目录；否则 `<home>\skills-zip`）。
  2. **包类型识别**：技能包（顶层含 `SKILL.md`）→ `<home>\skills\<技能名>\`；**运行库包（顶层含 `kb.ps1`）→ `<home>\knowledge-base\`**（建出知识库目录，随包携带 kb.ps1/引擎/CMap/内置文档，如《广州十五五规划.pdf》）。
  3. **计划阶段（元数据）**：读每个包 `VERSION`/`SKILL.md`/`kb.ps1`（含 `description`/`changelog`，均 ≤20 字显示）；**已装版本来源：有 `SKILLS-MANIFEST.txt`（`-- versions --` 机器段）先核对，没有则遍历已装目录**；输出计划表（待安装/待更新/待更新(内容)/已最新，含同版本内容哈希检测），**"简介｜变更"列带 changelog**。
  4. **确认计划**：交互确认（回车=执行 / N=取消）。
  5. **执行阶段**：只对"待安装/待更新"的包——解压到临时目录 → **挨个运行包内 `install.ps1`（传 `-DshHome <home> -NoPause`，子进程隔离、输出重定向日志）**；exit 0=成功、非0=失败（失败不影响其他包）；包内无 install.ps1 的旧包回退内联（警告）。
  6. 清扫遗留旧名技能目录；**汇总表**（安装成功/更新成功/失败/已最新）+ **写 `SKILLS-MANIFEST.txt`（人读表 + `-- versions --` 机器段）** + aha。
- **路径解析与主目录校验（v4 加强，防装错位置）**：
  - 候选优先级：`-DshHome` 参数 → `$env:DSH_HOME` → 脚本位于 `skills-zip` 内(父目录) → 默认 `~\.dsh`。
  - **逐个校验候选**是否带 DSH 标记（`skills\` 目录 / `skills-zip\` 目录 / `settings.yaml`）：无效且非默认的候选跳过并提示；全部无效时回退 `~\.dsh` 并明确告警。
  - **技能包目录自动识别**：脚本所在目录有 `*.zip` → 直接用脚本目录（用户把技能包和 super_install 放一起、甚至在 Downloads 根目录也能工作）；否则脚本位于 `skills-zip` 内 → 用脚本目录；再否则 `<home>\skills-zip`。
  - **交互确认**：主目录是"推断"出来的（非参数/非环境变量）且为交互模式时，先显示目标路径并请求输入——**回车=用当前主目录；输入新路径（直接复制目录粘贴）=改用该路径继续；N=取消**——绝不默默装错地方，也绝不只能取消。
  - 含空格路径用 Join-Path/引号；运行结束明确打印 `[技能安装位置]` 便于核对。
- 原则：super_install 只管理技能包目录里的技能包与 `<home>\skills\` 下的技能；不碰知识库业务文档。

## 六、发布路径

- **收纳/作业区：`C:\Users\CCB\.dsh\skills-zip\`** —— 女娲的**打包/解压作业区**（技能包 zip 统一存放处），**不是安装目标**：
  ```
  C:\Users\CCB\.dsh\skills-zip\        ← 女娲作业区（zip 存放/打包解压）
  ├── xin-html-style-box-v1.zip
  ├── xin-kb-parser-v2.zip
  ├── xin-kb-search-v2.zip
  ├── xin-kb-runtime-v1.zip        ← 知识库运行库（kb.ps1+引擎+内置文档）
  └── xin-mami-nvwa-v9.zip          ← 本技能也在这
  ```
- **安装目标（真正落盘处）**：技能 → `<DSH主目录>\skills\<技能名>\`；运行库 → `<DSH主目录>\knowledge-base\`。super_install 输出明确分行显示"女娲作业区 / 技能安装目标 / 知识库安装目标"，避免混淆。
- **桌面不留交付物**：交付统一放 `skills-zip`（工作区可留备份），**不要在桌面留存副本**；拷给内网直接取 `skills-zip` 整个目录。
- 线上生效：`~/.dsh/skills/<技能名>/SKILL.md`（技能目录变更即时识别；重启会话后进目录）。
- 全局指引：需要时在 `~/.dsh/AGENTS.md` 加一行指向新技能。
- 内网部署：拷贝 `skills-zip` 目录（或单个 zip）→ 解压 → 双击技能包内 `安装.bat` → 重启 dsh 会话；批量同步用女娲 `super_install.bat`。
- 新踩的坑**追加进本技能第七节**，持续积累。

## 七、坑位记录（实战积累，持续追加）

1. **PS 5.1 读无 BOM 的 .ps1 按 ANSI 解析 → 中文乱码**：脚本必须 UTF-8 BOM；用编辑工具改过文件后要复查 BOM。
2. **ps1 双击运行完闪退**：结尾 `Read-Host '按回车键退出...'`（`Invoke-Pause` + `-NoPause`），错误分支也要 pause。
3. **Word COM 创建即挂死**（首启对话框/EDR 拦截）：注册表探测 → 子进程 20s 超时强杀 → 失败记忆；裸调实测挂 30s+。
4. **中文 PDF 乱码符号（‰ † ¿ ˘）**：Adobe-GB1 编码缺 CMap → 带 xpdf-chinese-simplified（用官方 add-to-xpdfrc 改写本地路径）。
5. **PDF 提取乱序（水印字符穿插）**：用 `-raw` 流顺序模式；水印沉到文末属正常。
6. **xpdf 4.x 配置语法**：用官方 `add-to-xpdfrc`（`cMapDir Adobe-GB1 …`），别手写旧版 `addCMapDir`。
7. **ofd/docx 是 zip 二进制**：不能直接 read，必须解包提取（ofd 提 `TextCode`、docx 提 `word/document.xml`）。
8. **GBK 老文本**：严格 UTF-8 解码失败 → 回退 GBK(936)。
9. **Compress-Archive 不认 .docx 扩展名**（只认 .zip）；**中文文件名用 .NET ZipFile，bsdtar 会 CP437 乱码**。
10. **zip 根文件冲突（v1 的坑）**：安装器/说明放 zip 根，多包解压到同一目录互相覆盖 → **v2 起全部内聚到 `<技能名>\` 文件夹内**。
11. **技能目录/AGENTS.md 变更会被实时识别**：改完立即可见，但当前会话已注入内容不自动更新。
12. **skill 名必须 kebab-case**，frontmatter 与目录名一致；改名要清理旧目录。
13. **沙箱权限**：写工作区外路径（`~/.dsh` 下、桌面）需申请放行。
14. **内网零外网**：引擎（pdftotext）+ 数据（CMap）必须随包携带，一切自包含。
15. **升级兼容**：运行包安装器要清理所有旧命名（team-knowledge-base / kb-parser / kb-search / gz-… / xin-ccb-skill-creator），统一 xin- 前缀新生态。
16. **知识库上下文保护**：-Read 默认 200 行、-Search 限 100 处、-All 仅小文档——大文档分段读，防压爆上下文。
17. **技能提速**：SKILL.md 尽量单文件自包含（内联 CSS/模板 + 填空式占位符），避免模型逐个读多个参考文件。
18. **装机路径坑（v4 修复）**：用户把 super_install 随便放个目录（如 Downloads）跑，技能没进 DSH 主目录——主目录解析必须**校验候选是否带 DSH 标记**（skills/skills-zip/settings.yaml），推断出来的主目录要**交互确认**；技能包与脚本同目录时自动识别（脚本目录含 *.zip 即视为技能包目录）。
19. **生态完整性坑（v5 修复）**：技能包与知识库运行库分离，只装技能不会建出 knowledge-base、也没有内置文档（如《广州十五五规划.pdf》）——运行库也要做成生态包（顶层含 kb.ps1 标记），super_install 识别后部署到 `<home>\knowledge-base\`；开箱即技能+运行库+文档齐全。
20. **确认提示 UX 坑（v6 修复）**：主目录确认时用户答"否"不能只能取消——要让用户**直接输入正确路径**继续（回车=用当前 / 输入新路径=改用 / N=取消），输入的新路径同样做标记校验与提示。
21. **命名禁中文坑（v7 修复）**：显示名/目录名加了中文后缀（如 `xin-kb-runtime（运行库）`）违反命名规则——名称必须纯 ASCII kebab-case，类型信息放简介列（如"知识库运行库：kb.ps1 + 引擎 + 内置文档"），显示名一律 = 顶层目录名。
22. **安装逻辑双份漂移坑（v8 修复）**：super_install 曾内联一套安装逻辑，与技能包内 install.ps1 双份存在、容易漂移——v8 改混合方案：**元数据出清单（有清单先核对、无则遍历）→ 确认 → 挨个跑包内 install.ps1（-DshHome -NoPause，子进程隔离）→ 汇总**；install.ps1 成为唯一安装真相，无 install.ps1 的旧包才回退内联。
23. **作业区与安装目标混淆坑（v9 修复）**：`skills-zip` 是女娲**打包/解压作业区**（zip 存放处），**不是安装目标**——技能真正装到 `<home>\skills\`、运行库到 `<home>\knowledge-base\`。输出与文档必须明确分行显示"女娲作业区 / 技能安装目标 / 知识库安装目标"，防止用户误以为技能装进了 skills-zip。
24. **简介/变更字段规范坑（v10 修复）**：frontmatter 必须带 `changelog`（版本变更简介），且 `description` 与 `changelog` 都要 **≤20 字**；详细说明放 `descriptionFull`。清单打印"简介｜变更"列；超长会被截断，写的时候就要短。
25. **VERSION 文件坑（v11 修复）**：无扩展名的 `VERSION` 文件双击打不开且与 frontmatter 冗余——技能版本一律以 frontmatter `version:` 为准，**删除 VERSION 文件**；运行库无 frontmatter，用可打开的 `version.txt`。安装/更新/清单全部改为读 frontmatter 或 version.txt。
26. **运行库完整性坑（v12 修复）**："已最新"判定只哈希 kb.ps1，内置文档缺失（如《广州十五五规划.pdf》）不被识别，运行库被跳过不补装——**计划阶段增加完整性检查**：包内顶层资源（排除脚手架/版本文件）在目标缺失即判"待更新(缺N文件)"，触发 install.ps1 补装。
27. **运行库不可见混淆坑（v13 修复）**：运行库不是技能，装到 `knowledge-base\` 后技能目录看不到，用户以为没装上——**运行库也带 SKILL.md（目录可见说明，非技能本体）**：安装时同步到 `skills\xin-kb-runtime\`，技能列表可见；super_install 运行库分支改读 frontmatter（版本/简介/变更），语义仍为运行库。
28. **version.txt 冗余坑（v14 修复）**：运行库有了 frontmatter 后 version.txt 同样多余——**版本统一只认 frontmatter，包内零版本文件**（VERSION 与 version.txt 全部删除），安装/更新/清单/完整性全部走 frontmatter 或包名。
29. **内网找不到主目录 + 错装坑（v15 修复）**：全新内网机器没有 `~\.dsh` 标记，自动识别失败；手动输入路径后缺少校验会错装到当前目录——v15：标记扩充（加 `profiles\`/`AGENTS.md`）；**找不到主目录时强制循环输入绝对路径**（相对路径会解析并提示，回车=默认，N=取消）；装后**逐包落位校验**（每个已处理技能必须出现在 `<home>\skills\<名>\`，缺失则红字警告"可能装到了别处"）。

## 八、新建/更新技能流程（checklist）

1. 定名：`xin-<用途>`（kebab-case），与现有技能去重；改名先清旧目录。
2. 写 `~/.dsh/skills/<名>/SKILL.md`：frontmatter（`name`/`version`/`description`/`whenToUse`，**version 与 VERSION 文件、包名三处一致**）+ 正文自包含（参考 html-style-box 单文件+填空模板）。
3. 写 `VERSION`（新技能 =1，修订 =+1，与 frontmatter `version:` 同步）。
4. 组装包（**全部文件放技能文件夹内**）：`install.ps1`（UTF-8 BOM）+ `安装.bat` + `安装说明.txt`；女娲级技能再加 `super_install.ps1/.bat`。
5. 打 zip：`<名>-v<N>.zip`（.NET ZipFile, includeBaseDirectory=true），放入 `C:\Users\CCB\.dsh\skills-zip\`。
6. **女娲每次变更**：把 `super_install.ps1` + `super_install.bat` **同步一份到 `skills-zip\` 根目录**（用户解压即可双击），并确认清单 `SKILLS-MANIFEST.txt` 刷新。
7. 实测：临时 DSH_HOME 跑安装（全新/重复/改动备份）；女娲跑 `super_install`（从 skills-zip 根、技能包内、**任意目录含技能包**三处各跑一次）验证主目录校验、确认提示与自动更新。
8. 发布：zip 进 skills-zip；内网解压 → 双击 `skills-zip\super_install.bat`（或技能包内 `安装.bat`）→ 重启会话 → 技能列表验证。
