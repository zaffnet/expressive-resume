\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{Expressive}[2024/08/10 Base Class for Expressive Resumes/Cover Letters]

\newcommand{\sectionfont}{\fontsize{13}{15.6}\selectfont} % Slightly bigger than normal
\newcommand{\subsectionfont}{\fontsize{11}{13.2}\selectfont} % Slightly smaller than section
\newcommand{\normaltextfont}{\fontsize{10}{12}\selectfont} % Base text



\LoadClass[letterpaper]{article}

\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{fontawesome5}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{enumitem}

\RequirePackage{array}
\newcolumntype{L}[1]
{>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}p{#1}}
\newcolumntype{C}[1]
{>{\centering\let\newline\\\arraybackslash\hspace{0pt}}p{#1}}
\newcolumntype{R}[1]
{>{\raggedleft\let\newline\\\arraybackslash\hspace{0pt}}p{#1}}
\RequirePackage{multirow}


\RequirePackage[colorlinks]{hyperref}
\definecolor{linkcolour}{rgb}{0,0.0,0.0}
\definecolor{citecolour}{rgb}{0.0, 0.2, 0.6}
\hypersetup{
    colorlinks,
    breaklinks,
    urlcolor=linkcolour,  % Color them black
    linkcolor=linkcolour,  % Color them black
    citecolor=citecolour
}


% All vertical spacing comes from these four lengths.
\newlength{\sectiongap}
\newlength{\headinggap}
\newlength{\entrygap}
\newlength{\bulletgap}
\setlength{\sectiongap}{8pt}
\setlength{\headinggap}{2pt}
\setlength{\entrygap}{5pt}
\setlength{\bulletgap}{2pt}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}

% The section heading already sets the gap before the first entry.
\newcommand{\startentry}{\par\if@nobreak\else\addvspace{\entrygap}\fi}

\setlist{nosep}


\RequirePackage{titlesec}

\titleformat{\section}
  {\color{blue}\sectionfont\bfseries\scshape\raggedright}
  {}
  {0em}
  {}

\titlespacing*{\section}{0pt}{\sectiongap}{\headinggap}


% Subsection Formatting (slightly smaller)
\titleformat{\subsection}
{\subsectionfont\scshape\raggedright}  % reduced from default (which is often \large)
{}
{0em}
{}
[]
\titlespacing{\subsection}
{0pt}
{0pt}
{0pt}
[0pt]


%% Add support for commands with named arguments
\RequirePackage{keycommand}
% patch by Joseph Wright ("bug in the definition of \ifcommandkey (2010/04/27 v3.1415)"),
% https://tex.stackexchange.com/a/35794/
\begingroup
\makeatletter
\catcode`\/=8 %
\@firstofone
{
\endgroup
\renewcommand{\ifcommandkey}[1]{%
\csname @\expandafter \expandafter \expandafter
\expandafter \expandafter \expandafter \expandafter
\kcmd@nbk \commandkey {#1}//{first}{second}//oftwo\endcsname
}
}

%% ----- Custom Commands -----
% Contact Information
\newcommand{\nametitle}[2]{%
    { \huge #1 {#2} }\\
}

\newcommand{\contactseparator}{\hspace{3pt}·\hspace{4pt}}

\newcommand{\email}[1]{\faIcon{envelope} \href{mailto:#1}{#1}}
% The number must include its country code. The link keeps only the digits and the plus sign.
\ExplSyntaxOn
\tl_new:N \l__expressive_phone_tl
\newcommand{\phone}[1]{
  \tl_set:Ne \l__expressive_phone_tl {#1}
  \regex_replace_all:nnN { [^+0-9] } { } \l__expressive_phone_tl
  \faIcon{phone-alt} \c_space_tl
  \exp_args:Ne \href { tel \c_colon_str \l__expressive_phone_tl } {#1}
}
\ExplSyntaxOff
\newcommand{\github}[1]{\faIcon{github} \href{https://github.com/#1/}{#1}}
\newcommand{\linkedin}[1]{\faIcon{linkedin} \href{https://linkedin.com/in/#1/}{#1}}
\newcommand{\location}[1]{\faIcon{map-marker-alt} #1}


\newcommand{\kaggle}[1]{\faIcon{kaggle} \href{https://www.kaggle.com/#1/code/}{#1}}

\newcommand{\webpage}[1]{\faIcon{globe} \href{https://#1}{#1}}

% Experience/Achievements
\newcommand{\equivalent}{\textnormal{\textsc{equivalent}}}
\newcommand{\honors}[1]{\textnormal{\emph{#1}}}
\newcommand{\roletitle}[1]{\textbf{#1}}
\newcommand{\tech}[1]{{{\color{Brown}{\fontseries{sb}\selectfont{#1}}}}}
\newcommand{\tenure}[1]{\textsc{#1}}

\setlist[itemize]{label=\raisebox{0.2ex}{\small$\bullet$}, labelindent=0pt, labelsep=0.4em, leftmargin=*}

\newcommand{\achievement}[1]{%
  \par\addvspace{\bulletgap}%
  {\normaltextfont
    \begin{itemize}
      \item #1
    \end{itemize}
  }%
}

\newcommand{\achievementSkill}[1]{%
  \par\if@nobreak\else\addvspace{\bulletgap}\fi
  {\normaltextfont\noindent\ignorespaces #1\par}%
}


\newcommand{\project}[3]{%
  \startentry
  \noindent{\subsectionfont\bfseries #1\hfill #2}\par
  #3%
}


\newcommand{\role}[4]{%
  \startentry
  \noindent
  % Box 1: Left-aligned. 
  % \rlap prints this box but makes it take up 0 width,
  % so the cursor stays at the left margin.
  \rlap{\makebox[\linewidth][l]{{\subsectionfont\bfseries\selectfont{#1}}}}%
  %
  % Box 2: Center-aligned.
  % This is also in an \rlap. It prints #2 at the exact
  % center of the page. The cursor stays at the left margin.
  \rlap{\makebox[\linewidth][c]{{\subsectionfont\bfseries\selectfont{#2}}}}%
  %
  % Box 3: Right-aligned.
  % This is the final box, not in an \rlap. It prints #3
  % at the right margin and properly moves the cursor
  % to the next line.
  \makebox[\linewidth][r]{{\subsectionfont\bfseries\selectfont{#3}}}\par
  %
  % The description text below
  #4%
}



\newcommand{\mooc}[4]{

 \noindent\begin{tabular*}{\linewidth}{@{}l@{\extracolsep{\fill}}r@{}}
{

\href{#1}{{\subsectionfont\bfseries{\selectfont{#2}}} \contactseparator{\normaltextfont{#3} \tech{\ExternalLink}}} } & {\subsectionfont\bfseries\selectfont{#4}}\\
  \end{tabular*}\par
  \vspace{2pt}
}


\newcommand{\experience}[1]{%

    #1
}

