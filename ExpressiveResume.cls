\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ExpressiveResume}[2024/12/03 Expressive Resume Template]



\LoadClass{Expressive}

\RequirePackage[letterpaper, margin=0.5in, includefoot, footskip=16pt]{geometry}
\pagestyle{empty}

\newcommand{\headersep}{\hspace{14pt}}

\newkeycommand{\resumeheader}[
    firstname,lastname,
    email,
    phone,
    github,
    webpage,
    linkedin,
    city,
    state
]{%
{\centering
    {\fontsize{22}{26}\selectfont\textsc{\commandkey{firstname}\space\commandkey{lastname}}\par}
    \vspace{3pt}
{\normaltextfont
    \ifcommandkey{state}{\location{\ifcommandkey{city}{\commandkey{city}, }{}\commandkey{state}}}{}%
    \ifcommandkey{phone}{\headersep\phone{\commandkey{phone}}}{}%
    \ifcommandkey{email}{\headersep\email{\commandkey{email}}}{}%
    \ifcommandkey{linkedin}{\headersep\linkedin{\commandkey{linkedin}}}{}%
    \ifcommandkey{github}{\headersep\github{\commandkey{github}}}{}%
    \ifcommandkey{webpage}{\headersep\webpage{\commandkey{webpage}}}{}%

\par}}%
}
