% ============================================================================
% njureport.cls — 南京大学项目报告 / 课程报告 / 技术汇报 LaTeX 文档类
% 编译引擎：XeLaTeX（推荐）
% 视觉规范：遵循《南京大学视觉形象规范化标准》（南办发〔2010〕28号）
% ============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{njureport}[2026/11/28 v1.0 Nanjing University Project Report Class]

% ---------- 类选项处理 ----------
\RequirePackage{kvoptions}
\SetupKeyvalOptions{
  family=njureport,
  prefix=njureport@
}
\DeclareStringOption[classic]{cover}   % 封面风格：classic（典雅居中）| modern（现代侧栏）
\DeclareStringOption[]{dept}           % 院系代码（透传给 njuvisual，如 cs, software, ai, math, dii）
\DeclareBoolOption[false]{watermark}   % 是否启用正文页背景淡水印
\DeclareBoolOption[false]{novisual}    % 强制使用内置 TikZ 矢量兜底校徽
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessKeyvalOptions*

\LoadClass[a4paper,UTF8,zihao=-4,linespread=1.38]{ctexart}

% ---------- 基础工具与页面版式 ----------
\RequirePackage{etoolbox}
\RequirePackage[
  a4paper,
  top=2.5cm,
  bottom=2.5cm,
  left=2.6cm,
  right=2.6cm,
  headheight=22pt,
  headsep=14pt,
  footskip=24pt
]{geometry}

% ---------- 南京大学 VIS 色彩体系 ----------
% 南大紫官方印刷 CMYK: C50 M100 Y0 K40，屏幕端标准近似 HEX: #63065F
\PassOptionsToPackage{table}{xcolor}
\RequirePackage{xcolor}
\definecolor{njupurple}{HTML}{63065F}       % 南大紫（主标准色）
\definecolor{njupurpledark}{HTML}{460443}   % 深南大紫（二级标题/强调）
\definecolor{njupurplelight}{HTML}{F7F1F7}  % 极浅紫（表头/卡片底色）
\definecolor{njupurpleborder}{HTML}{D4B5D3} % 浅紫边线
\definecolor{njugold}{HTML}{B68D40}         % 流金色（中央大学紫金传统）
\definecolor{njugoldlight}{HTML}{FBF7EE}    % 极浅金底色
\definecolor{njupine}{HTML}{2A5C55}         % 雪松青（校徽雪松意象）
\definecolor{njupinelight}{HTML}{EFF6F4}    % 极浅雪松青
\definecolor{njublue}{HTML}{1F5B99}         % VIS 辅助蓝
\definecolor{njured}{HTML}{B5233D}          % VIS 辅助红
\definecolor{njuredlight}{HTML}{FDF2F4}     % 极浅红底色
\definecolor{njugray}{HTML}{4A4A4A}         % VIS 辅助深灰
\definecolor{njulightgray}{HTML}{F5F5F7}    % 浅灰底色
\definecolor{njuink}{HTML}{1F2329}          % 正文深墨色

% ---------- 图形、TikZ 与绘图宏包 ----------
\RequirePackage{graphicx}
\RequirePackage{tikz}
\usetikzlibrary{calc,positioning,shapes.geometric,arrows.meta,backgrounds,fit}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\RequirePackage{eso-pic}

% ---------- 三级自适应校徽与校名系统 ----------
\newif\ifnjureport@hasvisual
\njureport@hasvisualfalse
\ifnjureport@novisual
  % 用户强制禁用 njuvisual，使用内置 TikZ 兜底校徽
\else
  \IfFileExists{njuvisual.sty}{%
    \RequirePackage{njuvisual}%
    \njureport@hasvisualtrue
  }{}
\fi

