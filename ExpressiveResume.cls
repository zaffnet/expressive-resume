\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ExpressiveResume}[2024/12/03 Expressive Resume Template]



\LoadClass{Expressive}

\RequirePackage[letterpaper, margin=0.5in, footskip=16pt]{geometry}
\pagestyle{empty}

\newcommand{\headersep}{\hspace{14pt}}

\newkeycommand{\resumeheader}[
    firstname,middleinitial,lastname,
    email,
    phone,
    github,
    kaggle,
    webpage,
    linkedin,
    city,
    state,
    qrcode
]{%
\begin{center}
    \fontsize{22}{26}\selectfont\textsc{\commandkey{firstname}\space\commandkey{lastname}}
    \\[3pt]
\fontsize{10}{12}\selectfont{
    \ifcommandkey{state}{\location{\ifcommandkey{city}{\commandkey{city}, }{}\commandkey{state}}}{}%
    \ifcommandkey{phone}{\headersep\phone{\commandkey{phone}}}{}%
    \ifcommandkey{email}{\headersep\email{\commandkey{email}}}{}%
    \ifcommandkey{linkedin}{\headersep\linkedin{\commandkey{linkedin}}}{}%
    \ifcommandkey{github}{\headersep\github{\commandkey{github}}}{}%
    \ifcommandkey{kaggle}{\headersep\kaggle{\commandkey{kaggle}}}{}%
    \ifcommandkey{webpage}{\headersep\webpage{\commandkey{webpage}}}{}%
    \ifcommandkey{qrcode}{%
        \begin{tikzpicture}[remember picture,overlay]
            \node[anchor=north east, yshift=-.33in, xshift=-.5in]
            at (current page.north east)
            {\includegraphics[width=.1\linewidth]{\commandkey{qrcode}}};
        \end{tikzpicture}
    }{}%

} % End of \noindent\normaltextfont group
\end{center}
\vspace{2pt}
}


\newcommand{\tagline}[2]{%
    \begin{flushleft}
        \textsc{#1}: #2
    \end{flushleft}
}
\newcommand{\summary}[1]{\tagline{Summary}{#1}}
\newcommand{\objective}[1]{\tagline{Objective}{#1}}

