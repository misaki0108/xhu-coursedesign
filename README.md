# 西华大学课程设计说明书 LaTeX 模板

由《电子技术课程设计报告》`main.tex` 提炼而成的通用模板，已封装为
`xhu-coursedesign.cls` 类文件，适用于西华大学各学院课程设计报告的排版。

## 文件说明

| 文件 | 作用 |
| --- | --- |
| `xhu-coursedesign.cls` | 模板类文件，封装封面、页眉页脚、标题、目录、图表编号、摘要等全部样式 |
| `main.tex` | 示例文档，演示类文件的用法，撰写时替换其中内容即可 |
| `figures/` | 图片目录，已含 `西华大学.png` 与 `西华大学校徽.jpg`，其余图片自行放入 |
| `build.bat` | Windows 下的一键编译脚本 |

## 编译方法

模板使用 **XeLaTeX** 编译（依赖 `ctex`、`fontspec`，需中文字体 KaiTi、SimSun）。
在本目录打开 PowerShell 或 CMD，执行：

```powershell
xelatex -interaction=nonstopmode -halt-on-error main.tex
xelatex -interaction=nonstopmode -halt-on-error main.tex
```

或直接双击 `build.bat`。需要连续编译两次以生成正确的目录与交叉引用。

## 用法要点

### 1. 调用类文件

```latex
\documentclass{xhu-coursedesign}
```

默认单面打印；如需双面，使用 `\documentclass[twoside]{xhu-coursedesign}`。

### 2. 填写封面信息

在导言区用以下命令设置封面字段（均为可选，不设则使用占位文字）：

```latex
\coursename{电子技术课程设计}
\coursetitle{示例题目：某某电路设计}
\college{电气与电子信息学院}
\studentname{张三}
\major{电气工程及其自动化}
\studentid{312024xxxxxxxx}
\advisor{李四}
\coursedate{2026 年 6 月 24 日}
```

### 3. 文档结构

```latex
\begin{document}
\makecover                       % 封面

\begin{abstractpage}             % 摘要页（罗马页码）
  \begin{cnabstract} ... \end{cnabstract}
  \cnkeywords{关键词1；关键词2}
  \begin{enabstract} ... \end{enabstract}
  \enkeywords{keyword1; keyword2}
\end{abstractpage}

\maketoc                         % 目录
\startbody                       % 进入正文（阿拉伯页码，页脚“第 X 页”）

\section{前言} ...
% 正文、表格、插图、公式、参考文献、附录等

\end{document}
```

### 4. 常用辅助命令

| 命令 | 说明 |
| --- | --- |
| `\designbox{...}` | 蓝底提示框，用于突出设计要点或注意事项 |
| `\debugfigure[高度]{文件名}{标题}{标签}` | 单张插图；图片不存在时自动显示占位框 |
| `\debugpair[高度]{文件1}{子标题a}{文件2}{子标题b}{标题}{标签}` | 并排两张插图 |

`figures/` 目录中尚未放入的图片，编译时会显示带文件名的占位框，便于
先完成排版、后补图片。

## 样式规范

- 页面：A4，上 3.25 cm、下 2.4 cm、左 2.7 cm、右 2.5 cm。
- 页眉：左侧西华大学校徽，居中“西华大学课程设计说明书”。
- 正文：宋体小四号，行距 1.38，首行缩进 2 字符。
- 标题：一级三号黑体加粗、二级四号、三级小四号黑体。
- 图表：标题小四号，编号按章节分层（如图 2-1、表 3-2）。
- 公式：编号按章节分层（如式 (3-1)）。
- 参考文献：上标引用，无节标题，目录中不出现。
- 目录：一级标题三号加粗带点连线，深度至二级。