% 自定义图片路径接口
\newcommand*{\nju@logofile}{}
\newcommand*{\njulogofile}[1]{\gdef\nju@logofile{#1}}

% 内置 TikZ 矢量兜底校徽（盾形轮廓 + 雪松 + 书本 + 1902）
% 参数：#1=颜色, #2=宽度, #3=高度（支持 ! 等比缩放）
\newcommand{\njufallbackemblem}[3][njupurple]{%
  \resizebox{#2}{#3}{%
    \begin{tikzpicture}[x=1cm,y=1cm]
      % 外盾形轮廓
      \path[fill=#1]
        (0,1.65) .. controls (0.65,1.65) and (1.15,1.42) .. (1.28,1.25)
        .. controls (1.22,0.10) and (0.85,-1.05) .. (0,-1.65)
        .. controls (-0.85,-1.05) and (-1.22,0.10) .. (-1.28,1.25)
        .. controls (-1.15,1.42) and (-0.65,1.65) .. (0,1.65) -- cycle;
      % 内部白色镂空盾域
      \path[fill=white]
        (0,1.48) .. controls (0.56,1.48) and (1.00,1.28) .. (1.11,1.13)
        .. controls (1.05,0.08) and (0.72,-0.92) .. (0,-1.45)
        .. controls (-0.72,-0.92) and (-1.05,0.08) .. (-1.11,1.13)
        .. controls (-1.00,1.28) and (-0.56,1.48) .. (0,1.48) -- cycle;
      % 内盾线框
      \path[draw=#1,line width=1.1pt]
        (0,1.38) .. controls (0.51,1.38) and (0.91,1.20) .. (1.01,1.06)
        .. controls (0.96,0.08) and (0.65,-0.83) .. (0,-1.33)
        .. controls (-0.65,-0.83) and (-0.96,0.08) .. (-1.01,1.06)
        .. controls (-0.91,1.20) and (-0.51,1.38) .. (0,1.38) -- cycle;
      % 中央雪松剪影（象征坚韧常青）
      \fill[#1] (0,1.18) -- (0.20,0.82) -- (0.09,0.82)
        -- (0.33,0.48) -- (0.15,0.48)
        -- (0.46,0.10) -- (0.20,0.10)
        -- (0.56,-0.28) -- (0.07,-0.28)
        -- (0.07,-0.50) -- (-0.07,-0.50)
        -- (-0.07,-0.28) -- (-0.56,-0.28)
        -- (-0.20,0.10) -- (-0.46,0.10)
        -- (-0.15,0.48) -- (-0.33,0.48)
        -- (-0.09,0.82) -- (-0.20,0.82) -- cycle;
      % 书本造型与 1902 建校纪年
      \path[draw=#1,line width=1.1pt,fill=white]
        (-0.52,-0.60) .. controls (-0.26,-0.54) and (-0.08,-0.58) .. (0,-0.66)
        .. controls (0.08,-0.58) and (0.26,-0.54) .. (0.52,-0.60)
        -- (0.56,-0.92) .. controls (0.26,-0.85) and (0.08,-0.89) .. (0,-0.97)
        .. controls (-0.08,-0.89) and (-0.26,-0.85) .. (-0.56,-0.92) -- cycle;
      \draw[#1,line width=0.9pt] (0,-0.66) -- (0,-0.97);
      \node[text=#1,font=\bfseries\scriptsize] at (0,-1.13) {1902};
    \end{tikzpicture}%
  }%
}

% 内置校名兜底排版
\newcommand{\njufallbackname}[3][njupurple]{%
  \resizebox{#2}{#3}{%
    \begin{tikzpicture}
      \node[inner sep=0pt,align=left,text=#1] {%
        {\fontsize{22}{24}\selectfont\heiti\bfseries 南\hspace{0.12em}京\hspace{0.12em}大\hspace{0.12em}学}\\[-2pt]
        {\fontsize{8.5}{10}\selectfont\sffamily\bfseries NANJING UNIVERSITY}%
      };
    \end{tikzpicture}%
  }%
}

% 统一对外校徽渲染接口：\njurenderemblem{width}{height}
\newcommand{\njurenderemblem}[2]{%
  \ifdefempty{\nju@logofile}{%
    \ifnjureport@hasvisual
      \ifdefempty{\njureport@dept}{%
        \njuemblem{#1}{#2}%
      }{%
        \edef\nju@tmpcmd{\noexpand\njuemblem[department=\njureport@dept]{#1}{#2}}%
        \nju@tmpcmd
      }%
    \else
      \njufallbackemblem[njupurple]{#1}{#2}%
    \fi
  }{%
    \IfFileExists{\nju@logofile}{%
      \includegraphics[width=#1,height=#2,keepaspectratio]{\nju@logofile}%
    }{%
      \njufallbackemblem[njupurple]{#1}{#2}%
    }%
  }%
}

% 统一对外校名渲染接口：\njurendername{width}{height}
\newcommand{\njurendername}[2]{%
  \ifnjureport@hasvisual
    \njuname{#1}{#2}%
  \else
    \njufallbackname[njupurple]{#1}{#2}%
  \fi
}

% ---------- 页眉与页脚（fancyhdr） ----------
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}

\fancypagestyle{njuplain}{%
  \fancyhf{}%
  \fancyhead[L]{\small\color{njugray}\textbf{南京大学}\;\textcolor{njupurple}{|}\;\nju@reporttype}%
  \fancyhead[R]{\small\color{njugray}\nouppercase{\leftmark}}%
  \fancyfoot[L]{\footnotesize\color{njugray}\textit{诚朴雄伟\;\textperiodcentered\;励学敦行}}%
  \fancyfoot[R]{\footnotesize\color{njugray}第\;\textcolor{njupurple}{\textbf{\thepage}}\;页\;/\;共\;\pageref{LastPage}\;页}%
  \renewcommand{\headrulewidth}{0.7pt}%
  \renewcommand{\headrule}{\hbox to\headwidth{\color{njupurple}\leaders\hrule height \headrulewidth\hfill}}%
  \renewcommand{\footrulewidth}{0.4pt}%
  \renewcommand{\footrule}{\hbox to\headwidth{\color{njupurpleborder}\leaders\hrule height \footrulewidth\hfill}}%
}
\pagestyle{njuplain}
\renewcommand{\sectionmark}[1]{\markboth{\thesection\;\;#1}{}}

% ---------- 可选背景淡水印 ----------
\ifnjureport@watermark
  \AddToShipoutPictureBG{%
    \ifnum\value{page}>1
      \begin{tikzpicture}[remember picture,overlay]
        \node[
          rotate=32,
          text=njupurple,
          opacity=0.045,
          align=center,
          font=\sffamily\bfseries\fontsize{28}{34}\selectfont
        ] at (current page.center) {南京大学\quad NANJING UNIVERSITY\\[-2pt]\fontsize{16}{20}\selectfont 诚朴雄伟\;\textperiodcentered\;励学敦行\;\textperiodcentered\;1902};
      \end{tikzpicture}%
    \fi
  }
\fi

% ---------- 章节标题与目录样式 ----------
\RequirePackage{titlesec}
\RequirePackage{titletoc}

\titleformat{\section}
  {\Large\bfseries\heiti\color{njupurple}}
  {\colorbox{njupurple}{\makebox[1.8em][c]{\color{white}\thesection}}\hspace{0.6em}}
  {0pt}
  {}
  [\vspace{3pt}{\color{njupurpleborder}\titlerule[0.8pt]}]
\titlespacing*{\section}{0pt}{18pt plus 4pt minus 2pt}{10pt plus 2pt minus 2pt}

\titleformat{\subsection}
  {\large\bfseries\heiti\color{njupurpledark}}
  {\thesubsection}
  {0.7em}
  {}
\titlespacing*{\subsection}{0pt}{14pt plus 3pt minus 2pt}{6pt plus 2pt}

\titleformat{\subsubsection}
  {\normalsize\bfseries\heiti\color{njuink}}
  {\thesubsubsection}
  {0.6em}
  {}
\titlespacing*{\subsubsection}{0pt}{10pt plus 2pt minus 1pt}{4pt plus 1pt}

\renewcommand{\contentsname}{目\quad 录}
\titlecontents{section}[0em]
  {\addvspace{6pt}\bfseries\heiti\color{njupurple}}
  {\contentslabel{1.8em}}
  {}
  {\titlerule*[0.6pc]{.}\contentspage}
\titlecontents{subsection}[1.8em]
  {\addvspace{2pt}\small\color{njuink}}
  {\contentslabel{2.4em}}
  {}
  {\titlerule*[0.6pc]{.}\contentspage}

% ---------- 数学、表格、列表与图表标题 ----------
\RequirePackage{amsmath,amssymb,amsthm,bm}
\RequirePackage{booktabs,tabularx,multirow,array}
\RequirePackage{enumitem}
\RequirePackage{caption,subcaption,float}

\setlist[itemize]{itemsep=3pt,parsep=0pt,topsep=4pt,label=\textcolor{njupurple}{\textbullet}}
\setlist[enumerate]{itemsep=3pt,parsep=0pt,topsep=4pt,label=\textcolor{njupurple}{\bfseries\arabic*.}}

\DeclareCaptionFont{njupurplefont}{\color{njupurple}\bfseries\heiti}
\captionsetup{
  font=small,
  labelfont=njupurplefont,
  labelsep=quad
}

% 表头浅紫高亮辅助命令
\newcommand{\njutablehead}{\rowcolor{njupurplelight}}

% 中文定理环境
\theoremstyle{definition}
\newtheorem{definition}{定义}[section]
\newtheorem{theorem}{定理}[section]
\newtheorem{lemma}[theorem]{引理}
\newtheorem{proposition}[theorem]{命题}
\newtheorem{remark}{注}[section]

% ---------- 彩色信息卡片环境（tcolorbox） ----------
\RequirePackage{tcolorbox}
\tcbuselibrary{skins,breakable}

\newtcolorbox{njubox}[1][核心要点]{
  enhanced,
  breakable,
  colback=njupurplelight,
  colframe=njupurple,
  colbacktitle=njupurple,
  coltitle=white,
  fonttitle=\bfseries\heiti,
  title={#1},
  boxrule=0.8pt,
  arc=3pt,
  top=7pt,bottom=7pt,left=10pt,right=10pt,
  toptitle=4pt,bottomtitle=4pt
}

\newtcolorbox{njutip}[1][技术提示]{
  enhanced,
  breakable,
  colback=njupinelight,
  colframe=njupine,
  colbacktitle=njupine,
  coltitle=white,
  fonttitle=\bfseries\heiti,
  title={#1},
  boxrule=0.8pt,
  arc=3pt,
  top=7pt,bottom=7pt,left=10pt,right=10pt,
  toptitle=4pt,bottomtitle=4pt
}

\newtcolorbox{njuwarn}[1][风险与注意]{
  enhanced,
  breakable,
  colback=njuredlight,
  colframe=njured,
  colbacktitle=njured,
  coltitle=white,
  fonttitle=\bfseries\heiti,
  title={#1},
  boxrule=0.8pt,
  arc=3pt,
  top=7pt,bottom=7pt,left=10pt,right=10pt,
  toptitle=4pt,bottomtitle=4pt
}

\newtcolorbox{njusummary}[1][阶段摘要]{
  enhanced,
  breakable,
  colback=njugoldlight,
  colframe=njugold,
  borderline west={3.5pt}{0pt}{njugold},
  boxrule=0.5pt,
  arc=2pt,
  fonttitle=\bfseries\heiti\color{njupurpledark},
  colbacktitle=njugoldlight,
  attach title to upper={\par\vspace{3pt}},
  title={#1},
  top=8pt,bottom=8pt,left=11pt,right=10pt
}

% ---------- 代码高亮（listings，兼容 XeLaTeX UTF-8 中文注释） ----------
\RequirePackage{listings}
\lstdefinestyle{njucode}{
  backgroundcolor=\color{njulightgray},
  basicstyle=\ttfamily\small\color{njuink},
  keywordstyle=\color{njupurple}\bfseries,
  commentstyle=\color{njupine}\itshape,
  stringstyle=\color{njublue},
  numberstyle=\tiny\color{njugray},
  numbers=left,
  numbersep=8pt,
  frame=leftline,
  framerule=2.5pt,
  rulecolor=\color{njupurple},
  breaklines=true,
  breakatwhitespace=false,
  keepspaces=true,
  columns=flexible,
  extendedchars=false,
  showstringspaces=false,
  tabsize=4,
  xleftmargin=14pt,
  aboveskip=8pt,
  belowskip=8pt
}
\lstset{style=njucode}
\renewcommand{\lstlistingname}{代码}

% ---------- 算法伪代码（algorithm2e 中文化） ----------
\RequirePackage[ruled,linesnumbered,vlined]{algorithm2e}
\SetAlgorithmName{算法}{算法}{算法列表}
\SetKwInput{KwIn}{输入}
\SetKwInput{KwOut}{输出}
\SetKwIF{If}{ElseIf}{Else}{如果}{那么}{否则如果}{否则}{结束}
\SetKwFor{For}{对于}{执行}{结束}
\SetKwFor{While}{当}{执行}{结束}
\SetKw{KwRet}{返回}

% ---------- 参考文献（natbib） ----------
\RequirePackage[numbers,sort&compress]{natbib}
\renewcommand{\bibsection}{\section{\refname}}

% ---------- 报告元信息用户接口 ----------
\newcommand*{\nju@reporttype}{项目进展与技术报告}
\newcommand*{\nju@reporttitle}{南京大学项目报告标题}
\newcommand*{\nju@reportsubtitle}{}
\newcommand*{\nju@projectname}{示例研发项目}
\newcommand*{\nju@projectid}{NJU-PROJ-2026-001}
\newcommand*{\nju@department}{计算机科学与技术系}
\newcommand*{\nju@campus}{仙林校区}
\newcommand*{\nju@advisor}{指导教师}
\newcommand*{\nju@reportdate}{\today}
\newcommand*{\nju@authorname}{汇报人}
\newcommand*{\nju@studentid}{202600000}
\newcommand*{\nju@teaminfo}{}

\newcommand*{\reporttype}[1]{\gdef\nju@reporttype{#1}}
\newcommand*{\reporttitle}[1]{\gdef\nju@reporttitle{#1}}
\newcommand*{\reportsubtitle}[1]{\gdef\nju@reportsubtitle{#1}}
\newcommand*{\projectname}[1]{\gdef\nju@projectname{#1}}
\newcommand*{\projectid}[1]{\gdef\nju@projectid{#1}}
\newcommand*{\department}[1]{\gdef\nju@department{#1}}
\newcommand*{\campus}[1]{\gdef\nju@campus{#1}}
\newcommand*{\advisor}[1]{\gdef\nju@advisor{#1}}
\newcommand*{\reportdate}[1]{\gdef\nju@reportdate{#1}}
\newcommand*{\authorname}[1]{\gdef\nju@authorname{#1}}
\newcommand*{\studentid}[1]{\gdef\nju@studentid{#1}}
\newcommand*{\teaminfo}[1]{\gdef\nju@teaminfo{#1}}

% 封面信息表渲染辅助
\newcommand{\nju@coverinfo}{%
  \renewcommand{\arraystretch}{1.45}%
  \begin{tabular}{@{}>{\heiti\bfseries\color{njupurple}}l@{\hspace{1.2em}}l@{}}
    \ifdefempty{\nju@projectname}{}{项目名称 & \nju@projectname \\}
    \ifdefempty{\nju@projectid}{}{项目编号 & \nju@projectid \\}
    \ifdefempty{\nju@department}{}{所属院系 & \nju@department \\}
    \ifdefempty{\nju@campus}{}{所在校区 & \nju@campus \\}
    \ifdefempty{\nju@teaminfo}{%
      报告撰写 & \nju@authorname\ifdefempty{\nju@studentid}{}{（学号：\nju@studentid）} \\
    }{%
      \nju@teaminfo
    }
    \ifdefempty{\nju@advisor}{}{指导教师 & \nju@advisor \\}
    完成日期 & \nju@reportdate \\
  \end{tabular}%
}

% ---------- 封面生成（支持 classic / modern 双风格） ----------
\newcommand{\makenjucover}{%
  \thispagestyle{empty}%
  \ifdefstring{\njureport@cover}{modern}{%
    % ===== 现代侧栏风格封面 =====
    \begin{tikzpicture}[remember picture,overlay]
      % 左侧南大紫视觉竖栏
      \fill[njupurple] (current page.north west) rectangle ([xshift=2.2cm]current page.south west);
      % 竖栏右侧流金细线
      \fill[njugold] ([xshift=2.2cm]current page.north west) rectangle ([xshift=2.34cm]current page.south west);
      % 竖栏底部白色 1902 标识
      \node[anchor=south,text=white,font=\sffamily\bfseries\large] at ([xshift=1.1cm,yshift=1.4cm]current page.south west) {1902};
      \node[anchor=south,text=njugold,font=\scriptsize] at ([xshift=1.1cm,yshift=2.0cm]current page.south west) {NJU};
    \end{tikzpicture}%
    \vspace*{0.6cm}
    \noindent\hspace*{1.0cm}%
    \begin{minipage}{\dimexpr\textwidth-1.0cm\relax}
      \begin{flushleft}
        \begin{tabular}{@{}c@{\hspace{0.9em}}c@{}}
          \raisebox{-0.42\height}{\njurenderemblem{1.55cm}{!}} &
          \raisebox{-0.35\height}{\njurendername{4.6cm}{!}}
        \end{tabular}

        \vspace{1.4cm}
        \colorbox{njupurplelight}{\color{njupurple}\bfseries\heiti\;\nju@reporttype\;}

        \vspace{0.6cm}
        {\fontsize{23}{31}\selectfont\heiti\bfseries\color{njuink}\nju@reporttitle\par}
        \ifdefempty{\nju@reportsubtitle}{}{%
          \vspace{0.35cm}
          {\Large\color{njugray}\nju@reportsubtitle\par}
        }

        \vspace{0.8cm}
        {\color{njupurple}\rule{4.5cm}{2pt}}{\color{njugold}\rule{2.0cm}{2pt}}

        \vspace{1.8cm}
        \begin{tcolorbox}[
          enhanced,
          colback=njulightgray,
          colframe=njupurpleborder,
          borderline west={3pt}{0pt}{njupurple},
          boxrule=0.5pt,
          arc=3pt,
          top=10pt,bottom=10pt,left=14pt,right=14pt
        ]
          \nju@coverinfo
        \end{tcolorbox}
      \end{flushleft}
    \end{minipage}
    \vfill
    \noindent\hspace*{1.0cm}%
    {\small\color{njugray}\textit{诚朴雄伟\;\textperiodcentered\;励学敦行}\hfill \textcolor{njupurple}{\textbf{南京大学}} \textperiodcentered\ \nju@campus}
  }{%
    % ===== 经典居中风格封面（默认） =====
    \begin{tikzpicture}[remember picture,overlay]
      \fill[njupurple] (current page.north west) rectangle ([yshift=-0.55cm]current page.north east);
      \fill[njugold] ([yshift=-0.55cm]current page.north west) rectangle ([yshift=-0.65cm]current page.north east);
      \fill[njupurple] (current page.south west) rectangle ([yshift=0.35cm]current page.south east);
    \end{tikzpicture}%
    \begin{center}
      \vspace*{0.8cm}
      \njurendername{6.2cm}{!}

      \vspace{0.55cm}
      \njurenderemblem{2.6cm}{!}

      \vspace{0.75cm}
      {\large\heiti\bfseries\color{njupurple}\nju@reporttype}

      \vspace{0.4cm}
      {\color{njupurple}\rule{0.72\textwidth}{1.5pt}}\\[-5pt]
      {\color{njugold}\rule{0.42\textwidth}{0.9pt}}

      \vspace{0.85cm}
      {\fontsize{22}{30}\selectfont\heiti\bfseries\color{njuink}\nju@reporttitle\par}
      \ifdefempty{\nju@reportsubtitle}{}{%
        \vspace{0.35cm}
        {\large\color{njugray}\nju@reportsubtitle\par}
      }

      \vspace{1.6cm}
      \nju@coverinfo

      \vfill
      {\color{njupurpleborder}\rule{0.5\textwidth}{0.6pt}}\\[6pt]
      {\small\color{njupurple}\bfseries 诚 朴 雄 伟 \quad\textperiodcentered\quad 励 学 敦 行}\\[2pt]
      {\footnotesize\color{njugray}NANJING UNIVERSITY \textperiodcentered\ EST.\ 1902}
    \end{center}
  }%
  \clearpage
  \pagenumbering{Roman}
  \setcounter{page}{1}
}

% ---------- 摘要与目录 ----------
\newenvironment{njuabstract}[1]{%
  \def\nju@keywords{#1}%
  \begin{tcolorbox}[
    enhanced,
    breakable,
    colback=njupurplelight,
    colframe=njupurple,
    borderline north={2.5pt}{0pt}{njupurple},
    boxrule=0.6pt,
    arc=3pt,
    top=10pt,bottom=10pt,left=12pt,right=12pt
  ]
  \begin{center}
    {\large\heiti\bfseries\color{njupurple}摘\quad 要}
  \end{center}
  \vspace{2pt}
  \noindent\ignorespaces
}{%
  \ifdefempty{\nju@keywords}{}{%
    \par\vspace{8pt}\noindent{\heiti\bfseries\color{njupurple}关键词：}\nju@keywords
  }%
  \end{tcolorbox}
  \vspace{6pt}
}

\newcommand{\makenjutoc}{%
  \tableofcontents
  \clearpage
  \pagenumbering{arabic}
  \setcounter{page}{1}
}

% ---------- hyperref（置于宏包加载末尾） ----------
\RequirePackage[
  colorlinks=true,
  linkcolor=njupurple,
  citecolor=njublue,
  urlcolor=njupurple,
  bookmarksnumbered=true,
  pdfborder={0 0 0}
]{hyperref}

\endinput
