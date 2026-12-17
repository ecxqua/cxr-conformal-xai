\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\LoadClass[11pt,twoside]{article}

\usepackage{cmap}
\usepackage[mono=false]{libertine}
\usepackage[defaultsans]{opensans}

\usepackage[T2A]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[english,russian]{babel}
\usepackage[useregional]{datetime2}
\usepackage{tikz}

\usepackage[papersize={200mm,265mm},twoside,
inner=17mm,outer=15mm,top=10mm,bottom=10mm,headsep=4mm,footskip=9mm,
includehead,includefoot,showcrop]{geometry}

\usepackage[unicode,colorlinks=true,urlcolor=blue,linkcolor=blue,citecolor=blue]{hyperref}
\urlstyle{same}

\usepackage{graphicx}
\DeclareGraphicsExtensions{.pdf,.png,.jpg}

\usepackage{ifpdf}
\let\openbox\undefined
\usepackage{amsfonts,amssymb,amscd,amsmath,amsthm}
\usepackage[libertine]{newtxmath}
\usepackage{mathrsfs}
\usepackage{epsf}

\usepackage{textcase}
\usepackage{tabularx}
\usepackage{indentfirst}
\usepackage{soulutf8}
\usepackage{enumitem}
\usepackage{xstring}
\setlist{nosep}

\usepackage[compact,small,raggedright]{titlesec}
\titlelabel{\thetitle.\quad}

\usepackage[backend=biber,style=ieee,dashed=false,citestyle=numeric-comp]{biblatex}

\def\@doi{10.18255/1818-1015-\maisyear-\maisnumber-\arabic{maisfirstpage}-\arabic{maislastpage}}

\newcounter{maisfirstpage}
\newcounter{maislastpage}

\usepackage{fancyhdr}

\gdef\maisauthors{}
\gdef\maistitle{}

\fancypagestyle{title}{
  \fancyhead{}
  \renewcommand{\headrulewidth}{0pt}
  \fancyfoot{}
  \fancyfoot[C]{\small\sf \thepage}
}
\fancypagestyle{main}{
  \fancyhead{}
  \fancyhead[CE]{\footnotesize\sf\foreignlanguage{english}{\maisauthors}}
  \fancyhead[CO]{\footnotesize\sf\foreignlanguage{english}{\maistitle}}
  \renewcommand{\headrulewidth}{0.4pt}
  \fancyfoot{}
  \fancyfoot[C]{\small\sf \thepage}
}
\fancypagestyle{special}{
  \fancyhead{}
  \fancyhead[CE]{}
  \fancyhead[CO]{}
  \renewcommand{\headrulewidth}{0pt}
  \fancyfoot{}
  \fancyfoot[C]{\small\sf \thepage}
}

\widowpenalty=10000
\clubpenalty=10000
\raggedbottom

\gdef\maisvolume{??}
\gdef\maisnumber{??}
\gdef\maisyear{20??}
\gdef\maisrubricru{}
\gdef\maisrubricen{}
\gdef\maisreceived{000-01-01}
\gdef\maisafterrevision{000-01-01}
\gdef\maisaccepted{000-01-01}
\gdef\maisarticletyperu{Научная статья}
\gdef\maisarticletypeen{Research article}

\setlength{\textfloatsep}{10pt}

% Подписи
\addto\captionsenglish{\renewcommand{\figurename}{Fig.}}
\long\def\@makemaiscaption#1#2{%
  \begin{otherlanguage}{#1}%
    \textbf{\csname fnum@\@captype\endcsname.} #2%
  \end{otherlanguage}%
}
\renewcommand{\caption}[2][]{%
  \par
  \ifx\@captype\@undefined
    \@latex@error{\noexpand\caption outside float}\@ehd
    \expandafter\@gobble
  \else
    \refstepcounter\@captype
    \expandafter\@firstofone
  \fi
  \begingroup
  \@parboxrestore
  \if@minipage\@setminipage\fi
  \footnotesize\sf
  \ifstrempty{#1}{%
    \begin{minipage}[t]{\textwidth}\centering
      \@makemaiscaption{english}{#2}
    \end{minipage}
  }{%
    \hfill
    \begin{minipage}[t]{0.45\textwidth}\centering
      \@makemaiscaption{english}{#2}
    \end{minipage}
    \hfill
    \begin{minipage}[t]{0.45\textwidth}\centering
      \@makemaiscaption{russian}{#1}
    \end{minipage}
    \hfill
  }%
  \par%
  \endgroup%
}

\AtBeginDocument{
  \InputIfFileExists{../journal-metadata.tex}{}{}
  \InputIfFileExists{editor-metadata.tex}{}{}
  \InputIfFileExists{article-first-page.inc}{}{\setcounter{maisfirstpage}{1}}
  \setcounter{page}{\arabic{maisfirstpage}}
  \InputIfFileExists{article-title-page.tex}{}{}
  \pagestyle{main}
}

\AtEndDocument{
  \renewcommand{\refname}{References}
  \selectlanguage{english}
  \sloppy
  \hyphenpenalty 10000
  \exhyphenpenalty 10000
  \printbibliography
  \clearpage
  \addtocounter{page}{-1}
  \immediate\write\@auxout{\string\setcounter{maislastpage}{\thepage}}
  \addtocounter{page}{1}
}
