\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{template}[2026/06/19 v1.6 biu-rya1 Assignment 04 Report Class]
\LoadClass[11pt,a4paper]{report}
\RequirePackage{iftex}
\RequireLuaTeX
\RequirePackage{fontspec}
\setmainfont{Latin Modern Roman}
\RequirePackage{polyglossia}
\setdefaultlanguage{english}
\setotherlanguage{hebrew}
\newfontfamily\hebrewfont[Script=Hebrew]{David}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\usetikzlibrary{arrows.meta,positioning}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\RequirePackage{hyperref}
\hypersetup{colorlinks=true,linkcolor=black,citecolor=black,urlcolor=blue}
\RequirePackage[backend=biber,style=ieee,sorting=none]{biblatex}
\RequirePackage[a4paper,margin=2.5cm]{geometry}
\RequirePackage{titlesec}
\titleformat{\chapter}{\normalfont\Large\bfseries}{\thechapter.}{1em}{}
\titlespacing*{\chapter}{0pt}{0pt}{20pt}
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}
\newcommand{\bannertext}{}
\newcommand{\setbanner}[1]{\renewcommand{\bannertext}{#1}}
\fancyhead[L]{\footnotesize\bannertext}
\fancyhead[R]{\footnotesize Team biu-rya1}
\fancyfoot[C]{\thepage}
\fancyfoot[L]{\small L07 -- AI Agents \& LLMs}
\fancyfoot[R]{\small Assignment 04}
\fancypagestyle{plain}{
  \fancyhf{}
  \fancyhead[L]{\footnotesize\bannertext}
  \fancyhead[R]{\footnotesize Team biu-rya1}
  \fancyfoot[C]{\thepage}
  \fancyfoot[L]{\small L07 -- AI Agents \& LLMs}
  \fancyfoot[R]{\small Assignment 04}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0.4pt}
}
\endinput
