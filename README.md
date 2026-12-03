# NJU-LaTex-Template-Smwycj

一个面向**南京大学（Nanjing University）**各种场景的个人模板集合仓库。

## 项目简介

本项目旨在整理和构建一系列符合南京大学视觉风格的 LaTeX 排版模板，方便日常学习、项目汇报与文档撰写等内容。

仓库目前以基础模板起步，后续会持续完善并拓展更多场景的模板方案（如更多风格的报告、演示文稿、课程笔记、实验报告等）。各子模板的详细特性与参数说明请参见对应目录下的说明文档：

| 模板目录 | 简要说明 | 详细文档 |
| :--- | :--- | :--- |
| `nju-report-template/` | 项目报告与汇报幻灯片模板套件 | [查看说明](./nju-report-template/README.md) |

> 后续模板方案持续更新中，欢迎关注或提出建议。

---

## 使用方式

本仓库中的模板均基于 `ctex` 进行中文排版，**请务必使用 `XeLaTeX` 编译引擎**。

### 1. 获取模板

通过 Git 克隆仓库，或直接从 GitHub 页面下载 ZIP 压缩包：

```bash
git clone https://github.com/smwy-cj/NJU-LaTex-Template-Smwycj.git
```

### 2. 本地编译（推荐）

确保本地已安装完整的 TeX 发行版（如 **TeX Live** 或 **MiKTeX**），推荐使用 **VS Code + LaTeX Workshop** 插件或命令行配合 `latexmk` 进行编译：

```bash
# 进入所需模板的对应目录（以 nju-report-template/report 为例）
cd NJU-LaTex-Template-Smwycj/nju-report-template/report

# 使用 latexmk 自动调用 XeLaTeX 编译
latexmk -xelatex main.tex
```

> 仓库内各模板目录已附带 `latexmkrc` 配置文件，使用 `latexmk` 时会自动应用 `XeLaTeX` 与参考文献编译配置。

### 3. 在线编译

1. 将所需子模板目录打包为 `.zip` 上传至 [Overleaf](https://www.overleaf.com/)（或通过 GitHub 同步导入）或者是 [南大在线latex编辑网站](https://tex.nju.edu.cn/)。
2. 点击左上角 **Menu → Compiler**，将编译器切换为 **`XeLaTeX`**。
3. 确认主文档（Main document）后，点击 **Recompile** 即可生成 PDF。

更多针对单个模板的封面样式、院系徽标、自定义命令等用法，请查阅对应模板目录中的 `README.md`。

---

## 参考内容

本项目在视觉规范与排版实现上参考了以下资料与开源项目：

- **南京大学视觉形象规范**：《南京大学视觉形象规范化标准》（南办发〔2010〕28号）
- **[njuvisual](https://ctan.org/pkg/njuvisual)**：CTAN 南京大学视觉形象宏包（提供校徽、校名及各院系矢量徽标）
- **[NJUThesis](https://github.com/nju-lug/NJUThesis)**：南京大学学位论文 LaTeX 模板（NJU-LUG 维护）
- **LaTeX 生态文档**：[CTeX 宏集手册](https://ctan.org/pkg/ctex)、[Beamer](https://ctan.org/pkg/beamer)、[tcolorbox](https://ctan.org/pkg/tcolorbox)、[TikZ & PGF](https://ctan.org/pkg/pgf)
