# 南京大学项目报告与演示汇报 LaTeX 模板套件

本模板套件专为**南京大学（Nanjing University）**项目进展报告、课程大作业、大创结题报告及答辩/项目汇报幻灯片打造，视觉规范遵循《南京大学视觉形象规范化标准》（南办发〔2010〕28号），同时融入国立中央大学“紫金松青”历史意象与校训“**诚朴雄伟，励学敦行**”。

---

## 一、模板亮点与视觉规范

| 视觉元素 | 规范值 / 实现说明 |
| :--- | :--- |
| **南大紫（主色）** | 屏显 `#63065F`（`njupurple`），对应官方印刷 `C50 M100 Y0 K40` |
| **流金色（强调）** | `#B68D40`（`njugold`），源自中央大学紫金传统，用于分隔线与重点强调 |
| **雪松青（提示）** | `#2A5C55`（`njupine`），呼应校徽中央雪松意象 |
| **VIS 辅助色** | 辅助蓝 `#1F5B99`（`njublue`）、辅助红 `#B5233D`（`njured`）、深灰 `#4A4A4A`（`njugray`） |
| **校徽自适应机制** | 1) `\njulogofile{路径}` 自定义图片优先；2) 自动检测并调用 CTAN/Overleaf 内置 `njuvisual` 宏包（支持 `dept=...` 院系徽标）；3) 离线/精简环境自动启用内置 **TikZ 矢量兜底校徽**（盾形+雪松+书本+1902），**零缺失文件即可直接编译** |

---

## 二、目录结构

```text
nju-report-template/
├── latexmkrc                  # 全局 XeLaTeX 编译配置
├── README.md                  # 使用说明文档
├── report/                    # 书面项目报告模板
│   ├── njureport.cls          # 报告文档类（classic/modern 双封面、卡片、代码、算法、图表）
│   ├── main.tex               # 完整项目报告示例
│   ├── refs.bib               # 中英文 BibTeX 参考文献示例
│   └── latexmkrc              # report 目录独立编译配置
└── slides/                    # 16:9 Beamer 汇报幻灯片模板
    ├── beamerthemenju.sty     # 南大紫 Beamer 主题（自动章节页、进度条、致谢页）
    ├── slides.tex             # 完整项目汇报示例
    └── latexmkrc              # slides 目录独立编译配置
```

---

## 三、编译方式

> **注意**：两套模板均使用 `ctex` 中文排版，请务必选择 **XeLaTeX** 编译引擎。

### 1. Overleaf 在线编译
1. 将 `report/` 或 `slides/` 打包上传至 Overleaf（或上传整个目录后指定主文件）。
2. 在菜单 **Menu → Compiler** 中选择 **`XeLaTeX`**（内置 `latexmkrc` 也会自动引导 Overleaf 使用 XeLaTeX）。
3. 点击 **Recompile** 即可生成 PDF。

### 2. 本地命令行 / VS Code + LaTeX Workshop
在对应子目录中执行：

```bash
# 编译项目报告（自动执行 XeLaTeX + BibTeX + 多次交叉引用解析）
cd report
latexmk -xelatex main.tex

# 编译汇报幻灯片
cd ../slides
latexmk -xelatex slides.tex
```

若手动分步编译：
- 报告：`xelatex main` → `bibtex main` → `xelatex main` → `xelatex main`
- 幻灯片：`xelatex slides` → `xelatex slides`（运行两遍以更新页脚进度条与总页数）

---

## 四、常用定制参数速查

### 1. 项目报告（`report/main.tex`）

```latex
\documentclass[cover=classic]{njureport}          % 默认典雅居中封面
\documentclass[cover=modern,dept=cs]{njureport}   % 现代侧栏封面 + 计算机系徽标
\documentclass[cover=modern,watermark]{njureport} % 开启正文斜向南大水印
\documentclass[novisual]{njureport}               % 强制使用内置 TikZ 兜底校徽
```

- 信息字段：`\reporttype`、`\reporttitle`、`\reportsubtitle`、`\projectname`、`\projectid`、`\department`、`\campus`、`\authorname`、`\studentid`、`\advisor`、`\reportdate`、`\teaminfo`、`\njulogofile`
- 卡片环境：`njubox`（南大紫）、`njutip`（雪松青）、`njuwarn`（警示红）、`njusummary`（流金摘要框）

### 2. 汇报幻灯片（`slides/slides.tex`）

```latex
\usetheme{nju}                              % 默认完整主题
\usetheme[dept=software]{nju}               % 指定软件学院徽标
\usetheme[nosectionpage,noprogress]{nju}    % 关闭自动章节过渡页与底部进度条
\usetheme[novisual]{nju}                    % 强制使用内置 TikZ 兜底校徽
```

- 常用院系代码（`dept=...` 需环境内安装 `njuvisual` 宏包）：`cs`（计算机）、`software`（软件）、`ai`（人工智能）、`math`（数学）、`physics`（物理）、`chem`（化院）、`dii`（匡亚明学院）、`nubs`（商学院）、`law`（法学院）等。
- 特色命令：`\reportbadge{...}`、`\njutag{...}`、`\njucard[标题]{内容}`、`\makethanksframe[主标题][副标题]`。
- **提醒**：在 Beamer 中包含 `lstlisting` 代码块的页面，必须在 `\begin{frame}` 后添加 `[fragile]` 选项。
