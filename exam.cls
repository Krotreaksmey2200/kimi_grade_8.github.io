\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{exam}[2024/10/01 v1.0 Khmer Exam Class]
\RequirePackage{mathpazo}
\LoadClass[12pt]{article}

% ការកំណត់ហ្វុង និងភាសា

\RequirePackage[no-math]{fontspec}
\setmainfont[Scale = 0.89,AutoFakeBold=2.5,AutoFakeSlant=0.3]{Open Khmer School}
\newcommand{\kml}{\fontspec[Scale = 0.9, Script=Khmer]{Khmer OS Muol Light}\selectfont}
\newcommand{\en}{\fontspec[Scale = 0.9, Script=Khmer]{Euclid}\selectfont}
\setsansfont{Khmer OS Muol Light}[Script=Khmer]
\setmonofont{Khmer OS Siemreap}[Script=Khmer]
\XeTeXlinebreaklocale "km"
\XeTeXlinebreakskip = 0pt plus 0.75pt minus 0.5pt
\RequirePackage{tikz}
\usetikzlibrary{shapes}
\usetikzlibrary{shadows}
%\pagecolor{yellow!15!white}
\RequirePackage[version=4]{mhchem} 
\RequirePackage{amsmath}
\RequirePackage{amssymb}
%\RequirePackage{newpxmath}
\everymath={\expandafter\displaystyle\expandafter\color{black}}
%RequirePackage{fontawesome}
\RequirePackage{geometry}
\geometry{left=1cm,right=1cm,top=0.9cm,bottom=1.5cm}
\parindent0pt
\RequirePackage[inline]{enumitem}


% ការកំណត់ទំព័រ

\RequirePackage{multicol}
\RequirePackage{tikz}

% បិទការចូលបន្ទាត់ដំបូង
\setlength{\parindent}{0pt}

% បង្កើត Labels ជាភាសាខ្មែរ (ក, ខ, គ, ឃ...)
\makeatletter
\newcommand{\khmeralphabet}[1]{%
	\ifcase#1\or ក\or ខ\or គ\or ឃ\or ង\or ច\or ឆ\or ជ\or ឈ\or ញ\fi}
\makeatother

\AddEnumerateCounter{\khmeralphabet}{\khmeralphabet}{ក}

% ការកំណត់បញ្ជីរាយនាម (Enumerate)
\setlist[enumerate,1]{label=\textbf{\en \color{blue}\Roman*.}, leftmargin=1.5em}
\setlist[enumerate,2]{label=\textbf{\arabic*.}, leftmargin=1.5em}
\setlist[enumerate,3]{label=\textbf{\khmeralphabet*.}, leftmargin=1.5em}

% ផ្នែកក្បាលទំព័រ
\newcommand{\topic}{
	\begin{minipage}[t]{0.55\textwidth}
		{ \kml ត្រៀមប្រឡងសញ្ញាបត្រមធ្យមសិក្សាទុតិយភូមិ} \\
		\textbf{\kml សម័យប្រឡង៖} $\cdots\cdots\cdots\cdots\cdots\cdots\cdots\cdots$ \\
		\textbf{\kml វិញ្ញាសា៖} \kml គីមីវិទ្យា  \\
		\textbf{\kml រយៈពេល៖} \kml ៩០ នាទី \hfill \textbf{\kml ពិន្ទុសរុប៖} \kml ៧៥ ពិន្ទុ
	\end{minipage}
	\begin{minipage}[t]{0.45\textwidth}
		\flushright
		\textbf{\kml មណ្ឌលប្រឡង៖} \dotfill \\
		\textbf{\kml បន្ទប់លេខ៖} \dotfill \textbf{\kml តុលេខ៖} \dotfill \\
		\textbf{\kml ឈ្មោះបេក្ខជន៖} \dotfill \\
		\textbf{\kml ហត្ថលេខា៖} \dotfill
	\end{minipage}
	\vspace{0.3cm}
	\hrule
}
\makeatletter
\newcommand*{\kalph}[1]{
	\expandafter\@kalph\csname c@#1\endcsname
}
\newcommand*{\@kalph}[1]{
	\ifcase#1\or ក\or ខ\or គ\or ឃ\or ង\or ច\or ឆ\or ជ\or ឈ\or ញ\or  ដ\or ឋ\or ឌ
	\or ឍ\or ណ\or ត\or ថ\or ទ\or ធ\or ន\or ប\or ផ\or ព\or ភ\or ម\or យ\or រ\or ល
	\or វ\or ស\or ហ\or ឡ\or អ
	\else\@ctrerr\fi
}
\AddEnumerateCounter{\kalph}{\@kalph}{}
\makeatother
\renewcommand{\thepage}{\knum{page}}
%------------------- ដាក់លេខខ្មែរ-----------------
\makeatletter
\def\@khmernum#1{\expandafter\@@khmernum\number#1\@nil}
\def\@@khmernum#1{
	\ifx#1\@nil
	\else
	\char\numexpr#1+"17E0\relax
	\expandafter\@@khmernum\fi
}
\def\knum#1{\expandafter\@khmernum\csname c@#1\endcsname}
\def\khmernumeral#1{\@@khmernum#1\@nil}
\AddEnumerateCounter{\knum}{\@knum}{}
\makeatother
\usepackage{color}
