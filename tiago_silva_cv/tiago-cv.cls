\NeedsTeXFormat{LaTeX2e}[1996/12/01]
\ProvidesClass{tiago-cv}[2026/06/20 Structured CV class for Tiago Silva]
\LoadClass{article}

\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage[a4paper,margin=1.0cm]{geometry}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{graphicx}
\RequirePackage{etoolbox}

% ATS: map glyphs to Unicode so extracted text (bullets, accents) is correct,
% and never hyphenate, so parsers do not read split words.
\input{glyphtounicode}
\pdfgentounicode=1
\hyphenpenalty=10000
\exhyphenpenalty=10000
\emergencystretch=3em

\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlist[itemize]{leftmargin=*, itemsep=0pt, parsep=0pt, topsep=1pt}
\pagenumbering{gobble}

\titleformat{\section}{\large\bfseries\uppercase}{}{0em}{}[\titlerule]
\titlespacing{\section}{0pt}{3pt}{2pt}

\makeatletter
\newcommand*{\cvname}[1]{\def\@cvname{#1}}
\newcommand*{\cvlocation}[1]{\def\@cvlocation{#1}}
\newcommand*{\cvphone}[1]{\def\@cvphone{#1}}
\newcommand*{\cvemail}[1]{\def\@cvemail{#1}}
\newcommand*{\cvlinkedin}[2]{\def\@cvlinkedin{\href{#1}{#2}}}
\newcommand*{\cvgithub}[2]{\def\@cvgithub{\href{#1}{#2}}}
\newcommand*{\cvphoto}[1]{\def\@cvphoto{#1}}

\def\@cvname{}
\def\@cvlocation{}
\def\@cvphone{}
\def\@cvemail{}
\def\@cvlinkedin{}
\def\@cvgithub{}
\def\@cvphoto{}

\newcommand{\makecvheader}{%
  \begin{tabularx}{\textwidth}{@{}p{2.6cm}X p{2.6cm}@{}}
    \ifstrempty{\@cvphoto}{}{%
      % Photo anchored at its original top-left; the enlarged image spills down and to the
      % right with zero layout impact (declared box stays the original 2.2cm x 2.035cm,
      % depth 0), so the centered title block does not move.
      \makebox[2.2cm][l]{\raisebox{-0.463cm}[2.035cm][0pt]{\includegraphics[width=2.7cm]{\@cvphoto}}}%
    } &
    \begin{minipage}[c]{\linewidth}
      \centering
      {\Huge \textbf{\@cvname}} \\
      \vspace{3pt}
      \@cvlocation \; | \; \@cvphone \; | \;
      \href{mailto:\@cvemail}{\@cvemail} \\
      \vspace{2pt}
      \@cvlinkedin \; | \; \@cvgithub
    \end{minipage}
    & {} \\
  \end{tabularx}
  \vspace{0.2cm}
}
\makeatother

\newcommand{\cvsection}[1]{\section{#1}}

\newcommand{\cvsubheading}[4]{%
  \vspace{2pt}
  \begin{tabular*}{\textwidth}{@{}l@{\extracolsep{\fill}}r@{}}
    \textbf{#1} & #2 \\
    \textit{#3} & \textit{#4} \\
  \end{tabular*}\vspace{1pt}
}

\newcommand{\cvprojectheading}[2]{%
  \vspace{2pt}
  \begin{tabular*}{\textwidth}{@{}l@{\extracolsep{\fill}}r@{}}
    \textbf{#1} & #2 \\
  \end{tabular*}\vspace{1pt}
}

% One-line entry: bold name, italic role, date on the right.
\newcommand{\cvoneline}[3]{%
  \par\vspace{2pt}\noindent\textbf{#1} \; | \; \textit{#2}\hfill\mbox{#3}\par
}

\endinput
