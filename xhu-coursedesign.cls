%%==================================================================
%% xhu-coursedesign.cls
%% 西华大学 课程设计说明书 LaTeX 模板类文件
%%
%% 由《电子技术课程设计报告》main.tex 提炼而成，适用于西华大学
%% 电气与电子信息学院等各学院课程设计报告的排版。
%%
%% 用法：在主文档中使用
%%   \documentclass{xhu-coursedesign}
%% 然后用 \coursename、\coursetitle、\college、\studentname、
%% \major、\studentid、\advisor、\coursedate 填写封面信息，
%% 再依次调用 \makecover、\begin{abstractpage}...\end{abstractpage}、
%% \maketoc、\startbody 进入正文。
%%
%% 选项：oneside（默认）/ twoside，其余选项透传给 ctexart。
%%==================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{xhu-coursedesign}[2026/07/07 v1.0 Xihua University course design report template]

%%================= 选项处理 =================
\newif\ifxhu@twoside
\DeclareOption{twoside}{\xhu@twosidetrue}
\DeclareOption{oneside}{\xhu@twosidefalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\ifxhu@twoside
  \LoadClass[UTF8,zihao=-4,twoside]{ctexart}
\else
  \LoadClass[UTF8,zihao=-4,oneside]{ctexart}
\fi

%%================= 宏包装载 =================
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{amsmath,amssymb}
\RequirePackage{booktabs,tabularx,array,longtable,multirow}
\RequirePackage{float}
\RequirePackage{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{enumitem}
\RequirePackage{etoolbox}
\RequirePackage{caption}
\RequirePackage{pdflscape}
\RequirePackage{tikz}
\RequirePackage[hidelinks,bookmarksnumbered=true]{hyperref}
\geometry{a4paper,top=3.25cm,bottom=2.4cm,left=2.7cm,right=2.5cm,%
          headheight=62pt,headsep=0.32cm}
\usetikzlibrary{arrows.meta,positioning,shapes.geometric,fit}

%%================= 参考文献：上标引用，去掉 \refname 节标题 =================
\patchcmd{\thebibliography}{\section*{\refname}}{}{}{}
\renewcommand{\@cite}[2]{\textsuperscript{[#1\if@tempswa , #2\fi]}}

%%================= 图片搜索路径 =================
\graphicspath{{figures/}}

%%================= 字体 =================
\setmainfont{Times New Roman}
\setCJKfamilyfont{kaitibold}[AutoFakeBold=2.5]{KaiTi}
\newcommand{\kaitibold}{\CJKfamily{kaitibold}}
\setCJKfamilyfont{songtibold}[AutoFakeBold=2.5]{SimSun}
\newcommand{\songtibold}{\CJKfamily{songtibold}}
\newfontfamily\songtilatin[AutoFakeBold=2.5]{SimSun}

%%================= 行距与版面间距 =================
\setstretch{1.38}
\setlength{\parindent}{2em}
\setlength{\parskip}{0.15em}
\setlength{\floatsep}{8pt plus 2pt minus 2pt}
\setlength{\textfloatsep}{8pt plus 2pt minus 2pt}
\setlist{nosep,leftmargin=2em}
\renewcommand{\arraystretch}{1.28}

%%================= 图表标题 =================
\DeclareCaptionFont{zihaoxt}{\zihao{-4}}
\captionsetup{font=zihaoxt,labelsep=quad}

%%================= 编号 =================
\setcounter{tocdepth}{2}
\numberwithin{equation}{section}
\numberwithin{figure}{section}
\numberwithin{table}{section}
\renewcommand{\theequation}{\thesection.\arabic{equation}}
\renewcommand{\thefigure}{\thesection.\arabic{figure}}
\renewcommand{\thetable}{\thesection.\arabic{table}}

%%================= 颜色 =================
\definecolor{schoolblue}{RGB}{30,75,125}
\definecolor{lightblue}{RGB}{238,245,251}
\definecolor{placeholdergray}{RGB}{248,248,248}
\definecolor{logicblue}{RGB}{52,118,181}
\definecolor{logicgreen}{RGB}{70,145,92}
\definecolor{logicorange}{RGB}{221,133,50}

%%================= 标题样式 =================
\ctexset{
  section={format=\songtibold\bfseries\zihao{3},beforeskip=0pt,afterskip=0.8em},
  section/tocline={\songtibold\bfseries\CTEXnumberline{#1}#2},
  subsection={format=\songtibold\bfseries\zihao{4},beforeskip=0.7em,afterskip=0.45em},
  subsubsection={format=\heiti\zihao{-4},beforeskip=0.5em,afterskip=0.3em}
}
% 一级标题前强制空一行：用 \vspace* 避免在页面顶部被 \addvspace 吞掉
\pretocmd{\section}{\vspace*{0.25\baselineskip}}{}{}

%%================= 目录中一级标题：三号字，点连线引导页码 =================
\renewcommand*\l@section[2]{%
  \ifnum \c@tocdepth >\z@
    \addpenalty\@secpenalty
    \addvspace{0.8em \@plus\p@}%
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@tocrmarg
      \parfillskip -\@tocrmarg
      \leavevmode \zihao{3}\bfseries
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      #1\nobreak
      \leaders\hbox{$\m@th\mkern\@dotsep mu\hbox{.}\mkern\@dotsep mu$}\hfill
      \nobreak\hb@xt@\@pnumwidth{\hss #2%
                                 \kern-\p@\kern\p@}\par
    \endgroup
  \fi}

%%================= 页眉页脚 =================
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\raisebox{-0.38cm}{\includegraphics[height=1.65cm]{西华大学校徽.jpg}}}
\fancyhead[C]{\songti\zihao{2} 西华大学课程设计说明书}
\fancyfoot[R]{\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}
\renewcommand{\contentsname}{\hfill 目\quad 录\hfill\null}

%%================= 封面信息变量与赋值命令 =================
\def\xhu@coursename{课程设计名称}
\def\xhu@coursetitle{题目}
\def\xhu@college{学院}
\def\xhu@studentname{学生姓名}
\def\xhu@major{专业}
\def\xhu@studentid{学号}
\def\xhu@advisor{指导教师}
\def\xhu@coursedate{\today}
\newcommand{\coursename}[1]{\def\xhu@coursename{#1}}
\newcommand{\coursetitle}[1]{\def\xhu@coursetitle{#1}}
\newcommand{\college}[1]{\def\xhu@college{#1}}
\newcommand{\studentname}[1]{\def\xhu@studentname{#1}}
\newcommand{\major}[1]{\def\xhu@major{#1}}
\newcommand{\studentid}[1]{\def\xhu@studentid{#1}}
\newcommand{\advisor}[1]{\def\xhu@advisor{#1}}
\newcommand{\coursedate}[1]{\def\xhu@coursedate{#1}}

%%================= 封面信息行 =================
\newcommand{\coverfield}[3][9.2cm]{%
  \noindent
  \makebox[4.45cm][s]{\heiti\zihao{-2}#2}%
  \makebox[0.35cm][l]{\heiti\zihao{-2}：}%
  \hspace{0.25cm}%
  \makebox[#1][c]{\songti\zihao{-2}#3}%
  \par\vspace{-0.12cm}
  \hspace*{5.05cm}\rule{#1}{0.75pt}\par
  \vspace{0.24cm}
}

%%================= 封面 =================
\newcommand{\makecover}{%
  \begin{titlepage}
  \thispagestyle{empty}
  \begingroup
  \setstretch{1}
  \vspace*{0.55cm}
  \begin{flushright}
  {\songti\zihao{4} 成绩\makebox[1.35cm]{\hrulefill}}\hspace*{1.1cm}
  \end{flushright}
  \vspace{-0.08cm}
  \begin{center}
  \includegraphics[width=0.62\textwidth]{西华大学.png}\par
  \vspace{0.48cm}
  {\songti\fontsize{28pt}{34pt}\selectfont 课\quad 程\quad 设\quad 计\quad 说\quad 明\quad 书\par}
  \vspace{0.84cm}
  \includegraphics[width=0.22\textwidth]{西华大学校徽.jpg}\par
  \end{center}

  \vspace{0.74cm}
  \begin{center}
  \begin{minipage}{14.3cm}
  \coverfield{课程设计名称}{\xhu@coursename}
  \coverfield{题目}{\xhu@coursetitle}
  \coverfield{学院}{\xhu@college}
  \coverfield{学生姓名}{\xhu@studentname}
  \coverfield{专业}{\xhu@major}
  \coverfield{学号}{\xhu@studentid}
  \coverfield{指导教师}{\xhu@advisor}
  \end{minipage}
  \end{center}

  \vspace{0.30cm}
  \begin{center}
  {\songti\zihao{-2} 日期：\quad \xhu@coursedate\par}
  \end{center}
  \endgroup
  \end{titlepage}
}

%%================= 设计要点提示框 =================
\newcommand{\designbox}[1]{%
  \begin{center}
  \fcolorbox{schoolblue}{lightblue}{\parbox{0.90\textwidth}{#1}}
  \end{center}
}

%%================= 占位图片辅助命令（图片不存在时显示提示框） =================
\newcommand{\debugfigure}[4][5.2cm]{%
  \begin{figure}[H]
  \centering
  \IfFileExists{figures/#2}{%
    \includegraphics[width=0.96\textwidth,height=#1,keepaspectratio]{#2}%
  }{%
    \fcolorbox{schoolblue}{placeholdergray}{%
      \begin{minipage}[c][#1][c]{0.88\textwidth}
      \centering
      \heiti 待替换的图片\par
      \vspace{0.45em}
      \texttt{\detokenize{#2}}\par
      \end{minipage}}
  }
  \caption{#3}
  \label{#4}
  \end{figure}
}

\newcommand{\debugpair}[7][4.6cm]{%
  \begin{figure}[H]
  \centering
  \begin{minipage}[t]{0.485\textwidth}
  \centering
  \IfFileExists{figures/#2}{%
    \includegraphics[width=\linewidth,height=#1,keepaspectratio]{#2}%
  }{%
    \fcolorbox{schoolblue}{placeholdergray}{%
      \parbox[c][#1][c]{0.88\linewidth}{\centering 待补图片\par\texttt{\detokenize{#2}}}}
  }
  \par\smallskip{\small （a）#3\par}
  \end{minipage}\hfill
  \begin{minipage}[t]{0.485\textwidth}
  \centering
  \IfFileExists{figures/#4}{%
    \includegraphics[width=\linewidth,height=#1,keepaspectratio]{#4}%
  }{%
    \fcolorbox{schoolblue}{placeholdergray}{%
      \parbox[c][#1][c]{0.88\linewidth}{\centering 待补图片\par\texttt{\detokenize{#4}}}}
  }
  \par\smallskip{\small （b）#5\par}
  \end{minipage}
  \caption{#6}
  \label{#7}
  \end{figure}
}

%%================= 摘要页 =================
% 用法：
%   \begin{abstractpage}
%     \begin{cnabstract} 中文摘要正文 \end{cnabstract}
%     \cnkeywords{关键词1；关键词2}
%     \begin{enabstract} English abstract text. \end{enabstract}
%     \enkeywords{keyword1; keyword2}
%   \end{abstractpage}
\newenvironment{abstractpage}{%
  \pagenumbering{Roman}%
  \begin{center}
  {\songtibold\bfseries\zihao{3} \xhu@coursetitle\par}
  \vspace{0.3cm}
  \end{center}
  \begingroup\zihao{-4}%
}{%
  \endgroup
  \clearpage
}
\newenvironment{cnabstract}{%
  \par\noindent{\kaitibold\bfseries\zihao{4} 摘\quad 要：}%
}{%
  \par
}
\newcommand{\cnkeywords}[1]{%
  \vspace{\baselineskip}\par
  \noindent{\kaitibold\bfseries\zihao{4} 关键词：}#1\par
}
\newenvironment{enabstract}{%
  \vspace{\baselineskip}\par
  \noindent{\songtilatin\bfseries\zihao{4} Abstract:}%
}{%
  \par
}
\newcommand{\enkeywords}[1]{%
  \vspace{\baselineskip}\par
  \noindent{\songtilatin\bfseries\zihao{4} Key words:}#1\par
}

%%================= 目录 =================
\newcommand{\maketoc}{%
  \clearpage
  \vspace*{-0.6cm}
  {\songti\zihao{-4}\tableofcontents}
  \clearpage
}

%%================= 进入正文（阿拉伯页码，页脚显示“第 X 页”） =================
\newcommand{\startbody}{%
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \fancyfoot[R]{第~\thepage~页}%
}

\endinput
