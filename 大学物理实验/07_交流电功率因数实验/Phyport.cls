\ProvidesClass{Phyport}
\LoadClass{ctexart}
\RequirePackage{graphicx}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{tikz}
\RequirePackage{geometry, titlesec, fancyhdr}
\RequirePackage{listings, cncolours}
\RequirePackage{indentfirst, enumitem, zhnumber}
\RequirePackage{fontspec, stackengine}
\RequirePackage{silence}
\WarningFilter{latexfont}{Some font shapes}
\WarningFilter{latexfont}{Font shape}

% 设置版式
\linespread{1.2}
\geometry{top=1in,bottom=1in,left=1.91cm,right=1.91cm}

% 设置标题和字体格式
\setCJKmainfont[ItalicFont={KaiTi},BoldFont={SimHei}]{SimSun}
\setmonofont{Courier New}
\setCJKfamilyfont{KaiTi}[AutoFakeBold=2.5]{KaiTi}

% 伪粗宋体
\newCJKfontfamily\fakeboldsong{SimSun}[AutoFakeBold = 2.5]
\newcommand{\fbsong}[1]{{\fakeboldsong\bfseries #1}}

% 伪粗仿宋体
\newCJKfontfamily\fakeboldfangsong{FangSong}[AutoFakeBold = 2.5]
\newcommand{\fbfangsong}[1]{{\fakeboldfangsong\bfseries #1}}

\setcounter{secnumdepth}{3}
\renewcommand\thesection{\zhnumber{\arabic{section}}、\hspace{-5.53mm}}
\renewcommand\thesubsection{\arabic{subsection}.\hspace{-2.415mm}}
\renewcommand\thesubsubsection{(\arabic{subsubsection})}
\setlist[enumerate,1]{label=(\arabic*)}
\setlist[enumerate,2]{label=\alph*.}
\titleformat*{\section}{\Large\bfseries}
\titleformat*{\subsection}{\large\fakeboldsong\bfseries}
\titleformat*{\subsubsection}{\normalsize}

% 代码格式和颜色定义
\colorlet{keyword}{松花绿}
\colorlet{comment}{漆黑!50}
\colorlet{emph1}{靛蓝}
\colorlet{emph2}{琥珀}
\lstset{
  frame=tb,
  framerule=0.5pt,
  numbers=none,
  breaklines=true,
  breakatwhitespace=true,
  keywordstyle = \bfseries\color{keyword},
  commentstyle = \itshape\color{comment},
  emphstyle    = [1]\itshape\color{emph1},
  emphstyle    = [2]\color{emph2},
  basicstyle   = {\small\ttfamily},
}

% 封面信息命令（提供空默认值，防止未填写时报错）
\def\@exname{}
\def\@extable{}
\def\@instructor{}
\def\@class{}
\def\@name{}
\def\@stuid{}
\def\@nyear{}
\def\@nmonth{}
\def\@nday{}
\def\@nweekday{}
\def\@daypart{上/下午}
\def\@redate{}
\def\@resitu{}

\newcommand\exname[1]{\def\@exname{#1}}
\newcommand\extable[1]{\def\@extable{#1}}
\newcommand\instructor[1]{\def\@instructor{#1}}

\newcommand\class[1]{\def\@class{#1}}
\newcommand\name[1]{\def\@name{#1}}
\newcommand\stuid[1]{\def\@stuid{#1}}

\newcommand\nyear[1]{\def\@nyear{#1}}
\newcommand\nmonth[1]{\def\@nmonth{#1}}
\newcommand\nday[1]{\def\@nday{#1}}
\newcommand\nweekday[1]{\def\@nweekday{#1}}
\newcommand\daypart[1]{\def\@daypart{#1}}

\newcommand\redate[1]{\def\@redate{#1}}
\newcommand\resitu[1]{\def\@resitu{#1}}

\graphicspath{{figures/}{figure/}}

\pagestyle{plain}

% 下划线定义
\newcommand{\underlinetext}[2][3cm]{%
  \stackunder[0.2ex]{\makebox[#1][c]{#2}}{\rule{#1}{1pt}}%
}
\newcommand{\underlinetextwrap}[2][3cm]{%
  \stackunder[0.4ex]{\parbox[t]{#1}{\centering #2}}{\rule{#1}{1pt}}%
}

% 封面
\newcommand{\makecover}{
  \begin{center}
    \begin{center}
      \includegraphics[width=0.4\linewidth]{figures/浙江大学.pdf}
    \end{center}

    {\fontsize{36pt}{6pt}\selectfont \fbsong{物~理~实~验~报~告}}\\
    \vspace{12.65mm}
    \vspace{18.45mm}

    \Large
    \centering
    \renewcommand\arraystretch{2}
    \begin{tabular}{l@{}l}
      \fbsong{实验名称：} & \underlinetextwrap[85mm]{\@exname} \\
      \fbsong{实验桌号：} & \underlinetext[85mm]{\@extable} \\
      \fbsong{指导教师：} & \underlinetext[85mm]{\@instructor}
    \end{tabular}

    \vspace{18.45mm}
    \large
    \centering
    \renewcommand\arraystretch{2}
    \begin{tabular}{l@{}l}
      \fbsong{班级：} & \underlinetext[79.695mm]{\@class}  \\
      \fbsong{姓名：} & \underlinetext[79.695mm]{\@name}   \\
      \fbsong{学号：} & \underlinetext[79.695mm]{\@stuid}
    \end{tabular}

    \vspace{4.83mm}

    \begin{center}
      \large{\fbsong{实验日期：}\underlinetext[9.66mm]{\@nyear}\fbsong{年}\underlinetext[9.66mm]{\@nmonth}\fbsong{月}\underlinetext[9.66mm]{\@nday}\fbsong{日}\hspace{7.245mm}\fbsong{星期}\underlinetext[7.245mm]{\@nweekday}\fbsong{\@daypart}}\\
    \textcolor[gray]{0.4}{\small{（此处填实验选课系统内日期）}}\\
    \large{浙江大学物理实验教学中心}
    \end{center}
  \end{center}

  \vspace{4.2175mm}

  \begin{flushleft}
    \textcolor[gray]{0.4}{\normalsize{\fbsong{如有实验补做，补做日期：}}}\@redate \\
    \textcolor[gray]{0.4}{\normalsize{\fbsong{补做情况说明：}}}\@resitu
  \end{flushleft}
  \thispagestyle{plain}
  \newpage
}
\endinput
