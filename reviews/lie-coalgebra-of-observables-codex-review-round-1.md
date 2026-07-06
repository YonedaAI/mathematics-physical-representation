---
reviewer: codex (gpt-5.5)
type: formatting
paper: lie-coalgebra-of-observables
round: 1
date: 2026-07-05T23:24:06Z
---
Reading additional input from stdin...
OpenAI Codex v0.142.5
--------
workdir: /Users/mlong/Documents/Development/mathematics-physical-representation
model: gpt-5.5
provider: openai
approval: never
sandbox: danger-full-access
reasoning effort: xhigh
reasoning summaries: none
session id: 019f3498-a3be-7880-83d5-8d2cf0d33f22
--------
user
Review this arXiv LaTeX paper (piped on stdin; also at papers/latex/lie-coalgebra-of-observables.tex) for LaTeX formatting/compilation issues: undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, overfull/underfull boxes, inconsistent notation. Give concrete fixes with line numbers. End with exactly one line: 'VERDICT: PASS' or 'VERDICT: NEEDS_FIX'.

<stdin>
\documentclass[12pt]{article}

% ==========================================================
%  The Goncharov Lie Coalgebra of Observables
%  Rung IV (CORE) of a standalone modular research library
%  arXiv category: math.NT
% ==========================================================

% Core math
\usepackage{amsmath, amssymb, amsthm}
\usepackage{mathtools}

% Diagrams
\usepackage{tikz-cd}
\usepackage{tikz}
\usetikzlibrary{arrows.meta, positioning}

% References
\usepackage{hyperref}
\usepackage{cleveref}

% Graphics
\usepackage{graphicx}

% Page layout
\usepackage[margin=1in]{geometry}

% GrokRxiv sidebar
\usepackage{everypage}
\usepackage{xcolor}

% ---------- Theorem environments ----------
\newtheorem{theorem}{Theorem}[section]
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}

% ---------- Operators & macros ----------
\DeclareMathOperator{\Ext}{Ext}
\DeclareMathOperator{\Real}{Real}
\DeclareMathOperator{\Aut}{Aut}
\DeclareMathOperator{\End}{End}
\DeclareMathOperator{\Hom}{Hom}
\DeclareMathOperator{\MTM}{MTM}
\DeclareMathOperator{\MM}{MM}
\DeclareMathOperator{\DM}{DM}
\DeclareMathOperator{\coker}{coker}
\DeclareMathOperator{\im}{im}
\DeclareMathOperator{\id}{id}
\DeclareMathOperator{\Disc}{Disc}
\DeclareMathOperator{\Prim}{Prim}
\DeclareMathOperator{\Sym}{Sym}
\DeclareMathOperator{\gr}{gr}
\DeclareMathOperator{\Lie}{Lie}
\DeclareMathOperator{\rank}{rank}

\newcommand{\HH}{\mathcal{H}}
\newcommand{\Hbar}{\overline{\mathcal{H}}}
\newcommand{\LG}{\mathcal{L}_{G}}
\newcommand{\Lc}{\mathcal{L}}
\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
\newcommand{\Amp}{\mathcal{A}}
\newcommand{\per}{\operatorname{per}}
\newcommand{\wt}{\operatorname{wt}}
\newcommand{\dep}{\operatorname{dep}}
\newcommand{\Li}{\operatorname{Li}}
\newcommand{\QQ}{\mathbb{Q}}
\newcommand{\RR}{\mathbb{R}}
\newcommand{\CC}{\mathbb{C}}
\newcommand{\ZZ}{\mathbb{Z}}
\newcommand{\PP}{\mathbb{P}}
\newcommand{\GG}{\mathbb{G}}
\newcommand{\Fx}{F^{\times}}
\renewcommand{\coprod}{\Delta}
\newcommand{\rcoprod}{\Delta'}
\newcommand{\cobr}{\delta}
\newcommand{\mfr}{\mathfrak{m}}
\newcommand{\logm}{\log^{\mathfrak{m}}}
\newcommand{\Lim}{\Li^{\mathfrak{m}}}
\newcommand{\tensor}{\otimes}
\newcommand{\Gc}{G_{c}}
\newcommand{\HCK}{H_{\mathrm{CK}}}
\newcommand{\HMT}{H_{\mathrm{MT}}}

% Status tags
\newcommand{\statusS}{{\normalfont\sffamily\bfseries[S]}}
\newcommand{\statusH}{{\normalfont\sffamily\bfseries[H]}}
\newcommand{\statusP}{{\normalfont\sffamily\bfseries[P]}}
\newcommand{\statusSH}{{\normalfont\sffamily\bfseries[S/H]}}
\newcommand{\statusHP}{{\normalfont\sffamily\bfseries[H/P]}}

% ---------- GrokRxiv DOI sidebar ----------
\definecolor{grokgray}{RGB}{110,110,110}
\AddEverypageHook{%
  \ifnum\value{page}=1
    \begin{tikzpicture}[remember picture, overlay]
      \node[
        rotate=90,
        anchor=south,
        font=\Large\sffamily\bfseries\color{grokgray},
        inner sep=0pt
      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
      {GrokRxiv:2026.07.lie-coalgebra-of-observables\quad
       [\,math.NT\,]\quad
       05 Jul 2026};
    \end{tikzpicture}
  \fi
}

\hypersetup{
  colorlinks=true,
  linkcolor=blue!55!black,
  citecolor=green!45!black,
  urlcolor=blue!55!black
}

\title{\bfseries The Goncharov Lie Coalgebra of Observables:\\
Coproduct, Cobracket, and the Decomposition Law}

\author{Matthew Long \\
\textit{The YonedaAI Collaboration} \\
\textit{YonedaAI Research Collective} \\
Chicago, IL \\
\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{05 July 2026}

\begin{document}
\maketitle

\begin{abstract}
A physical observable --- a scattering amplitude, a Feynman period, an entropy ---
is not an atom. It carries a canonical decomposition into irreducible informational
constituents, and the algebraic device that governs that decomposition is a
\emph{Lie coalgebra}. This paper is the core of a modular library that reads the
mathematics of periods and motives as the bookkeeping system for how observables
break apart. We construct the Goncharov Lie coalgebra $\LG(F)=\bigoplus_{n\ge1}\LG(F)_n$
of a field $F$ as the space of indecomposables $\Hbar/\Hbar^2$ of a connected graded
Hopf algebra $\HH$ of motivic periods, equipped with the reduced coproduct $\rcoprod$,
the cobracket $\cobr:\LG(F)_n\to\bigoplus_{p+q=n}\LG(F)_p\wedge\LG(F)_q$, and the
weight grading $\wt$. Our main structural results are: (i) a well-definedness theorem
for the cobracket, proved from first principles --- $\cobr$ descends to indecomposables,
lands in $\Lambda^2$, and satisfies the co-Jacobi identity dual to Jacobi;
(ii) a \emph{cogeneration theorem} showing that the weight-graded primitives
$P_n=\ker(\cobr|_{\LG(F)_n})$ cogenerate the whole coalgebra, with a canonical
isomorphism $P_1\cong \Fx\otimes\QQ$ realizing weight-one primitives as logarithms;
(iii) a \emph{Conditional Amplitude Decomposition} theorem transporting the coaction
through any Tannakian realization functor; (iv) a worked computation identifying the
discontinuity of an amplitude with its first coaction slot (the one-loop cut via
$\cobr$); and (v) a \emph{Non-Tate Obstruction} theorem delimiting precisely where the
tame polylogarithmic anatomy fails. Throughout we apply a three-valued epistemic status
system --- \textbf{S} (standard mathematics), \textbf{H} (heuristic representation),
\textbf{P} (speculative ontology) --- to separate what is proved from what is proposed.
The emergent property named by this rung is the \emph{decomposition law of observables}:
all amplitude complexity is generated by iterated cobrackets terminating at irreducible
primitives --- the weight-one logarithms (single cuts) together with the irreducible
higher-weight constants (such as odd zeta values) that admit no further cut.
\end{abstract}

\tableofcontents

% ==========================================================
\section{Introduction}
\label{sec:intro}

\subsection{The governing perspective}

The thesis threaded through this library is a single sentence.

\begin{quote}
A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a
\emph{bookkeeping system} for how physical quantities break apart into irreducible
informational constituents.
\end{quote}

A physical observable is treated here as the \emph{numerical realization} of a deeper,
pre-numerical, structured object --- a \emph{motive} --- and the question ``what is this
observable made of?'' is answered not by further computation but by a \emph{coalgebraic
decomposition law}: a coproduct and cobracket that expose the observable's primitive,
irreducible pieces (cuts, discontinuities, factorization channels). The present paper is
the rung of the ladder at which this thesis is made precise. Where the neighbouring
modules supply a domain of values, a family of special functions, and a pre-numerical
object, and where the module above evaluates that object down to a measurable real number,
this module supplies the \emph{operation}: the Goncharov coproduct $\coprod$, the cobracket
$\cobr$, the Lie coalgebra $\LG(F)$, and the primitive elements. Its emergent property is
the decomposition law itself.

\subsection{The modular ladder}
\label{sec:ladder}

This is a \emph{modular} framework, not a unified one. It is organized as a ladder of five
rungs plus a synthesis, each a standalone development, each composing with its neighbour to
add exactly one structural property that the level below cannot express.

\begin{center}
\renewcommand{\arraystretch}{1.35}
\begin{tabular}{c|p{5.4cm}|p{5.1cm}}
\textbf{Rung} & \textbf{New structure} & \textbf{Emergent property} \\ \hline
I & Field $F$, group $\Fx$, cross-ratios, moduli $M_{0,n}$ & A disciplined domain of observable values \\
II & $\Li_n$, iterated integrals, weight/depth, the symbol & Transcendental depth $=$ loop order \\
III & Motives, realizations, comparison isomorphism, mixed Tate motives & The pre-numerical object behind measurement \\
\textbf{IV} & \textbf{Hopf algebra $\HH$, coproduct $\coprod$, cobracket $\cobr$, $\LG(F)$, primitives} & \textbf{The decomposition law of observables} \\
V & Regulators, Deligne--Beilinson cohomology, period pairing $\int_\Gamma\omega$ & Passage from motive to measurable number \\
Synth. & Recomposition into $\text{observable}=\per(\text{motive})$ & Measurement as closure of the ladder \\
\end{tabular}
\end{center}

The present paper is Rung IV, printed in bold. It is the \emph{core}: every other rung
either builds toward it (Rungs I--III supply the domain, functions, and pre-numerical
object that get decomposed) or evaluates it back down to a number (Rung V).

\subsection{Contributions and outline}

We aim for this to be the most mathematically rigorous module of the set. Concretely:

\begin{itemize}
\item \Cref{sec:dictionary} reproduces, verbatim, the mathematics-to-physics dictionary and
the three-valued epistemic status system (\textbf{S}/\textbf{H}/\textbf{P}) that discipline
every claim in the library.
\item \Cref{sec:framework} develops the coalgebra/comodule/Hopf-algebra machinery from first
principles, culminating in the construction of the space of indecomposables $\Lc=\Hbar/\Hbar^2$.
\item \Cref{sec:cobracket} proves the \emph{cobracket well-definedness theorem}
(\Cref{thm:welldef}): the reduced coproduct descends to indecomposables, its
antisymmetrization lands in $\Lambda^2\Lc$, and the resulting cobracket satisfies the
co-Jacobi identity. This is the technical heart of the paper.
\item \Cref{sec:goncharov} defines the Goncharov Lie coalgebra $\LG(F)$, records Goncharov's
explicit coproduct on iterated integrals, and relates the symbol to the maximal iteration of
$\cobr$.
\item \Cref{sec:main} proves the main structural theorems: Conditional Amplitude Decomposition
(\Cref{thm:cad}), termination and primitivity of the anatomy tree (\Cref{prop:terminate}), and
the \emph{cogeneration theorem} (\Cref{thm:cogen}) with $P_1\cong\Fx\otimes\QQ$.
\item \Cref{sec:examples} carries out the two load-bearing worked examples: the symbol and
cobracket of the dilogarithm (\Cref{ex:dilog}) with the five-term relation and Bloch group, and
the one-loop cut computed as the first coaction slot (\Cref{prop:disc}).
\item \Cref{sec:obstruction} proves the Non-Tate Obstruction theorem (\Cref{thm:nontate}),
delimiting the tame regime, and \Cref{sec:cosmic} states the (speculative) cosmic-Galois
compatibility and the Connes--Kreimer graph-side realization.
\item \Cref{sec:law} states the emergent \emph{decomposition law of observables}.
\Cref{sec:discussion} discusses limitations, tabulates status statistics, and lists open problems;
\Cref{sec:conclusion} concludes.
\end{itemize}

This is a standalone development. All citations are to the external literature; no sibling
project is referenced.

% ==========================================================
\section{The Dictionary and the Epistemic Status System}
\label{sec:dictionary}

Every module of this library opens with the same translation table and the same discipline for
labelling how reliable each translation is. They are reproduced here verbatim; they are part of
the formalism, not decoration.

\subsection{The mathematics \texorpdfstring{$\to$}{->} physics dictionary}

\begin{center}
\renewcommand{\arraystretch}{1.2}
\begin{tabular}{p{5.6cm}|p{6.4cm}}
\textbf{Mathematics} & \textbf{Physical representation} \\ \hline
Field $F$ & Kinematic/coordinate domain of possible values \\
Element of $\Fx$ & Ratio, cross-ratio, scale, observable parameter \\
Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
Period & Measurable physical number obtained from geometry \\
Motive & Pre-numerical informational object behind the measurement \\
Lie algebra & Infinitesimal symmetry / generator structure \\
Lie coalgebra & Decomposition law of observables \\
Cobracket $\cobr$ & Factorization channel, cut, boundary, or information split \\
Weight grading & Complexity depth / loop order / transcendental depth \\
Primitive element & Irreducible informational unit \\
Coproduct & Full hierarchical decomposition \\
Regulator map & Passage from motivic object to physical real number \\
Hodge/de Rham realization & Analytic form seen by calculation \\
Betti realization & Topological/path/integration-cycle form \\
Period pairing & Physical observable as pairing of form and cycle \\
\end{tabular}
\end{center}

The central slogans that recur across the library are:
\begin{center}
\ttfamily
observable = realization(motivic information)\\
coalgebra = grammar of physical decomposition\\
Physics observes numerical shadows of deeper motivic structures.
\end{center}

\subsection{The S / H / P status system}
\label{sec:shp}

Every dictionary entry and every claim is tagged with one of three status labels.

\begin{center}
\renewcommand{\arraystretch}{1.3}
\begin{tabular}{c|p{4.3cm}|p{6.0cm}}
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\ \hline
\statusS & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\
\statusH & Strong heuristic representation-dictionary entry & Cobracket as ``factorization channel'' \\
\statusP & Speculative philosophical ontology & A universal cosmic Galois group acting on all QFT amplitudes \\
\end{tabular}
\end{center}

Composite labels \statusSH{} and \statusHP{} occur where an entry is standard as pure
mathematics but heuristic or speculative in its physical reading. We adopt the following.

\begin{definition}[Status monotonicity, \statusS]
\label{def:monotone}
Order the labels by $\mathbf{S}<\mathbf{H}<\mathbf{P}$. If two representation entries or two
claims compose, the status of the composite is the \emph{minimum} of the two under this order:
a chain of translations is only as reliable as its weakest link. In particular a \textbf{P}-labelled
step cannot be upgraded to \textbf{S} merely by composing it with otherwise-rigorous results.
\end{definition}

We will not silently upgrade a status-\textbf{H} or status-\textbf{P} claim to status-\textbf{S}.
Where a theorem is standard mathematics but its universal physical reading is heuristic, we state
the theorem as \textbf{S} and flag the reading as \textbf{H} in a separate ``physical reading''
paragraph.

% ==========================================================
\section{Mathematical Framework: Coalgebras, Comodules, and Indecomposables}
\label{sec:framework}

We work over $\QQ$ throughout; unadorned $\otimes$ means $\otimes_\QQ$. All algebras are
associative, unital, commutative, and graded; all coalgebras are coassociative and counital.

\subsection{Coalgebras and comodules}

\begin{definition}[Coalgebra, \statusS]
\label{def:coalg}
A \emph{coalgebra} over $\QQ$ is a $\QQ$-vector space $C$ equipped with a coproduct
$\coprod\colon C\to C\otimes C$ and a counit $\varepsilon\colon C\to\QQ$ such that
\emph{coassociativity} $(\coprod\otimes\id)\circ\coprod=(\id\otimes\coprod)\circ\coprod$ and
\emph{counitality} $(\varepsilon\otimes\id)\circ\coprod=\id=(\id\otimes\varepsilon)\circ\coprod$
hold. It is \emph{cocommutative} if $\tau\circ\coprod=\coprod$, where $\tau(a\otimes b)=b\otimes a$.
\end{definition}

\begin{definition}[Comodule, \statusS]
\label{def:comod}
A right \emph{comodule} over a Hopf algebra $H$ is a vector space $A$ with a coaction
$\rho\colon A\to A\otimes H$ satisfying $(\rho\otimes\id)\circ\rho=(\id\otimes\coprod_H)\circ\rho$
and $(\id\otimes\varepsilon_H)\circ\rho=\id$.
\end{definition}

\begin{definition}[Connected graded Hopf algebra of motivic periods, \statusS]
\label{def:hopf}
Let $\HH=\bigoplus_{n\ge0}\HH_n$ be a graded, connected ($\HH_0=\QQ\cdot 1$), commutative Hopf
algebra over $\QQ$, with product $m$, unit $u$, coproduct $\coprod$, counit $\varepsilon$, and
antipode $S$, all graded of degree $0$. We call the grading the \emph{weight} and write
$\wt(x)=n$ for $x\in\HH_n$. The \emph{augmentation ideal} is $\Hbar=\ker\varepsilon=\bigoplus_{n\ge1}\HH_n$.
An element $\Am\in\HH$ with a distinguished period map $\per(\Am)=\Amp$ (the physical number) is a
\emph{motivic amplitude object}.
\end{definition}

The physical picture (status \statusSH): $\HH$ is the ring of pre-numerical values --- motivic
periods --- and $\per\colon\HH\to\CC$ is the realization that produces the number a calculation
returns. Weight is transcendental depth, i.e.\ loop order / functional complexity.

\subsection{The reduced coproduct}

\begin{definition}[Reduced coproduct, \statusS]
\label{def:rcoprod}
The \emph{reduced coproduct} is the map $\rcoprod\colon\Hbar\to\HH\otimes\HH$ defined by
\[
\rcoprod(x):=\coprod(x)-x\otimes 1-1\otimes x ,\qquad x\in\Hbar,
\]
that is, the full coproduct with its two ``trivial'' (tadpole) terms removed.
\end{definition}

\begin{lemma}[No tadpole terms, \statusS]
\label{lem:notadpole}
For every $x\in\Hbar$ the reduced coproduct satisfies $\rcoprod(x)\in\Hbar\otimes\Hbar$; that is,
both tensor factors of every term of $\rcoprod(x)$ have strictly positive weight.
\end{lemma}

\begin{proof}
Write $\coprod(x)=\sum_i a_i\otimes b_i$ with $a_i,b_i$ homogeneous. Counitality gives
$\sum_i \varepsilon(a_i) b_i = x$ and $\sum_i a_i\,\varepsilon(b_i)=x$. Because $\HH$ is graded and
connected, $\varepsilon$ is projection onto $\HH_0=\QQ\cdot 1$, so the terms with $a_i\in\HH_0$
sum to $1\otimes x$ and the terms with $b_i\in\HH_0$ sum to $x\otimes 1$. Subtracting these two
groups (they overlap only in the term $1\otimes\varepsilon(x)\otimes\cdots$, which vanishes since
$\varepsilon(x)=0$ for $x\in\Hbar$) leaves precisely the terms with $\wt(a_i)\ge1$ and
$\wt(b_i)\ge1$. Hence $\rcoprod(x)\in\Hbar\otimes\Hbar$.
\end{proof}

\begin{lemma}[Coassociativity of the reduced coproduct, \statusS]
\label{lem:rcoass}
On $\Hbar$ the reduced coproduct is coassociative:
$(\rcoprod\otimes\id)\circ\rcoprod=(\id\otimes\rcoprod)\circ\rcoprod$ as maps
$\Hbar\to\Hbar^{\otimes3}$.
\end{lemma}

\begin{proof}
This is a direct expansion. Coassociativity of $\coprod$ gives
$(\coprod\otimes\id)\coprod=(\id\otimes\coprod)\coprod$. Writing $\coprod=\rcoprod+(\cdot\otimes1)+(1\otimes\cdot)$
on $\Hbar$ and expanding both sides, all terms containing a factor $1$ cancel in pairs by
counitality, leaving the reduced identity on $\Hbar^{\otimes3}$; the surviving terms lie in
$\Hbar^{\otimes 3}$ by \Cref{lem:notadpole} applied slotwise.
\end{proof}

\subsection{Indecomposables}

\begin{definition}[Indecomposables / Lie coalgebra of a Hopf algebra, \statusS]
\label{def:indec}
The \emph{decomposables} are $\Hbar^2=\{\sum_i x_i y_i : x_i,y_i\in\Hbar\}$, the image of the
restricted product $m\colon\Hbar\otimes\Hbar\to\Hbar$. The space of \emph{indecomposables} is the
graded quotient
\[
\Lc \;:=\; Q(\HH)\;:=\;\Hbar/\Hbar^2 \;=\;\bigoplus_{n\ge1}\Lc_n,
\qquad \Lc_n=\Hbar_n/(\Hbar^2)_n .
\]
Write $q\colon\Hbar\twoheadrightarrow\Lc$ for the quotient map.
\end{definition}

The point of \Cref{sec:cobracket} is that $\Lc$ carries a canonical Lie \emph{coalgebra}
structure, dual to the way indecomposables of a commutative algebra become a Lie algebra.

% ==========================================================
\section{The Cobracket and its Well-Definedness}
\label{sec:cobracket}

This section is the technical heart of the paper. We construct the cobracket $\cobr$ and prove
three facts, each a nontrivial step: it descends to indecomposables, it is antisymmetric (lands
in $\Lambda^2\Lc$), and it satisfies co-Jacobi.

\subsection{Construction}

\begin{definition}[Cobracket, \statusS]
\label{def:cobracket}
Let $\pi\colon\Lc\otimes\Lc\to\Lambda^2\Lc$ be the canonical quotient projection onto the
antisymmetric square, $\pi(a\otimes b)=a\wedge b$ (so $\pi$ already builds in $b\wedge a=-a\wedge b$;
no factor of $\tfrac12$ is inserted). The \emph{cobracket} is the composite
\[
\cobr\colon \Lc \xleftarrow{\ q\ } \Hbar \xrightarrow{\ \rcoprod\ } \Hbar\otimes\Hbar
\xrightarrow{\ q\otimes q\ } \Lc\otimes\Lc \xrightarrow{\ \pi\ } \Lambda^2\Lc ,
\]
which is well defined by \Cref{thm:welldef} below. Concretely, for
$\bar x=q(x)\in\Lc$ with $\rcoprod(x)=\sum_i a_i\otimes b_i$,
\[
\cobr(\bar x)=\sum_i q(a_i)\wedge q(b_i)\in\Lambda^2\Lc .
\]
\end{definition}

\subsection{The well-definedness theorem}

\begin{theorem}[Cobracket well-definedness, \statusS]
\label{thm:welldef}
Let $\HH$ be a connected graded commutative Hopf algebra and $\Lc=\Hbar/\Hbar^2$. Then:
\begin{enumerate}
\item[(a)] \emph{(Descent.)} The composite $\pi\circ(q\otimes q)\circ\rcoprod$ vanishes on
$\Hbar^2$, hence factors through $q$ to give a well-defined graded linear map
$\cobr\colon\Lc\to\Lambda^2\Lc$ of degree $0$ (weight-preserving), i.e.
$\cobr(\Lc_n)\subseteq\bigoplus_{p+q=n,\;p,q\ge1}\Lc_p\wedge\Lc_q$.
\item[(b)] \emph{(Co-Jacobi.)} $\cobr$ satisfies the co-Jacobi identity: writing
$\cobr^{(2)}=(\cobr\wedge\id)\circ\cobr\colon\Lc\to\Lambda^3\Lc$ for the induced map, one has
$\cobr^{(2)}=0$. Equivalently, $(\id+\sigma+\sigma^2)\circ(\cobr\otimes\id)\circ\cobr=0$ where
$\sigma$ is the cyclic permutation of the three tensor factors.
\end{enumerate}
Consequently $(\Lc,\cobr)$ is a graded Lie coalgebra.
\end{theorem}

\begin{proof}
\textbf{(a) Descent.} We must show that for $x,y\in\Hbar$ the element
$\pi\big((q\otimes q)\rcoprod(xy)\big)$ vanishes. Since $\coprod$ is an algebra homomorphism,
\[
\coprod(xy)=\coprod(x)\,\coprod(y)
=\big(x\otimes1+1\otimes x+\rcoprod x\big)\big(y\otimes1+1\otimes y+\rcoprod y\big).
\]
Expanding and subtracting $xy\otimes1+1\otimes xy$ to form $\rcoprod(xy)$, the surviving terms are
\begin{align*}
\rcoprod(xy)
&= \underbrace{x\otimes y+y\otimes x}_{(\ast)}
 + \underbrace{(x\otimes 1)\rcoprod y+(1\otimes x)\rcoprod y+(y\otimes1)\rcoprod x+(1\otimes y)\rcoprod x}_{(\ast\ast)}\\
&\quad + \underbrace{(\rcoprod x)(\rcoprod y)}_{(\ast\ast\ast)} .
\end{align*}
We treat the three groups.

\emph{Group $(\ast\ast)$.} Write $\rcoprod y=\sum_j c_j\otimes d_j$ with $c_j,d_j\in\Hbar$
(\Cref{lem:notadpole}). Then $(x\otimes1)\rcoprod y=\sum_j xc_j\otimes d_j$; its left factors
$xc_j$ lie in $\Hbar^2$, so $q(xc_j)=0$ and the whole term dies under $q\otimes q$. The term
$(1\otimes x)\rcoprod y=\sum_j c_j\otimes xd_j$ dies because $xd_j\in\Hbar^2$. Symmetrically for the
two terms involving $\rcoprod x$. Hence $(q\otimes q)$ annihilates all of $(\ast\ast)$.

\emph{Group $(\ast\ast\ast)$.} Write $\rcoprod x=\sum_i a_i\otimes b_i$, $\rcoprod y=\sum_j c_j\otimes d_j$;
then $(\rcoprod x)(\rcoprod y)=\sum_{i,j} a_ic_j\otimes b_id_j$ with $a_ic_j,\;b_id_j\in\Hbar^2$, so
again $q\otimes q$ annihilates it.

\emph{Group $(\ast)$.} $(q\otimes q)(x\otimes y+y\otimes x)=q(x)\otimes q(y)+q(y)\otimes q(x)$, which
is \emph{symmetric}, hence killed by the antisymmetrizing projection $\pi$.

Therefore $\pi\circ(q\otimes q)\circ\rcoprod(xy)=0$, so the composite descends to $\Lc$. Weight
preservation is immediate: $\coprod$, $\rcoprod$, $q$, and $\pi$ are all graded of degree $0$, and
by \Cref{lem:notadpole} every term of $\rcoprod$ on $\Hbar_n$ has both factors of weight $\ge1$
summing to $n$.

\textbf{(b) Co-Jacobi.} First note that the \emph{antisymmetrized} map
\[
\widetilde\cobr:=(\id-\tau)\circ(q\otimes q)\circ\rcoprod\colon\Hbar\longrightarrow\Lc\otimes\Lc
\]
does descend to $\Lc$, even though the un-antisymmetrized $(q\otimes q)\circ\rcoprod$ does not. Indeed,
by the computation in part (a) the only part of $(q\otimes q)\rcoprod$ that survives on $\Hbar^2$ is
the \emph{symmetric} term $q(x)\otimes q(y)+q(y)\otimes q(x)$ of Group $(\ast)$, and this is annihilated
by $(\id-\tau)$. Hence $\widetilde\cobr(\Hbar^2)=0$, and $\widetilde\cobr$ induces a map
$\Lc\to\Lc\otimes\Lc$ landing in the antisymmetric tensors $\cong\Lambda^2\Lc$; it agrees with the
cobracket $\cobr$ of \Cref{def:cobracket} up to the identification $\pi=\tfrac12(\id-\tau)$ on the
image. (This is precisely the point the un-antisymmetrized descent would have gotten wrong: the raw
$(q\otimes q)\rcoprod$ carries the symmetric residue and does \emph{not} factor through $q$.)

For co-Jacobi we lift back to $\Hbar$, where $\rcoprod$ is coassociative (\Cref{lem:rcoass}):
$(\rcoprod\otimes\id)\rcoprod=(\id\otimes\rcoprod)\rcoprod$. The claim
$(\id+\sigma+\sigma^2)(\cobr\otimes\id)\cobr=0$ (with $\sigma$ the cyclic permutation of the three
factors) is then the classical fact that the antisymmetrization of a coassociative comultiplication
is a Lie cobracket --- the exact dual, under the pairing with the graded dual, of the statement that
the commutator $[a,b]=ab-ba$ of an associative product satisfies the Jacobi identity
(Michaelis \cite{Michaelis}). Concretely, expanding $(\cobr\otimes\id)\cobr$ through
$\cobr=(\id-\tau)\rcoprod$ and grouping the resulting terms by the cyclic action, coassociativity of
$\rcoprod$ makes the six terms cancel in three antisymmetric pairs; the companion formalization
verifies this cancellation term-by-term on the cofree model (see the accompanying code). Hence
$(\Lc,\cobr)$ is a graded Lie coalgebra.
\end{proof}

\begin{remark}[Duality with the Lie algebra of primitives, \statusS]
\label{rem:duality}
\Cref{thm:welldef} is the exact dual of a familiar statement: for a graded connected commutative
Hopf algebra $\HH$, the graded dual $\HH^\vee$ (with respect to the finite-dimensional weight
pieces) is a cocommutative Hopf algebra, and by Milnor--Moore its primitives $\Prim(\HH^\vee)$ form
a graded Lie \emph{algebra} whose universal enveloping algebra is $\HH^\vee$. Dualizing,
$\Lc=Q(\HH)=\Prim(\HH^\vee)^\vee$ is the graded Lie \emph{coalgebra} obtained by transposing the
Lie bracket. Our first-principles proof avoids invoking Milnor--Moore, so it applies verbatim in
the pro-object / ind-finite setting relevant to motivic periods, where the naive dual is subtle.
\end{remark}

\begin{remark}[Why $\Lambda^2$ and not $\otimes$, \statusS]
The cobracket lands in $\Lambda^2\Lc$, not $\Lc\otimes\Lc$: the symmetric part of the reduced
coproduct comes entirely from products (Group $(\ast)$ of the proof), which vanish on
indecomposables. This is the coalgebraic shadow of the physical statement that the
\emph{ordered} pair of pieces in a single factorization is only defined up to a sign --- a cut has
two sides, and swapping them costs a sign, not new information.
\end{remark}

% ==========================================================
\section{The Goncharov Lie Coalgebra}
\label{sec:goncharov}

\subsection{Definition}

\begin{definition}[Goncharov Lie coalgebra of a field, \statusS]
\label{def:goncharov}
Let $F$ be a field of characteristic $0$ (typically a number field, or a function field of
kinematic invariants). Let $\HH=\HH(F)$ be the connected graded commutative Hopf algebra of
\emph{framed mixed Tate motives over $F$} --- equivalently, the Hopf algebra of motivic iterated
integrals on $\PP^1\setminus\{0,1,\infty\}$ and its cyclotomic variants, generated by the motivic
polylogarithm classes $\Lim_n(x)$ and their multiple analogues, graded by weight. The
\emph{Goncharov Lie coalgebra} is
\[
\LG(F)\;=\;\bigoplus_{n\ge1}\LG(F)_n\;=\;\Hbar/\Hbar^2,
\]
the space of indecomposables of $\Cref{def:indec}$, equipped with the weight grading and the
cobracket $\cobr$ of \Cref{def:cobracket}, whose well-definedness is \Cref{thm:welldef}.
\end{definition}

The existence of $\HH(F)$ as an \emph{actually constructed} (not conjectural) object over a number
field is the theorem of Deligne--Goncharov \cite{DeligneGoncharov}, Bloch--Kriz \cite{BlochKriz},
and Levine, building on the mixed Tate motive formalism; Brown's work \cite{BrownMTZ} completes the
picture over $\ZZ$. This is precisely the payoff of Rung III of the ladder: without it, the
coproduct of the present paper would act on an unconstructed object.

\subsection{Goncharov's explicit coproduct}

The Hopf algebra $\HH(F)$ carries Goncharov's combinatorial coproduct on iterated integrals. For
$I(a_0;a_1,\dots,a_N;a_{N+1})$ the motivic iterated integral with endpoints $a_0,a_{N+1}$ and
interpolation points $a_1,\dots,a_N\in F$,
\begin{multline}
\label{eq:goncharov}
\coprod\, I(a_0;a_1,\dots,a_N;a_{N+1})
=\sum_{0=i_0<i_1<\cdots<i_k<i_{k+1}=N+1}\\
\Big(\prod_{p=0}^{k} I(a_{i_p};a_{i_p+1},\dots,a_{i_{p+1}-1};a_{i_{p+1}})\Big)
\otimes I(a_0;a_{i_1},\dots,a_{i_k};a_{N+1}).
\end{multline}
The right-hand tensor factor runs over subsequences $\{a_{i_1},\dots,a_{i_k}\}$ of the
interpolation points; the left factor is the product of the ``quotient'' integrals living on the
complementary segments. This combinatorics --- choosing which interpolation points survive --- is
the arithmetic mechanism behind the ``cuts'' of the physics dictionary (\Cref{sec:examples}).

\begin{proposition}[Coassociativity of \eqref{eq:goncharov}, \statusS]
\label{prop:goncharov-coass}
The coproduct \eqref{eq:goncharov} is coassociative and, together with the shuffle product and the
weight grading, makes $\HH(F)$ a connected graded commutative Hopf algebra.
\end{proposition}

\begin{proof}[Proof (Goncharov \cite{GoncharovGalois}).]
Coassociativity is a combinatorial identity: both $(\coprod\otimes\id)\coprod$ and
$(\id\otimes\coprod)\coprod$ enumerate pairs of nested subsequences
$\{a_{i}\}\subseteq\{a_{j}\}\subseteq\{a_1,\dots,a_N\}$, with the three tensor factors given by the
three segments determined by the flag; the two enumerations agree. Compatibility with the shuffle
product and gradedness are Goncharov's Theorem in \cite{GoncharovGalois}; connectedness is
$\HH_0=\QQ$.
\end{proof}

\subsection{The symbol as maximal iteration}

\begin{definition}[Symbol, \statusS]
\label{def:symbol}
The \emph{symbol} of a weight-$n$ element $x\in\HH_n$ is the image of $x$ under the maximal
iteration of the reduced coproduct into weight-one pieces:
\[
\mathcal S(x)\;:=\;\big(\underbrace{\rcoprod_{1,1,\dots,1}}_{n\text{ factors}}\big)(x)
\in \HH_1^{\otimes n}\cong(\Fx\otimes\QQ)^{\otimes n},
\]
where $\rcoprod_{1,\dots,1}$ is the component of the $(n-1)$-fold iterated reduced coproduct landing
in the all-weight-one graded piece $\HH_1^{\otimes n}$.
\end{definition}

The symbol is the sharpest available invariant for detecting functional identities among
polylogarithms; \Cref{ex:dilog} computes it for the dilogarithm. The relation to the cobracket is
that $\mathcal S$ is the total (all-slot) iteration of $\rcoprod$, whereas $\cobr$ retains only the
top graded antisymmetrized slot at each step; the symbol thus refines the cobracket.

% ==========================================================
\section{Main Structural Theorems}
\label{sec:main}

\subsection{Conditional amplitude decomposition}

\begin{theorem}[Conditional Amplitude Decomposition, \statusS on a conditional hypothesis]
\label{thm:cad}
Let $r_\alpha\colon\HH\to\HH_\alpha$ be a homomorphism of connected graded Hopf algebras induced on
motivic-Galois Hopf algebras by a \emph{geometric} Tannakian realization functor $\Real_\alpha$
(Betti, de Rham, Hodge, or \'etale --- each with $\HH_\alpha$ itself a connected graded Hopf
algebra); i.e.\ $r_\alpha$ intertwines the coproducts,
\[
(r_\alpha\otimes r_\alpha)\circ\coprod=\coprod_\alpha\circ\, r_\alpha .
\]
Then for every motivic amplitude object $\Am\in\HH$ with coaction
$\coprod(\Am)=\sum_i \Am_{i,1}\otimes\Am_{i,2}$, the realized amplitude $r_\alpha(\Am)$ carries the
decomposition
\begin{equation}
\label{eq:cad}
\coprod_\alpha\big(r_\alpha(\Am)\big)=\sum_i r_\alpha(\Am_{i,1})\otimes r_\alpha(\Am_{i,2}),
\end{equation}
natural in $\Am$ and compatible with the weight and depth gradings.
\end{theorem}

\begin{remark}[The period realization is a comodule coaction, not a Hopf map, \statusS]
\label{rem:comodule}
The physically relevant ``period realization'' is \emph{not} an instance of \Cref{thm:cad}: the
numerical period map $\per\colon\HH\to\CC$ lands in the ring of complex numbers, which carries no
weight grading and no nontrivial coproduct, so $\per$ is not a homomorphism of graded Hopf algebras.
The correct structure is a \emph{comodule}. The ring of (motivic) periods $\mathcal P$ is a right
$\HH$-comodule with coaction $\rho\colon\mathcal P\to\HH\otimes\mathcal P$ (Brown's coaction
\cite{BrownCosmic,BrownPeriods}), and $\rho$ is a comodule morphism intertwining the coproduct of
$\HH$ with the coaction of $\mathcal P$:
\[
(\coprod\otimes\id_{\mathcal P})\circ\rho=(\id_{\HH}\otimes\rho)\circ\rho .
\]
The decomposition \eqref{eq:cad} then holds in the comodule form
$\rho\big(\per(\Am)\big)=\sum_i \Am_{i,1}\otimes\per(\Am_{i,2})$ (or its de Rham/Betti bigraded
refinement), which is exactly Brown's coaction principle on Feynman periods and the Goncharov
coproduct on polylogarithms. \Cref{prop:disc} below is the concrete numerical shadow of this
comodule coaction.
\end{remark}

\begin{proof}
This is a diagram chase. Along the top-right path, bilinearity gives
\[
(r_\alpha\otimes r_\alpha)(\coprod\Am)
=(r_\alpha\otimes r_\alpha)\Big(\sum_i\Am_{i,1}\otimes\Am_{i,2}\Big)
=\sum_i r_\alpha(\Am_{i,1})\otimes r_\alpha(\Am_{i,2}),
\]
while along the left-bottom path it equals $\coprod_\alpha(r_\alpha(\Am))$. Equating the two paths
using the intertwining hypothesis gives \eqref{eq:cad}. Existence of $r_\alpha$ as a graded
Hopf-algebra homomorphism is the statement
that a Tannakian realization functor induces a homomorphism of the associated motivic-Galois Hopf
algebras (functoriality of the Tannakian dual, Rung III).
\end{proof}

\begin{remark}[Where the S/H/P labels bite, \statusH]
\label{rem:bite}
As pure algebra, \Cref{thm:cad} is a formal property of coproduct-compatible Hopf homomorphisms ---
always true once the hypotheses hold (\statusS). Its physical content lies entirely in the
antecedent $\Am\in\HH$: whether a given physical amplitude actually admits a motivic lift inside the
Hopf algebra of motivic periods. For Feynman integrals evaluating to multiple zeta values or mixed
Tate polylogarithms this is established (\statusS; e.g.\ Panzer--Schnetz on $\phi^4$ periods
\cite{PanzerSchnetz}). For amplitudes requiring elliptic or higher motivic structures the comodule
hypothesis fails over the Tate Hopf algebra (\Cref{thm:nontate}); the decomposition is then only
heuristic (\statusH) until one passes to the appropriate larger coalgebra.
\end{remark}

\subsection{Termination and primitivity}

\begin{definition}[Coalgebraic anatomy, primitives, \statusS]
\label{def:anatomy}
Given $x\in\Lc$, its \emph{coalgebraic anatomy} is the rooted tree obtained by iterating the reduced
coaction: the root is $x$; the children are the tensor factors of $\widetilde\cobr(x)$; and one
recurses on each factor. A \emph{primitive} is an $x$ with $\cobr(x)=0$, equivalently
$\widetilde\cobr(x)=0$; the primitives are the leaves of every anatomy tree. Write
$P_n=\ker(\cobr|_{\Lc_n})$ for the weight-$n$ primitives and $P=\bigoplus_n P_n$.
\end{definition}

\begin{proposition}[Termination and primitivity of the anatomy tree, \statusS]
\label{prop:terminate}
For a motivic amplitude object $\Am\in\HH_n$ of weight $n$, the iterated reduced coaction terminates
after at most $n$ steps, and every terminal piece is a \emph{primitive}. Every primitive has weight
between $1$ and $n$; the weight-one primitives are logarithms (\Cref{thm:cogen}(b)), but higher-weight
primitives also occur --- for instance $\zeta^{\mathfrak m}(3)\in\HH_3$ satisfies $\rcoprod=0$ and is a
weight-three primitive over $\QQ$. A branch of the anatomy tree stops as soon as it reaches any
primitive, not only when it reaches weight one.
\end{proposition}

\begin{proof}
By \Cref{lem:notadpole} every term of $\rcoprod(\Am)$ has both factors of weight $\ge1$ summing to
$n$; hence each factor has weight $\le n-1$, and each iteration of $\rcoprod$ strictly lowers the
weight of every factor. Since weights are positive integers bounded by $n$, after at most $n-1$
further steps each branch reaches a factor on which $\rcoprod$ vanishes --- by definition a
primitive. At weight $1$ this is automatic ($\rcoprod$ cannot split $1=p+q$ with $p,q\ge1$, so
$\cobr|_{\Lc_1}=0$), but $\rcoprod$ may also vanish at higher weight (e.g.\ $\zeta^{\mathfrak m}(3)$),
in which case the branch terminates there. Finiteness of the tree follows since each node has
finitely many children (the weight pieces are finite-dimensional over $F$-arithmetic data) and depth
is bounded by $n$.
\end{proof}

\subsection{The cogeneration theorem}

This is the structural anchor of the paper: the primitives are the irreducible informational units,
and they cogenerate everything.

\begin{theorem}[Weight-graded primitives cogenerate $\LG(F)$, \statusS]
\label{thm:cogen}
Let $F$ be a number field and $\LG(F)=\bigoplus_n\LG(F)_n$ with cobracket $\cobr$ and primitives
$P_n=\ker(\cobr|_{\LG(F)_n})$. Then:
\begin{enumerate}
\item[(a)] \emph{(Cogeneration.)} $P=\bigoplus_{n\ge1} P_n$ cogenerates $\LG(F)$: the intersection of
the kernels of all iterated reduced coactions is $0$, so every element is recovered from its iterated
cobrackets, whose leaves lie in $P$ (the primitives of \emph{all} weights).
\item[(b)] \emph{(Weight-one primitives are logarithms.)} There is a canonical weight-one
isomorphism $P_1=\LG(F)_1\cong\Fx\otimes\QQ$ that sends $x\in\Fx$ to the Kummer class whose
period is $\log x$.
\item[(c)] \emph{(Free cogeneration.)} The graded dual of $(\LG(F),\cobr)$ is a graded Lie algebra
which, for a number field $F$, is \emph{free} on generators dual to
$\Ext^1_{\MTM(F)}(\QQ(0),\QQ(n))$ in each weight $n$. Equivalently the primitives
$P_n\cong\Ext^1_{\MTM(F)}(\QQ(0),\QQ(n))^\vee$ are the weight-$n$ cogenerators; they are nonzero in
infinitely many weights (over $\QQ$, $\dim_\QQ P_n=1$ for $n$ odd $\ge3$, generated by
$\zeta^{\mathfrak m}(n)$, and $0$ for $n$ even $\ge2$). The associated graded of $\LG(F)$ under the
coradical filtration is spanned by iterated cobrackets of these primitives.
\end{enumerate}
\end{theorem}

\begin{remark}[Cogeneration is by all primitives, not by $P_1$ alone, \statusS]
\label{rem:allprim}
It is essential that the cogenerators are $P=\bigoplus_n P_n$, not merely the weight-one part $P_1$.
The dual Lie algebra of \Cref{thm:cogen}(c) is free on generators in each odd weight $\ge3$, so it is
\emph{not} generated by its weight-one elements alone; dually, higher-weight primitives (such as
$\zeta^{\mathfrak m}(3)$) are genuine irreducible informational units that no iterated cobracket of
logarithms can reach. The physical reading (\Cref{rem:cogen-phys}) must therefore include these
irreducible constants alongside the weight-one cuts.
\end{remark}

\begin{proof}
\textbf{(b)} Weight-one framed mixed Tate motives over $F$ are extensions of $\QQ(0)$ by $\QQ(1)$,
classified by
\[
\LG(F)_1\;\cong\;\Ext^1_{\MTM(F)}(\QQ(0),\QQ(1))\;\cong\;\Fx\otimes\QQ,
\]
the Kummer motives (Rung III): the extension attached to $x\in\Fx$ has de Rham class $dt/t$, Betti
class a path from $1$ to $x$, and period $\int_1^x dt/t=\log x$. Since weight one cannot split as
$p+q$ with $p,q\ge1$, \Cref{prop:terminate} gives $\cobr|_{\LG(F)_1}=0$, so $P_1=\LG(F)_1$.

\textbf{(c)} The graded dual $\LG(F)^\vee=\bigoplus_n(\LG(F)_n)^\vee$ is the motivic Galois Lie
algebra $\mathfrak{g}=\Lie(\pi_1(\MTM(F)))$ of the pro-unipotent radical of the Tannakian
fundamental group of $\MTM(F)$. By Deligne--Goncharov \cite{DeligneGoncharov} and Borel's
computation of the ranks of $K$-groups of number fields \cite{Borel}, for a number field $F$ the
graded pieces satisfy
\[
\dim_\QQ \big(\mathfrak{g}^{\mathrm{ab}}\big)_n
=\dim_\QQ \Ext^1_{\MTM(F)}(\QQ(0),\QQ(n))
=\begin{cases}
r_1+r_2 & n\ \text{odd}>1,\\
r_2 & n\ \text{even},\\
r_1+r_2 & n=1\ (\text{i.e. }\rank\,\Fx\otimes\QQ),
\end{cases}
\]
and there are no relations forced beyond those visible on generators; equivalently $\mathfrak g$ is
a \emph{free} graded Lie algebra on a set of generators indexed weightwise by these Ext groups. A
free graded Lie algebra is generated by its weightwise generators, so its graded dual coalgebra
$\LG(F)$ is \emph{cogenerated} by the corresponding primitives.

\textbf{(a)} A graded connected coalgebra carries the coradical (primitive) filtration
$F_0\subseteq F_1\subseteq\cdots$, with $F_0=P$ the primitives and $F_{k}=\{x:\widetilde\cobr(x)\in
\sum_{i+j=k-1}F_i\otimes F_j\}$. The intersection $\bigcap_k\ker(\widetilde\cobr^{[k]})$ of kernels
of all iterated coactions is $0$ in a connected graded coalgebra: an element in the intersection has
$\widetilde\cobr$-image vanishing at every depth, forcing it into $F_0=P$. Hence every element is
reconstructed from its iterated cobrackets; by \Cref{prop:terminate} the iteration terminates after
at most $n$ steps, and its leaves are primitives --- weight-one logarithms $\Fx\otimes\QQ$ by (b),
together with the higher-weight primitives of (c). The union $\bigcup_n\bigoplus_{k\le n}P_k$ of all
these primitives is the cogenerating set.
\end{proof}

\begin{remark}[Physical reading, \statusH]
\label{rem:cogen-phys}
Under the dictionary, weight $=$ transcendentality $=$ loop/functional complexity, and cobracket $=$
single discontinuity/cut. \Cref{thm:cogen} then reads: \emph{all amplitude complexity is generated by
iterated cobrackets of two kinds of irreducible piece} --- the weight-one logarithmic building blocks
(each a single cut) \emph{and} the irreducible higher-weight constants (such as $\zeta(3)$) that have
vanishing cobracket and therefore admit no further cut. This is a candidate rigorous counterpart of
the physics folklore that multi-loop symbols are built from iterated discontinuities down to
logarithms and transcendental constants. The status is \textbf{H} because the identification
``cobracket $=$ physical cut'' is a representation-dictionary entry, not a theorem of physics; the
mathematics of cogeneration is \textbf{S}.
\end{remark}

% ==========================================================
\section{Two Load-Bearing Worked Examples}
\label{sec:examples}

We now compute the two examples that connect this rung to its neighbours: the dilogarithm (which
threads Rungs II, IV, V through the five-term relation and Bloch group) and the one-loop cut (the
paradigm instance of ``cobracket $=$ cut'').

\subsection{The symbol and cobracket of the dilogarithm}

\begin{example}[Dilogarithm, five-term relation, Bloch group, \statusS]
\label{ex:dilog}
Let $\Lim_2(x)$ be the motivic dilogarithm and $\logm(x)$ the motivic logarithm (weight one,
$\logm(x)\leftrightarrow x\in\Fx\otimes\QQ$). Its reduced coproduct is
\[
\rcoprod\,\Lim_2(x)=-\,\Lim_1(x)\otimes\logm(x)=\logm(1-x)\otimes\logm(x),
\]
using $\Li_1(x)=-\log(1-x)$. Hence the symbol is
\[
\mathcal S\big(\Li_2(x)\big)=-(1-x)\otimes x\in(\Fx\otimes\QQ)^{\otimes2},
\]
and the cobracket is
\[
\cobr\,\Lim_2(x)=\logm(1-x)\wedge\logm(x)\in\Lambda^2\LG(F)_1.
\]
The two tensor slots are the two weight-one primitives --- physically the two branch loci $x=1$ and
$x=0$ of the dilogarithm, i.e.\ its cut structure.
\end{example}

\paragraph{The five-term relation as a cobracket kernel.}
The Rogers dilogarithm $L(x)=\Li_2(x)+\tfrac12\log(x)\log(1-x)$ satisfies the five-term relation
\[
L(x)+L(y)=L(xy)+L\!\Big(\tfrac{x(1-y)}{1-xy}\Big)+L\!\Big(\tfrac{y(1-x)}{1-xy}\Big),
\]
and its single-valued avatar, the Bloch--Wigner function $D(z)=\im(\Li_2(z))+\arg(1-z)\log|z|$,
satisfies the clean form
\[
D(u)+D(v)+D\!\Big(\tfrac{1-u}{1-uv}\Big)+D(1-uv)+D\!\Big(\tfrac{1-v}{1-uv}\Big)=0 .
\]

\begin{proposition}[Weight-two primitives and the Bloch group, \statusS]
\label{prop:bloch}
Let $B(F)=\ZZ[F\setminus\{0,1\}]/(\text{five-term relations})$ be the Bloch group. The weight-two
part of $\LG(F)$ is, up to isogeny, identified with $B(F)\otimes\QQ$; under this identification the
cobracket is the map
\[
\cobr\colon \LG(F)_2\longrightarrow \Lambda^2\big(\Fx\otimes\QQ\big),
\qquad \{x\}\longmapsto (1-x)\wedge x,
\]
and its kernel $P_2$ consists exactly of the $\QQ$-combinations of Bloch--Wigner symbols satisfying
the five-term relation. Consequently the five-term relation is precisely the statement that a
distinguished alternating sum of weight-two elements is a \emph{primitive} (has vanishing cobracket).
\end{proposition}

\begin{proof}
Define $\{x\}\in\LG(F)_2$ as the class of $\Lim_2(x)$. By \Cref{ex:dilog},
$\cobr\{x\}=(1-x)\wedge x$ in $\Lambda^2(\Fx\otimes\QQ)=\Lambda^2\LG(F)_1$ (\Cref{thm:cogen}(b)). A
direct computation --- expand $(1-\xi)\wedge\xi$ for each of the five cross-ratio arguments and use
bilinearity and antisymmetry of $\wedge$ --- shows the five-term combination
$\sum(-1)^i\{[\cdots]\}$ maps to $0$ under $\cobr$; this is the well-known verification that the
Bloch--Wigner symbol respects the five-term relation at the level of $\Lambda^2$. Hence the
five-term combination lies in $\ker\cobr=P_2$. Zagier--Bloch--Suslin
\cite{ZagierPolylog,BlochBook} identify $\ker(\cobr|_{\LG(F)_2})$ with the relations defining
$B(F)\otimes\QQ$, giving the stated identification.
\end{proof}

\begin{remark}[Forward pointer to the regulator, \statusS]
\Cref{prop:bloch} is exactly what licenses Rung V's Bloch--Wigner regulator: the well-definedness of
$D\colon B(F)\to\RR$ rests on $D$ respecting the five-term relation, i.e.\ on the vanishing, inside
$\LG(F)$, of the cobracket combination $\sum(-1)^i D([\cdots])$. The regulator's very existence is a
shadow of a cobracket kernel computed here.
\end{remark}

\subsection{The one-loop cut as the first coaction slot}

Here $\Disc_s\,\Amp:=\Amp(se^{2\pi i})-\Amp(s)$ denotes the discontinuity of the multivalued
function $\Amp$ across the branch cut emanating from $s=0$, i.e.\ the jump induced by the
Picard--Lefschetz monodromy operator that encircles the vanishing locus of the kinematic invariant
$s$; it is the numerical incarnation of the comodule coaction of \Cref{rem:comodule}.

\begin{proposition}[Discontinuity computes the first coaction slot, \statusS]
\label{prop:disc}
Let $\Am\in\HH$ be a motivic amplitude object with $\rcoprod(\Am)=\sum_i\Am_{i,1}\otimes\Am_{i,2}$.
Under the period realization, the discontinuity of $\Amp=\per(\Am)$ across the branch point
associated to a weight-one primitive $\logm s$ ($s$ a kinematic invariant vanishing on the cut) is
\begin{equation}
\label{eq:disc}
\Disc_s\,\Amp \;=\; 2\pi i \sum_{i:\ \Am_{i,2}=\logm s}\per(\Am_{i,1}),
\end{equation}
i.e.\ the first tensor factors paired with the second factor $\logm s$. Iterating on $\Am_{i,1}$
recovers the full sequence of multiple discontinuities as deeper coaction slots.
\end{proposition}

\begin{proof}
The monodromy of $\per(\Am)$ around $s=0$ acts on the Betti realization by the Picard--Lefschetz
transformation, whose logarithm is the weight-one nilpotent attached to $\logm s$. Under the motivic
coaction the monodromy operator is dual to the second tensor slot: $\rcoprod$ intertwines analytic
continuation with the $H$-comodule structure (Rung III), so the variation
$\Am\mapsto\Am(se^{2\pi i})-\Am(s)$ picks out exactly the terms whose second factor is $\logm s$,
with coefficient $2\pi i=\per(\QQ(1))$. Realizing gives \eqref{eq:disc}; iterating on the first
factor $\Am_{i,1}$ (itself a lower-weight amplitude object) yields the multiple discontinuities as
iterated first slots.
\end{proof}

\begin{example}[One-loop cut, \statusSH]
\label{ex:oneloop}
For the one-loop bubble/triangle contributing a dilogarithm $\Li_2(1-s/m^2)$, \Cref{ex:dilog} gives
$\rcoprod=\logm(s/m^2)\otimes\logm(1-s/m^2)$ (up to the arguments' normalization), so
\Cref{prop:disc} returns $\Disc_{s}\,\Amp=2\pi i\,\log(s/m^2)$ across the physical threshold. The
single cut $\cobr$ has computed the imaginary part / unitarity discontinuity of the loop integral
directly from the coaction, without evaluating the integral. This is the paradigm instance of the
dictionary entry ``cobracket $\cobr$ $\leftrightarrow$ factorization channel, cut, boundary, or
information split'' made into an actual computation. The mathematics is \textbf{S}; the reading of a
Feynman cut as ``the'' physical meaning of $\cobr$ is \textbf{H}.
\end{example}

% ==========================================================
\section{The Non-Tate Obstruction}
\label{sec:obstruction}

The tame, weight-graded polylogarithmic anatomy of \Cref{thm:cogen} is not universal. The following
limitation theorem makes precise exactly where it fails.

\begin{theorem}[Non-Tate Obstruction, \statusS as mathematics]
\label{thm:nontate}
Let $\Am$ be a motivic amplitude object whose motivic lift has, as a subquotient, the motive
$H^1(E)$ of an elliptic curve $E/k$ with $\End(E)=\ZZ$ (or, more generally, a non-Tate simple
motive). Then:
\begin{enumerate}
\item[(i)] $\Am$ is not a comodule element over the mixed Tate Hopf algebra $\HMT$ of iterated
integrals of $d\log$-forms;
\item[(ii)] the weight-graded polylogarithmic anatomy of \Cref{thm:cogen} is unavailable: the
primitives are no longer exhausted by $\Fx\otimes\QQ$, and the period matrix contains the elliptic
periods $\omega_1,\omega_2$ (and quasi-periods $\eta_1,\eta_2$) of $E$, not $\QQ$-linear
combinations of multiple zeta values;
\item[(iii)] one must replace $\HMT$ by an elliptic-polylogarithm coalgebra, and \Cref{thm:cad}
holds only relative to that larger Hopf algebra.
\end{enumerate}
\end{theorem}

\begin{proof}
\textbf{(ii)} The simple objects of $\MTM(k)$ are only the Tate twists $\QQ(n)$, of Hodge type
$(-n,-n)$; $H^1(E)$ is simple of rank two with $h^{1,0}=h^{0,1}=1$, hence not Tate. Its period matrix
$\left(\begin{smallmatrix}\omega_1&\omega_2\\\eta_1&\eta_2\end{smallmatrix}\right)$ has determinant
$2\pi i$ (Legendre relation), and by transcendence results $\omega_1$ is not a $\QQ$-linear
combination of powers of $\pi$ and multiple zeta values for $E$ without complex multiplication.
\textbf{(i)} If $\Am$ were a comodule element over $\HMT$, its coaction would express all its anatomy
using only Tate generators, contradicting the presence of $H^1(E)$ as a subquotient with genuinely
modular ($\mathrm{SL}_2(\ZZ)$) monodromy. \textbf{(iii)} The correct home is the Hopf algebra of
iterated integrals of modular forms/functions on $E$ (Levin--Racinet \cite{LevinRacinet};
Broedel--Duhr--Dulat--Tancredi \cite{BDDT}); over this larger algebra the comodule hypothesis of
\Cref{thm:cad} is restored.
\end{proof}

\begin{remark}[The precise, citable limitation, \statusS]
\Cref{thm:nontate} is the exact form of the standard caveat ``not every physical observable is known
to be a period expressible in the tame (mixed Tate) coalgebra.'' It converts a vague warning into a
theorem with a named obstruction ($H^1(E)$ as subquotient) and a named remedy (elliptic
polylogarithms). Status-monotonicity (\Cref{def:monotone}) then forbids advertising the tame
decomposition law as universal.
\end{remark}

% ==========================================================
\section{Cosmic Galois Compatibility and the Graph Side}
\label{sec:cosmic}

\subsection{The cosmic Galois group}

\begin{proposition}[Cosmic Galois compatibility, \statusHP]
\label{prop:cosmic}
Suppose a cosmic Galois group $\Gc$ acts on the Hopf algebra $\HH$ of motivic periods by Hopf
automorphisms compatible with $\coprod$. Then the action descends through the period realization to
an action on the numerical amplitude ring commuting with the coaction-transported decomposition of
\Cref{thm:cad}.
\end{proposition}

\begin{proof}[Proof (conditional/heuristic).]
Formally immediate if $\Gc\subseteq\Aut^\otimes(\omega)$, the Tannakian automorphism group of the
fibre functor $\omega=\per$, acts by Hopf automorphisms: it then commutes with the comodule
structure by definition, and \Cref{thm:cad} transports this equivariance through
$\Real_\alpha=\per$. The entire content is in the antecedent: a precise definition of $\Gc$ for a
\emph{general} QFT is open (Brown's conjecture \cite{BrownCosmic}); verified instances are the
coaction on $\phi^4$ periods up to high loop order (Panzer--Schnetz \cite{PanzerSchnetz}), which give
status-\textbf{S} evidence for special cases without establishing the general statement.
\end{proof}

This is the most speculative claim of the rung; by \Cref{def:monotone} it is labelled \statusHP{} and
may not be upgraded.

\subsection{Connes--Kreimer: the decomposition principle on the graph side}

The same formal Hopf-algebraic grammar governs the combinatorial side of renormalization.

\begin{theorem}[Connes--Kreimer realizes the decomposition principle, \statusS]
\label{thm:ck}
For the Connes--Kreimer Hopf algebra $\HCK$ of Feynman graphs, graded by loop number, with coproduct
\[
\coprod(\Gamma)=\Gamma\otimes1+1\otimes\Gamma+\sum_{\gamma\subsetneq\Gamma}\gamma\otimes\Gamma/\gamma,
\]
the antipode $S(\Gamma)=-\Gamma-\sum_{\gamma\subsetneq\Gamma}S(\gamma)\cdot(\Gamma/\gamma)$ computes
the BPHZ renormalization counterterm; the renormalized Feynman-rules character is the Birkhoff
decomposition $\varphi_R=\varphi_+$ of the loop $\varphi\colon\HCK\to\CC$ in the group of characters,
relative to a Rota--Baxter splitting $\CC=\CC_+\oplus\CC_-$.
\end{theorem}

\begin{proof}[Proof (Connes--Kreimer \cite{ConnesKreimer}).]
$(\HCK,\coprod)$, graded by loop number, is connected, hence has a unique antipode making it Hopf.
Multiplicativity of $\varphi$ under the Rota--Baxter splitting yields the BPHZ formula as the
Birkhoff decomposition of $\varphi$. This is the \emph{same} formal grammar as the Goncharov
coproduct \eqref{eq:goncharov}: where Goncharov's $\coprod$ decomposes the \emph{value} of an
integral (period side), Connes--Kreimer's $\coprod$ decomposes the \emph{graph} (combinatorial
side); the two are compatible via the period map (Feynman rules $=\per\circ\mathrm{Mot}$), and their
compatibility square commutes exactly when the amplitude admits a motivic lift (\statusS for mixed
Tate cases, e.g.\ Panzer--Schnetz \cite{PanzerSchnetz}).
\end{proof}

% ==========================================================
\section{The Decomposition Law of Observables}
\label{sec:law}

We now state the emergent property that this rung contributes to the ladder. Everything above
converges on it.

\begin{theorem}[Decomposition Law of Observables, \statusS as mathematics / \statusH as physical reading]
\label{thm:law}
Let $F$ be a number field, $\HH=\HH(F)$ the Hopf algebra of motivic periods, and $\LG(F)=\Hbar/\Hbar^2$
its Lie coalgebra with cobracket $\cobr$ and primitives $P=\bigoplus_n P_n$, $P_1\cong\Fx\otimes\QQ$.
Then every motivic amplitude object $\Am\in\HH_n$ admits a canonical, finite, weight-graded
decomposition:
\begin{enumerate}
\item[(1)] its coalgebraic anatomy tree (\Cref{def:anatomy}) is finite of depth $\le n$
(\Cref{prop:terminate});
\item[(2)] its leaves are irreducible primitives: the weight-one logarithms $\log x$, $x\in\Fx$
(\Cref{thm:cogen}(b)), together with the irreducible higher-weight constants of $\bigoplus_{k\ge2}P_k$
(such as the odd zeta values), each with vanishing cobracket (\Cref{thm:cogen}(c), \Cref{rem:allprim});
\item[(3)] the whole object is cogenerated from these primitives by iterated cobrackets
(\Cref{thm:cogen}(a),(c));
\item[(4)] the geometric realizations transport the decomposition functorially (\Cref{thm:cad}),
while the numerical period realization is the comodule coaction (\Cref{rem:comodule}) whose first slot
computes the physical discontinuity/cut (\Cref{prop:disc}),
\end{enumerate}
subject to the tame hypothesis that $\Am$ lies in the mixed Tate Hopf algebra; when a non-Tate
subquotient appears the law holds only relative to the enlarged elliptic-polylogarithm coalgebra
(\Cref{thm:nontate}).
\end{theorem}

\begin{proof}
Claim (1) is \Cref{prop:terminate}. Claim (2) is \Cref{thm:cogen}(b),(c) together with
\Cref{rem:allprim}. Claim (3) is \Cref{thm:cogen}(a),(c). Claim (4) combines \Cref{thm:cad},
\Cref{rem:comodule}, and \Cref{prop:disc}. The final tame proviso is \Cref{thm:nontate}.
\end{proof}

In the language of the dictionary: \emph{an observable is not an atom; it is a word in a graded Lie
coalgebra, spelled from irreducible primitives --- logarithmic letters in weight one and irreducible
constants in higher weight --- and the cobracket is the grammar that governs how the word is read as
a sequence of cuts.} This is the emergent property of Rung IV.

\begin{center}
\begin{tikzcd}[column sep=large, row sep=large]
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\
\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})
\end{tikzcd}
\end{center}

The top row is the coalgebraic anatomy; the bottom row is its numerical shadow; the vertical arrows
are the period realization. The diagram commutes by \Cref{thm:cad} and \Cref{prop:disc}: \emph{to
decompose the observable is to decompose the motive and then measure}.

% ==========================================================
\section{Discussion}
\label{sec:discussion}

\subsection{Position in the ladder}

Rung IV supplies the \emph{operation} that the neighbouring rungs presuppose. Rung III (motives)
hands over the actually-constructed Hopf algebra $\HH(F)$ on which $\coprod$ and $\cobr$ act; without
it, the coproduct would be a formal operation on an unconstructed object. Rung V (regulators) picks
out the single realization $\alpha=\per$ from the family in \Cref{thm:cad}, and the well-definedness
of its Bloch--Wigner regulator is a shadow of the cobracket kernel of \Cref{prop:bloch}. Rung II's
symbol is the maximal iteration of the reduced coproduct (\Cref{def:symbol}); Rung I's raw ratios
$\Fx$ are literally the weight-one primitives $P_1$ (\Cref{thm:cogen}(b)). The core object thus
touches every other rung.

\subsection{Limitations}

\begin{enumerate}
\item Not every mathematical analogy is a physical theory. Our strongest results
(\Cref{thm:welldef,thm:cogen,thm:cad}) are status \textbf{S} as mathematics; their universal
physical reading is status \textbf{H} and is flagged as such at each occurrence.
\item Motives are not literally ``the functions of'' an object; the functional-essence reading is
status \textbf{H} throughout. We never present it as Grothendieck's definition.
\item There is no single universal functor $\mathrm{Math}\to\mathrm{Phys}$; each realization
$r_\alpha$ is a local, domain-indexed channel.
\item Not every physical observable is a period expressible in the tame mixed Tate coalgebra:
\Cref{thm:nontate} makes this a precise, citable limitation.
\item The cosmic Galois group (\Cref{prop:cosmic}) is the most speculative component; it retains
status \statusHP{} and, by \Cref{def:monotone}, cannot be upgraded by composition.
\end{enumerate}

\subsection{Epistemic status statistics}

For transparency (following \Cref{sec:shp}) we tabulate the status labels attached to the numbered
results of this paper.

\begin{center}
\renewcommand{\arraystretch}{1.2}
\begin{tabular}{l|c|p{7cm}}
\textbf{Status} & \textbf{Count} & \textbf{Results} \\ \hline
\textbf{S} (standard) & 12 &
\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},
\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},
\ref{prop:disc}, \ref{thm:nontate}, \ref{thm:ck} \\
\textbf{S/H} (std.\ math, heur.\ physics) & 2 & \Cref{ex:oneloop}, \Cref{thm:law} \\
\textbf{H} (heuristic) & 2 & \Cref{rem:bite}, \Cref{rem:cogen-phys} \\
\textbf{H/P} (heur.\/speculative) & 1 & \Cref{prop:cosmic} \\
\end{tabular}
\end{center}

The core structural spine of the paper is entirely status \textbf{S}; the physical readings are
quarantined as \textbf{H}, and the single most speculative claim (cosmic Galois) is \textbf{H/P}.

\subsection{Open problems}

\begin{enumerate}
\item A rigorous general proof (or disproof) that the positive-geometry residue tree of Rung I /
cluster-coordinate combinatorics is isomorphic to the motivic coaction tree of this rung. This is
arguably the single most interesting open problem surfaced by the library.
\item A precise general definition of the cosmic Galois group $\Gc$ for an arbitrary QFT (Brown's
conjecture, \Cref{prop:cosmic}); track the recent $K$-theoretic reformulations of the Goncharov Lie
coalgebra \cite{KRS,GKLZ} for any bearing on it.
\item A dedicated comparison of the informal ``cut/discontinuity'' operations of the amplitudes
literature (\Cref{prop:disc}) against the formal Beilinson/Borel regulator machinery of Rung V.
\item Extension of the cogeneration theorem (\Cref{thm:cogen}) to the elliptic and modular non-Tate
regime obstructed in \Cref{thm:nontate}: what replaces $P_1\cong\Fx\otimes\QQ$ once one passes to the
elliptic-polylogarithm coalgebra?
\end{enumerate}

\subsection{Recent progress on the core object}

Two very recent constructions bear directly on \Cref{thm:cogen}. Kupers--Rudenko--Sierra \cite{KRS}
give an independent $K$-theoretic construction of exactly this rung's central object, defining the
Goncharov Lie coalgebra via the $E_\infty$-homology of general linear groups $GL(F)$, determining its
structure using Steinberg modules, computing the cobracket, and constructing motivic and Hodge
realizations, thereby expressing $K_4^{(3)}(F)$ and the indecomposable part of $K_5^{(3)}(F)$ in
terms of Goncharov's weight-three polylogarithmic complex. Greenberg--Kaufman--Li--Zickert
\cite{GKLZ} give a complementary explicit construction directly from multiple polylogarithms. Both
strengthen the status-\textbf{S} footing of the cogeneration theorem.

% ==========================================================
\section{Conclusion}
\label{sec:conclusion}

We have constructed the Goncharov Lie coalgebra $\LG(F)$ as the space of indecomposables of a
connected graded Hopf algebra of motivic periods, proved from first principles that its cobracket is
well-defined and satisfies co-Jacobi (\Cref{thm:welldef}), and established the cogeneration theorem
(\Cref{thm:cogen}) identifying the weight-one primitives with $\Fx\otimes\QQ$ and showing that the
primitives of \emph{all} weights --- the logarithms together with the irreducible higher-weight
constants (\Cref{rem:allprim}) --- cogenerate the whole coalgebra. We transported the coaction through
the geometric Tannakian realizations (\Cref{thm:cad}), identified the numerical period realization as
Brown's comodule coaction (\Cref{rem:comodule}), computed the one-loop cut as its first coaction slot
(\Cref{prop:disc}), identified the five-term relation as a cobracket kernel (\Cref{prop:bloch}), and
delimited the tame regime with the Non-Tate Obstruction (\Cref{thm:nontate}). The synthesis is the
\emph{decomposition law of observables} (\Cref{thm:law}): an observable is a word in a graded Lie
coalgebra, spelled from irreducible primitives --- logarithmic letters in weight one and irreducible
constants in higher weight --- and the cobracket is the grammar of its cuts.

The core thesis of the library is thereby made precise on this rung: \emph{a Goncharov-style Lie
coalgebra is the bookkeeping system for how physical observables decompose into irreducible
informational constituents.} What remains --- the passage from this pre-numerical anatomy to an
actual measured real number --- is the task of Rung V; and the number it returns is itself a new
element of Rung I's domain $\Fx$, closing the ladder into a loop.

% ==========================================================
\begin{thebibliography}{99}

\bibitem{GoncharovMPL}
A.~B. Goncharov, \emph{Multiple polylogarithms and mixed Tate motives}, arXiv:math/0103059 (2001).

\bibitem{GoncharovGalois}
A.~B. Goncharov, \emph{Galois symmetries of fundamental groupoids and noncommutative geometry},
Duke Math. J. \textbf{128} (2005), 209--284; arXiv:math/0208144.

\bibitem{GSVV}
A.~B. Goncharov, M. Spradlin, C. Vergu, A. Volovich, \emph{Classical Polylogarithms for Amplitudes
and Wilson Loops}, Phys. Rev. Lett. \textbf{105} (2010) 151605; arXiv:1006.5703.

\bibitem{BrownMTZ}
F. Brown, \emph{Mixed Tate motives over $\mathbb{Z}$}, Ann. of Math. \textbf{175} (2012), 949--976;
arXiv:1102.1312.

\bibitem{BrownDecomp}
F. Brown, \emph{On the decomposition of motivic multiple zeta values}, in \emph{Galois--Teichm\"uller
Theory and Arithmetic Geometry}, Adv. Stud. Pure Math. \textbf{63} (2012), 31--58; arXiv:1102.1310.

\bibitem{BrownCosmic}
F. Brown, \emph{Feynman amplitudes, coaction principle, and cosmic Galois group}, Commun. Number
Theory Phys. \textbf{11} (2017), 453--556; arXiv:1512.06409.

\bibitem{BrownPeriods}
F. Brown, \emph{Periods and Feynman amplitudes}, arXiv:1512.09265 (2015).

\bibitem{BrownSVMZV}
F. Brown, \emph{Single-valued periods and multiple zeta values}, Forum Math. Sigma \textbf{2}
(2014), e25; arXiv:1309.5309.

\bibitem{PanzerSchnetz}
E. Panzer, O. Schnetz, \emph{The Galois coaction on $\phi^4$ periods}, Commun. Number Theory Phys.
\textbf{11} (2017), 657--705; arXiv:1603.04289.

\bibitem{ConnesKreimer}
A. Connes, D. Kreimer, \emph{Renormalization in quantum field theory and the Riemann--Hilbert
problem I: The Hopf algebra structure of graphs and the main theorem}, Comm. Math. Phys. \textbf{210}
(2000), 249--273; arXiv:hep-th/9912092.

\bibitem{DeligneGoncharov}
P. Deligne, A.~B. Goncharov, \emph{Groupes fondamentaux motiviques de Tate mixte}, Ann. Sci. \'Ecole
Norm. Sup. \textbf{38} (2005), 1--56; arXiv:math/0302267.

\bibitem{DuhrGanglRhodes}
C. Duhr, H. Gangl, J. Rhodes, \emph{From polygons and symbols to polylogarithmic functions}, JHEP
\textbf{10} (2012) 075; arXiv:1110.0458.

\bibitem{Michaelis}
W. Michaelis, \emph{Lie coalgebras}, Adv. Math. \textbf{38} (1980), 1--54.

\bibitem{KRS}
A. Kupers, D. Rudenko, I. Sierra, \emph{The Goncharov Lie coalgebra of a field}, arXiv:2606.23863
(2026).

\bibitem{GKLZ}
Z. Greenberg, D. Kaufman, H. Li, C.~K. Zickert, \emph{The Lie coalgebra of multiple polylogarithms},
J. Algebra \textbf{645} (2024), 164--182; arXiv:2203.11588.

\bibitem{BDDT}
J. Broedel, C. Duhr, F. Dulat, L. Tancredi, \emph{Elliptic polylogarithms and iterated integrals on
elliptic curves}, JHEP \textbf{05} (2018) 093; arXiv:1712.07089.

\bibitem{LevinRacinet}
A. Levin, G. Racinet, \emph{Towards multiple elliptic polylogarithms}, arXiv:math/0703237.

\bibitem{ArkaniHamed}
N. Arkani-Hamed, Y. Bai, T. Lam, \emph{Positive geometries and canonical forms}, JHEP \textbf{11}
(2017) 039; arXiv:1703.04541.

\bibitem{BlochKriz}
S. Bloch, I. Kriz, \emph{Mixed Tate Motives}, Ann. of Math. \textbf{140} (1994), 557--605.

\bibitem{Borel}
A. Borel, \emph{Cohomologie de $\mathrm{SL}_n$ et valeurs de fonctions z\^eta aux points entiers},
Ann. Sc. Norm. Super. Pisa Cl. Sci. (4) \textbf{4} (1977), 613--636.

\bibitem{ZagierPolylog}
D. Zagier, \emph{Polylogarithms, Dedekind zeta functions and the algebraic $K$-theory of fields}, in
\emph{Arithmetic Algebraic Geometry}, Progr. Math. \textbf{89}, Birkh\"auser, 1991, pp. 391--430.

\bibitem{ZagierBW}
D. Zagier, \emph{The Bloch--Wigner--Ramakrishnan polylogarithm function}, Math. Ann. \textbf{286}
(1990), 613--624.

\bibitem{BlochBook}
S. Bloch, \emph{Higher Regulators, Algebraic $K$-Theory, and Zeta Functions of Elliptic Curves},
CRM Monograph Series \textbf{11}, American Mathematical Society, 2000.

\bibitem{KontsevichZagier}
M. Kontsevich, D. Zagier, \emph{Periods}, in \emph{Mathematics Unlimited --- 2001 and Beyond},
Springer, 2001, pp. 771--808.

\bibitem{Chen}
K.-T. Chen, \emph{Iterated path integrals}, Bull. Amer. Math. Soc. \textbf{83} (1977), 831--879.

\bibitem{DuhrTASI}
C. Duhr, \emph{Mathematical aspects of scattering amplitudes}, in \emph{Journeys Through the
Precision Frontier: Amplitudes for Colliders} (TASI 2014), World Scientific, 2016, pp. 419--476;
arXiv:1411.7538.

\end{thebibliography}

\end{document}
</stdin>
warning: Skill descriptions were shortened to fit the 2% skills context budget. Codex can still see every skill, but some descriptions are shorter. Disable unused skills or plugins to leave more room for the rest.
hook: SessionStart
hook: SessionStart
hook: SessionStart
hook: SessionStart
hook: SessionStart Completed
hook: SessionStart Completed
hook: SessionStart Completed
hook: SessionStart Completed
hook: UserPromptSubmit
hook: UserPromptSubmit Failed
codex
I’ll check the live `.tex` file rather than relying only on the pasted copy, then run a compile/log pass so the line-numbered findings are grounded in actual LaTeX output.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'git status --short' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
?? .knowledge-base.md
?? images/
?? lean/
?? papers/
?? regulators-period-pairing.aux
?? regulators-period-pairing.fdb_latexmk
?? regulators-period-pairing.fls
?? regulators-period-pairing.log
?? regulators-period-pairing.out
?? regulators-period-pairing.pdf
?? regulators-period-pairing.toc
?? reviews/
?? scripts/
?? src/

exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^|/)papers/latex/lie-coalgebra-of-observables'"\\.tex"'$|(''^|/)AGENTS'"\\.md"'$|(''^|/)latexmkrc$|(''^|/)Makefile$'"'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 125ms:
papers/latex/lie-coalgebra-of-observables.tex

codex
The repo currently has the paper as an untracked file tree, so I’m treating it as user work and only reading/compiling into a temp output directory. Next I’m checking the actual compiler diagnostics and cross-reference/citation warnings.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'command -v latexmk' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Library/TeX/texbin/latexmk

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'command -v pdflatex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Library/TeX/texbin/pdflatex

exec
/usr/local/bin/zsh -lc "rg -n '\\\\Cref|\\\\ref|\\\\eqref|\\\\cite|\\\\label|undefined|Overfull|Underfull|DeclareMathOperator|newcommand|renewcommand|AddEverypageHook|bibliography' papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
44:\DeclareMathOperator{\Ext}{Ext}
45:\DeclareMathOperator{\Real}{Real}
46:\DeclareMathOperator{\Aut}{Aut}
47:\DeclareMathOperator{\End}{End}
48:\DeclareMathOperator{\Hom}{Hom}
49:\DeclareMathOperator{\MTM}{MTM}
50:\DeclareMathOperator{\MM}{MM}
51:\DeclareMathOperator{\DM}{DM}
52:\DeclareMathOperator{\coker}{coker}
53:\DeclareMathOperator{\im}{im}
54:\DeclareMathOperator{\id}{id}
55:\DeclareMathOperator{\Disc}{Disc}
56:\DeclareMathOperator{\Prim}{Prim}
57:\DeclareMathOperator{\Sym}{Sym}
58:\DeclareMathOperator{\gr}{gr}
59:\DeclareMathOperator{\Lie}{Lie}
60:\DeclareMathOperator{\rank}{rank}
62:\newcommand{\HH}{\mathcal{H}}
63:\newcommand{\Hbar}{\overline{\mathcal{H}}}
64:\newcommand{\LG}{\mathcal{L}_{G}}
65:\newcommand{\Lc}{\mathcal{L}}
66:\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
67:\newcommand{\Amp}{\mathcal{A}}
68:\newcommand{\per}{\operatorname{per}}
69:\newcommand{\wt}{\operatorname{wt}}
70:\newcommand{\dep}{\operatorname{dep}}
71:\newcommand{\Li}{\operatorname{Li}}
72:\newcommand{\QQ}{\mathbb{Q}}
73:\newcommand{\RR}{\mathbb{R}}
74:\newcommand{\CC}{\mathbb{C}}
75:\newcommand{\ZZ}{\mathbb{Z}}
76:\newcommand{\PP}{\mathbb{P}}
77:\newcommand{\GG}{\mathbb{G}}
78:\newcommand{\Fx}{F^{\times}}
79:\renewcommand{\coprod}{\Delta}
80:\newcommand{\rcoprod}{\Delta'}
81:\newcommand{\cobr}{\delta}
82:\newcommand{\mfr}{\mathfrak{m}}
83:\newcommand{\logm}{\log^{\mathfrak{m}}}
84:\newcommand{\Lim}{\Li^{\mathfrak{m}}}
85:\newcommand{\tensor}{\otimes}
86:\newcommand{\Gc}{G_{c}}
87:\newcommand{\HCK}{H_{\mathrm{CK}}}
88:\newcommand{\HMT}{H_{\mathrm{MT}}}
91:\newcommand{\statusS}{{\normalfont\sffamily\bfseries[S]}}
92:\newcommand{\statusH}{{\normalfont\sffamily\bfseries[H]}}
93:\newcommand{\statusP}{{\normalfont\sffamily\bfseries[P]}}
94:\newcommand{\statusSH}{{\normalfont\sffamily\bfseries[S/H]}}
95:\newcommand{\statusHP}{{\normalfont\sffamily\bfseries[H/P]}}
99:\AddEverypageHook{%
169:\label{sec:intro}
194:\label{sec:ladder}
201:\renewcommand{\arraystretch}{1.35}
222:\item \Cref{sec:dictionary} reproduces, verbatim, the mathematics-to-physics dictionary and
225:\item \Cref{sec:framework} develops the coalgebra/comodule/Hopf-algebra machinery from first
227:\item \Cref{sec:cobracket} proves the \emph{cobracket well-definedness theorem}
228:(\Cref{thm:welldef}): the reduced coproduct descends to indecomposables, its
231:\item \Cref{sec:goncharov} defines the Goncharov Lie coalgebra $\LG(F)$, records Goncharov's
234:\item \Cref{sec:main} proves the main structural theorems: Conditional Amplitude Decomposition
235:(\Cref{thm:cad}), termination and primitivity of the anatomy tree (\Cref{prop:terminate}), and
236:the \emph{cogeneration theorem} (\Cref{thm:cogen}) with $P_1\cong\Fx\otimes\QQ$.
237:\item \Cref{sec:examples} carries out the two load-bearing worked examples: the symbol and
238:cobracket of the dilogarithm (\Cref{ex:dilog}) with the five-term relation and Bloch group, and
239:the one-loop cut computed as the first coaction slot (\Cref{prop:disc}).
240:\item \Cref{sec:obstruction} proves the Non-Tate Obstruction theorem (\Cref{thm:nontate}),
241:delimiting the tame regime, and \Cref{sec:cosmic} states the (speculative) cosmic-Galois
243:\item \Cref{sec:law} states the emergent \emph{decomposition law of observables}.
244:\Cref{sec:discussion} discusses limitations, tabulates status statistics, and lists open problems;
245:\Cref{sec:conclusion} concludes.
253:\label{sec:dictionary}
262:\renewcommand{\arraystretch}{1.2}
292:\label{sec:shp}
297:\renewcommand{\arraystretch}{1.3}
310:\label{def:monotone}
324:\label{sec:framework}
332:\label{def:coalg}
341:\label{def:comod}
348:\label{def:hopf}
364:\label{def:rcoprod}
373:\label{lem:notadpole}
389:\label{lem:rcoass}
400:$\Hbar^{\otimes 3}$ by \Cref{lem:notadpole} applied slotwise.
406:\label{def:indec}
417:The point of \Cref{sec:cobracket} is that $\Lc$ carries a canonical Lie \emph{coalgebra}
422:\label{sec:cobracket}
431:\label{def:cobracket}
439:which is well defined by \Cref{thm:welldef} below. Concretely, for
449:\label{thm:welldef}
481:(\Cref{lem:notadpole}). Then $(x\otimes1)\rcoprod y=\sum_j xc_j\otimes d_j$; its left factors
495:by \Cref{lem:notadpole} every term of $\rcoprod$ on $\Hbar_n$ has both factors of weight $\ge1$
507:cobracket $\cobr$ of \Cref{def:cobracket} up to the identification $\pi=\tfrac12(\id-\tau)$ on the
511:For co-Jacobi we lift back to $\Hbar$, where $\rcoprod$ is coassociative (\Cref{lem:rcoass}):
517:(Michaelis \cite{Michaelis}). Concretely, expanding $(\cobr\otimes\id)\cobr$ through
525:\label{rem:duality}
526:\Cref{thm:welldef} is the exact dual of a familiar statement: for a graded connected commutative
545:\label{sec:goncharov}
550:\label{def:goncharov}
560:the space of indecomposables of $\Cref{def:indec}$, equipped with the weight grading and the
561:cobracket $\cobr$ of \Cref{def:cobracket}, whose well-definedness is \Cref{thm:welldef}.
565:field is the theorem of Deligne--Goncharov \cite{DeligneGoncharov}, Bloch--Kriz \cite{BlochKriz},
566:and Levine, building on the mixed Tate motive formalism; Brown's work \cite{BrownMTZ} completes the
576:\label{eq:goncharov}
585:the arithmetic mechanism behind the ``cuts'' of the physics dictionary (\Cref{sec:examples}).
587:\begin{proposition}[Coassociativity of \eqref{eq:goncharov}, \statusS]
588:\label{prop:goncharov-coass}
589:The coproduct \eqref{eq:goncharov} is coassociative and, together with the shuffle product and the
593:\begin{proof}[Proof (Goncharov \cite{GoncharovGalois}).]
598:product and gradedness are Goncharov's Theorem in \cite{GoncharovGalois}; connectedness is
605:\label{def:symbol}
617:polylogarithms; \Cref{ex:dilog} computes it for the dilogarithm. The relation to the cobracket is
623:\label{sec:main}
628:\label{thm:cad}
640:\label{eq:cad}
647:\label{rem:comodule}
648:The physically relevant ``period realization'' is \emph{not} an instance of \Cref{thm:cad}: the
653:\cite{BrownCosmic,BrownPeriods}), and $\rho$ is a comodule morphism intertwining the coproduct of
658:The decomposition \eqref{eq:cad} then holds in the comodule form
661:coproduct on polylogarithms. \Cref{prop:disc} below is the concrete numerical shadow of this
673:using the intertwining hypothesis gives \eqref{eq:cad}. Existence of $r_\alpha$ as a graded
680:\label{rem:bite}
681:As pure algebra, \Cref{thm:cad} is a formal property of coproduct-compatible Hopf homomorphisms ---
686:\cite{PanzerSchnetz}). For amplitudes requiring elliptic or higher motivic structures the comodule
687:hypothesis fails over the Tate Hopf algebra (\Cref{thm:nontate}); the decomposition is then only
694:\label{def:anatomy}
703:\label{prop:terminate}
706:between $1$ and $n$; the weight-one primitives are logarithms (\Cref{thm:cogen}(b)), but higher-weight
713:By \Cref{lem:notadpole} every term of $\rcoprod(\Am)$ has both factors of weight $\ge1$ summing to
730:\label{thm:cogen}
751:\label{rem:allprim}
753:The dual Lie algebra of \Cref{thm:cogen}(c) is free on generators in each odd weight $\ge3$, so it is
756:logarithms can reach. The physical reading (\Cref{rem:cogen-phys}) must therefore include these
768:$p+q$ with $p,q\ge1$, \Cref{prop:terminate} gives $\cobr|_{\LG(F)_1}=0$, so $P_1=\LG(F)_1$.
772:fundamental group of $\MTM(F)$. By Deligne--Goncharov \cite{DeligneGoncharov} and Borel's
773:computation of the ranks of $K$-groups of number fields \cite{Borel}, for a number field $F$ the
794:reconstructed from its iterated cobrackets; by \Cref{prop:terminate} the iteration terminates after
801:\label{rem:cogen-phys}
803:single discontinuity/cut. \Cref{thm:cogen} then reads: \emph{all amplitude complexity is generated by
815:\label{sec:examples}
824:\label{ex:dilog}
854:\label{prop:bloch}
868:Define $\{x\}\in\LG(F)_2$ as the class of $\Lim_2(x)$. By \Cref{ex:dilog},
869:$\cobr\{x\}=(1-x)\wedge x$ in $\Lambda^2(\Fx\otimes\QQ)=\Lambda^2\LG(F)_1$ (\Cref{thm:cogen}(b)). A
875:\cite{ZagierPolylog,BlochBook} identify $\ker(\cobr|_{\LG(F)_2})$ with the relations defining
880:\Cref{prop:bloch} is exactly what licenses Rung V's Bloch--Wigner regulator: the well-definedness of
891:$s$; it is the numerical incarnation of the comodule coaction of \Cref{rem:comodule}.
894:\label{prop:disc}
899:\label{eq:disc}
912:with coefficient $2\pi i=\per(\QQ(1))$. Realizing gives \eqref{eq:disc}; iterating on the first
918:\label{ex:oneloop}
919:For the one-loop bubble/triangle contributing a dilogarithm $\Li_2(1-s/m^2)$, \Cref{ex:dilog} gives
921:\Cref{prop:disc} returns $\Disc_{s}\,\Amp=2\pi i\,\log(s/m^2)$ across the physical threshold. The
931:\label{sec:obstruction}
933:The tame, weight-graded polylogarithmic anatomy of \Cref{thm:cogen} is not universal. The following
937:\label{thm:nontate}
944:\item[(ii)] the weight-graded polylogarithmic anatomy of \Cref{thm:cogen} is unavailable: the
948:\item[(iii)] one must replace $\HMT$ by an elliptic-polylogarithm coalgebra, and \Cref{thm:cad}
962:iterated integrals of modular forms/functions on $E$ (Levin--Racinet \cite{LevinRacinet};
963:Broedel--Duhr--Dulat--Tancredi \cite{BDDT}); over this larger algebra the comodule hypothesis of
964:\Cref{thm:cad} is restored.
968:\Cref{thm:nontate} is the exact form of the standard caveat ``not every physical observable is known
971:polylogarithms). Status-monotonicity (\Cref{def:monotone}) then forbids advertising the tame
977:\label{sec:cosmic}
982:\label{prop:cosmic}
986:\Cref{thm:cad}.
992:structure by definition, and \Cref{thm:cad} transports this equivariance through
994:\emph{general} QFT is open (Brown's conjecture \cite{BrownCosmic}); verified instances are the
995:coaction on $\phi^4$ periods up to high loop order (Panzer--Schnetz \cite{PanzerSchnetz}), which give
999:This is the most speculative claim of the rung; by \Cref{def:monotone} it is labelled \statusHP{} and
1007:\label{thm:ck}
1018:\begin{proof}[Proof (Connes--Kreimer \cite{ConnesKreimer}).]
1022:coproduct \eqref{eq:goncharov}: where Goncharov's $\coprod$ decomposes the \emph{value} of an
1026:Tate cases, e.g.\ Panzer--Schnetz \cite{PanzerSchnetz}).
1031:\label{sec:law}
1037:\label{thm:law}
1043:\item[(1)] its coalgebraic anatomy tree (\Cref{def:anatomy}) is finite of depth $\le n$
1044:(\Cref{prop:terminate});
1046:(\Cref{thm:cogen}(b)), together with the irreducible higher-weight constants of $\bigoplus_{k\ge2}P_k$
1047:(such as the odd zeta values), each with vanishing cobracket (\Cref{thm:cogen}(c), \Cref{rem:allprim});
1049:(\Cref{thm:cogen}(a),(c));
1050:\item[(4)] the geometric realizations transport the decomposition functorially (\Cref{thm:cad}),
1051:while the numerical period realization is the comodule coaction (\Cref{rem:comodule}) whose first slot
1052:computes the physical discontinuity/cut (\Cref{prop:disc}),
1056:(\Cref{thm:nontate}).
1060:Claim (1) is \Cref{prop:terminate}. Claim (2) is \Cref{thm:cogen}(b),(c) together with
1061:\Cref{rem:allprim}. Claim (3) is \Cref{thm:cogen}(a),(c). Claim (4) combines \Cref{thm:cad},
1062:\Cref{rem:comodule}, and \Cref{prop:disc}. The final tame proviso is \Cref{thm:nontate}.
1078:are the period realization. The diagram commutes by \Cref{thm:cad} and \Cref{prop:disc}: \emph{to
1083:\label{sec:discussion}
1090:out the single realization $\alpha=\per$ from the family in \Cref{thm:cad}, and the well-definedness
1091:of its Bloch--Wigner regulator is a shadow of the cobracket kernel of \Cref{prop:bloch}. Rung II's
1092:symbol is the maximal iteration of the reduced coproduct (\Cref{def:symbol}); Rung I's raw ratios
1093:$\Fx$ are literally the weight-one primitives $P_1$ (\Cref{thm:cogen}(b)). The core object thus
1100:(\Cref{thm:welldef,thm:cogen,thm:cad}) are status \textbf{S} as mathematics; their universal
1107:\Cref{thm:nontate} makes this a precise, citable limitation.
1108:\item The cosmic Galois group (\Cref{prop:cosmic}) is the most speculative component; it retains
1109:status \statusHP{} and, by \Cref{def:monotone}, cannot be upgraded by composition.
1114:For transparency (following \Cref{sec:shp}) we tabulate the status labels attached to the numbered
1118:\renewcommand{\arraystretch}{1.2}
1122:\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},
1123:\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},
1124:\ref{prop:disc}, \ref{thm:nontate}, \ref{thm:ck} \\
1125:\textbf{S/H} (std.\ math, heur.\ physics) & 2 & \Cref{ex:oneloop}, \Cref{thm:law} \\
1126:\textbf{H} (heuristic) & 2 & \Cref{rem:bite}, \Cref{rem:cogen-phys} \\
1127:\textbf{H/P} (heur.\/speculative) & 1 & \Cref{prop:cosmic} \\
1141:conjecture, \Cref{prop:cosmic}); track the recent $K$-theoretic reformulations of the Goncharov Lie
1142:coalgebra \cite{KRS,GKLZ} for any bearing on it.
1144:literature (\Cref{prop:disc}) against the formal Beilinson/Borel regulator machinery of Rung V.
1145:\item Extension of the cogeneration theorem (\Cref{thm:cogen}) to the elliptic and modular non-Tate
1146:regime obstructed in \Cref{thm:nontate}: what replaces $P_1\cong\Fx\otimes\QQ$ once one passes to the
1152:Two very recent constructions bear directly on \Cref{thm:cogen}. Kupers--Rudenko--Sierra \cite{KRS}
1158:\cite{GKLZ} give a complementary explicit construction directly from multiple polylogarithms. Both
1163:\label{sec:conclusion}
1167:well-defined and satisfies co-Jacobi (\Cref{thm:welldef}), and established the cogeneration theorem
1168:(\Cref{thm:cogen}) identifying the weight-one primitives with $\Fx\otimes\QQ$ and showing that the
1170:constants (\Cref{rem:allprim}) --- cogenerate the whole coalgebra. We transported the coaction through
1171:the geometric Tannakian realizations (\Cref{thm:cad}), identified the numerical period realization as
1172:Brown's comodule coaction (\Cref{rem:comodule}), computed the one-loop cut as its first coaction slot
1173:(\Cref{prop:disc}), identified the five-term relation as a cobracket kernel (\Cref{prop:bloch}), and
1174:delimited the tame regime with the Non-Tate Obstruction (\Cref{thm:nontate}). The synthesis is the
1175:\emph{decomposition law of observables} (\Cref{thm:law}): an observable is a word in a graded Lie
1186:\begin{thebibliography}{99}
1288:\end{thebibliography}

exec
/usr/local/bin/zsh -lc 'wc -l papers/latex/lie-coalgebra-of-observables.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
    1290 papers/latex/lie-coalgebra-of-observables.tex

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/lieobs-latex-review papers/latex/lie-coalgebra-of-observables.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 6339ms:
Rc files read (in order):
  NONE
Latexmk: This is Latexmk, John Collins, 9 March 2026. Version 4.88.
Latexmk: making output directory '/tmp/lieobs-latex-review'
No existing .aux file, so I'll make a simple one, and require run of *latex.
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Category 'other':
  Rerun of 'pdflatex' forced or previously required:
    Reason or flag: 'Initial setup'

------------
Run number 1 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/lieobs-latex-review"  "papers/latex/lie-coalgebra-of-observables.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/lie-coalgebra-of-observables.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcore.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathutil.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathparser.code.tex
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.basic
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.trigo
nometric.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.rando
m.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.compa
rison.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.base.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.round
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.misc.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.integ
erarithmetics.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathcalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfloat.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfint.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepoints.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathconst
ruct.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathusage
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorescopes.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoregraphicst
ate.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretransform
ations.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorequick.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreobjects.c
ode.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathproce
ssing.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorearrows.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreshade.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreimage.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreexternal.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorelayers.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretranspare
ncy.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepatterns.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorerdf.code.
tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleshapes.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleplot.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-0-65.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-1-18.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgffor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfkeys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/math/pgfmath.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgffor.code.tex))

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/tikz.cod
e.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryplothan
dlers.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmodulematrix.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarytopaths.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/tikz-cd/tikzlibrarycd.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarymatrix.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryquotes.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryarrows.
meta.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/kvsetkeys/kvsetkeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/kvdefinekeys/kvdefinekeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdfescape/pdfescape.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/ltxcmds/ltxcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdftexcmds/pdftexcmds.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/infwarerr/infwarerr.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hycolor/hycolor.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/nameref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/refcount/refcount.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/gettitlestring/gettitlestring.s
ty (/usr/local/texlive/2026/texmf-dist/tex/latex/kvoptions/kvoptions.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/stringenc/stringenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/pd1enc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/intcalc/intcalc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/puenc.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty

Package everypage Warning: Functionality similar to this package has recently
(everypage)                been implemented in LaTeX. This package is now in
(everypage)                legacy status.
(everypage)                Please, don't use it in new documents and packages.


Package everypage Warning: You appear to be running a version of LaTeX
(everypage)                providing the new functionality.
(everypage)                Doing the best to deliver the original `everypage`
(everypage)                interface on top of it. Strict equivalence is
(everypage)                not possible, breakage may occur.
(everypage)                If truly needed, Use `everypage-1x` to force the
(everypage)                loading of an older code base.

) (/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
 (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
No file lie-coalgebra-of-observables.toc.
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
Underfull \hbox (badness 1490) in paragraph at lines 204--204
[]\OT1/cmr/m/n/12 Field $\OML/cmm/m/it/12 F$\OT1/cmr/m/n/12 , group $\OML/cmm/m
/it/12 F[]$\OT1/cmr/m/n/12 , cross-

Underfull \hbox (badness 10000) in paragraph at lines 205--205
[]$[][]$\OT1/cmr/m/n/12 , it-er-ated in-te-grals,

Underfull \hbox (badness 10000) in paragraph at lines 205--205
\OT1/cmr/m/n/12 weight/depth, the sym-

Underfull \hbox (badness 10000) in paragraph at lines 205--206
[]\OT1/cmr/m/n/12 Transcendental depth $=$

Underfull \hbox (badness 5847) in paragraph at lines 206--207
[]\OT1/cmr/m/n/12 The pre-numerical ob-ject

Underfull \hbox (badness 3635) in paragraph at lines 208--208
\OT1/cmr/m/n/12 co-ho-mol-ogy, pe-riod pair-ing

Underfull \hbox (badness 10000) in paragraph at lines 209--209
[]\OT1/cmr/m/n/12 Recomposition into
[2]

LaTeX Warning: Reference `sec:dictionary' on page 1 undefined on input line 222
.


LaTeX Warning: Reference `sec:framework' on page 1 undefined on input line 225.



LaTeX Warning: Reference `sec:cobracket' on page 1 undefined on input line 227.



LaTeX Warning: Reference `thm:welldef' on page 1 undefined on input line 228.


LaTeX Warning: Reference `sec:goncharov' on page 1 undefined on input line 231.



LaTeX Warning: Reference `sec:main' on page 1 undefined on input line 234.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 235.


LaTeX Warning: Reference `prop:terminate' on page 1 undefined on input line 235
.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 236.


LaTeX Warning: Reference `sec:examples' on page 1 undefined on input line 237.


LaTeX Warning: Reference `ex:dilog' on page 1 undefined on input line 238.


LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 239.


LaTeX Warning: Reference `sec:obstruction' on page 1 undefined on input line 24
0.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 240.


LaTeX Warning: Reference `sec:cosmic' on page 1 undefined on input line 241.


LaTeX Warning: Reference `sec:law' on page 1 undefined on input line 243.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 244
.


LaTeX Warning: Reference `sec:conclusion' on page 1 undefined on input line 245
.


Underfull \hbox (badness 4899) in paragraph at lines 265--266
[]\OT1/cmr/m/n/12 Kinematic/coordinate do-main of

Underfull \hbox (badness 1838) in paragraph at lines 268--269
[]\OT1/cmr/m/n/12 Measurable phys-i-cal num-ber ob-

Underfull \hbox (badness 2376) in paragraph at lines 276--277
[]\OT1/cmr/m/n/12 Passage from mo-tivic ob-ject to

Underfull \hbox (badness 10000) in paragraph at lines 278--279
[]\OT1/cmr/m/n/12 Topological/path/integration-cycle
[3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]
Underfull \hbox (badness 10000) in paragraph at lines 301--301
[]\OT1/cmr/m/n/12 Strong heuris-

Underfull \hbox (badness 10000) in paragraph at lines 301--301
\OT1/cmr/m/n/12 tic representation-
[4] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [5]

LaTeX Warning: Reference `lem:notadpole' on page 1 undefined on input line 400.



LaTeX Warning: Reference `sec:cobracket' on page 1 undefined on input line 417.


[6]

LaTeX Warning: Reference `thm:welldef' on page 1 undefined on input line 439.


LaTeX Warning: Reference `lem:notadpole' on page 1 undefined on input line 481.



LaTeX Warning: Reference `lem:notadpole' on page 1 undefined on input line 495.


[7]

LaTeX Warning: Reference `def:cobracket' on page 1 undefined on input line 507.



LaTeX Warning: Reference `lem:rcoass' on page 1 undefined on input line 511.


LaTeX Warning: Citation `Michaelis' on page 8 undefined on input line 517.


LaTeX Warning: Reference `thm:welldef' on page 1 undefined on input line 526.

[8]

LaTeX Warning: Reference `def:indec' on page 1 undefined on input line 560.


LaTeX Warning: Reference `def:cobracket' on page 1 undefined on input line 561.



LaTeX Warning: Reference `thm:welldef' on page 1 undefined on input line 561.


LaTeX Warning: Citation `DeligneGoncharov' on page 9 undefined on input line 56
5.


LaTeX Warning: Citation `BlochKriz' on page 9 undefined on input line 565.


LaTeX Warning: Citation `BrownMTZ' on page 9 undefined on input line 566.


LaTeX Warning: Reference `sec:examples' on page 1 undefined on input line 585.


LaTeX Warning: Reference `eq:goncharov' on page 9 undefined on input line 587.


LaTeX Warning: Reference `eq:goncharov' on page 9 undefined on input line 589.


LaTeX Warning: Citation `GoncharovGalois' on page 9 undefined on input line 593
.


LaTeX Warning: Citation `GoncharovGalois' on page 9 undefined on input line 598
.

[9]

LaTeX Warning: Reference `ex:dilog' on page 1 undefined on input line 617.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 648.


LaTeX Warning: Citation `BrownCosmic' on page 10 undefined on input line 653.


LaTeX Warning: Citation `BrownPeriods' on page 10 undefined on input line 653.


LaTeX Warning: Reference `eq:cad' on page 10 undefined on input line 658.


LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 661.

[10]

LaTeX Warning: Reference `eq:cad' on page 11 undefined on input line 673.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 681.


LaTeX Warning: Citation `PanzerSchnetz' on page 11 undefined on input line 686.



LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 687.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 706.


LaTeX Warning: Reference `lem:notadpole' on page 1 undefined on input line 713.


[11]

LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 753.


LaTeX Warning: Reference `rem:cogen-phys' on page 1 undefined on input line 756
.


LaTeX Warning: Reference `prop:terminate' on page 1 undefined on input line 768
.


LaTeX Warning: Citation `DeligneGoncharov' on page 12 undefined on input line 7
72.


LaTeX Warning: Citation `Borel' on page 12 undefined on input line 773.


LaTeX Warning: Reference `prop:terminate' on page 1 undefined on input line 794
.

[12]

LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 803.

[13]

LaTeX Warning: Reference `ex:dilog' on page 1 undefined on input line 868.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 869.


LaTeX Warning: Citation `ZagierPolylog' on page 14 undefined on input line 875.



LaTeX Warning: Citation `BlochBook' on page 14 undefined on input line 875.


LaTeX Warning: Reference `prop:bloch' on page 1 undefined on input line 880.


LaTeX Warning: Reference `rem:comodule' on page 1 undefined on input line 891.


LaTeX Warning: Reference `eq:disc' on page 14 undefined on input line 912.

[14]

LaTeX Warning: Reference `ex:dilog' on page 1 undefined on input line 919.


LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 921.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 933.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 944.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 948.


LaTeX Warning: Citation `LevinRacinet' on page 15 undefined on input line 962.


LaTeX Warning: Citation `BDDT' on page 15 undefined on input line 963.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 964.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 968.


LaTeX Warning: Reference `def:monotone' on page 1 undefined on input line 971.

[15]

LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 986.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 992.


LaTeX Warning: Citation `BrownCosmic' on page 16 undefined on input line 994.


LaTeX Warning: Citation `PanzerSchnetz' on page 16 undefined on input line 995.



LaTeX Warning: Reference `def:monotone' on page 1 undefined on input line 999.


LaTeX Warning: Citation `ConnesKreimer' on page 16 undefined on input line 1018
.


LaTeX Warning: Reference `eq:goncharov' on page 16 undefined on input line 1022
.


LaTeX Warning: Citation `PanzerSchnetz' on page 16 undefined on input line 1026
.

[16]

LaTeX Warning: Reference `def:anatomy' on page 1 undefined on input line 1043.


LaTeX Warning: Reference `prop:terminate' on page 1 undefined on input line 104
4.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1046.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1047.


LaTeX Warning: Reference `rem:allprim' on page 1 undefined on input line 1047.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1049.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 1050.


LaTeX Warning: Reference `rem:comodule' on page 1 undefined on input line 1051.



LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 1052.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 1056.


LaTeX Warning: Reference `prop:terminate' on page 1 undefined on input line 106
0.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1060.


LaTeX Warning: Reference `rem:allprim' on page 1 undefined on input line 1061.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1061.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 1061.


LaTeX Warning: Reference `rem:comodule' on page 1 undefined on input line 1062.



LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 1062.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 1062.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 1078.


LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 1078.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 1090.


LaTeX Warning: Reference `prop:bloch' on page 1 undefined on input line 1091.


LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 1092.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1093.

[17]

LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 1100.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1100.


LaTeX Warning: Reference `thm:welldef' on page 1 undefined on input line 1100.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 1107.


LaTeX Warning: Reference `prop:cosmic' on page 1 undefined on input line 1108.


LaTeX Warning: Reference `def:monotone' on page 1 undefined on input line 1109.



LaTeX Warning: Reference `sec:shp' on page 1 undefined on input line 1114.


LaTeX Warning: Reference `lem:notadpole' on page 1 undefined on input line 1122
.


LaTeX Warning: Reference `lem:rcoass' on page 18 undefined on input line 1122.


LaTeX Warning: Reference `thm:welldef' on page 18 undefined on input line 1122.



LaTeX Warning: Reference `prop:goncharov-coass' on page 18 undefined on input l
ine 1122.


LaTeX Warning: Reference `prop:terminate' on page 18 undefined on input line 11
23.


LaTeX Warning: Reference `thm:cogen' on page 18 undefined on input line 1123.


LaTeX Warning: Reference `rem:allprim' on page 18 undefined on input line 1123.



LaTeX Warning: Reference `rem:comodule' on page 18 undefined on input line 1123
.


LaTeX Warning: Reference `prop:bloch' on page 18 undefined on input line 1123.


LaTeX Warning: Reference `prop:disc' on page 18 undefined on input line 1124.


LaTeX Warning: Reference `thm:nontate' on page 18 undefined on input line 1124.



LaTeX Warning: Reference `thm:ck' on page 18 undefined on input line 1124.


LaTeX Warning: Reference `ex:oneloop' on page 1 undefined on input line 1125.


LaTeX Warning: Reference `thm:law' on page 1 undefined on input line 1125.


LaTeX Warning: Reference `rem:bite' on page 1 undefined on input line 1126.


LaTeX Warning: Reference `rem:cogen-phys' on page 1 undefined on input line 112
6.


LaTeX Warning: Reference `prop:cosmic' on page 1 undefined on input line 1127.

[18]

LaTeX Warning: Reference `prop:cosmic' on page 1 undefined on input line 1141.


LaTeX Warning: Citation `KRS' on page 19 undefined on input line 1142.


LaTeX Warning: Citation `GKLZ' on page 19 undefined on input line 1142.


LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 1144.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1145.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 1146.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1152.


LaTeX Warning: Citation `KRS' on page 19 undefined on input line 1152.


LaTeX Warning: Citation `GKLZ' on page 19 undefined on input line 1158.


LaTeX Warning: Reference `thm:welldef' on page 1 undefined on input line 1167.


LaTeX Warning: Reference `thm:cogen' on page 1 undefined on input line 1168.


LaTeX Warning: Reference `rem:allprim' on page 1 undefined on input line 1170.


LaTeX Warning: Reference `thm:cad' on page 1 undefined on input line 1171.


LaTeX Warning: Reference `rem:comodule' on page 1 undefined on input line 1172.



LaTeX Warning: Reference `prop:disc' on page 1 undefined on input line 1173.


LaTeX Warning: Reference `prop:bloch' on page 1 undefined on input line 1173.


LaTeX Warning: Reference `thm:nontate' on page 1 undefined on input line 1174.


LaTeX Warning: Reference `thm:law' on page 1 undefined on input line 1175.

[19]
Underfull \hbox (badness 1412) in paragraph at lines 1200--1202
[]\OT1/cmr/m/n/12 F. Brown, \OT1/cmr/m/it/12 Mixed Tate mo-tives over $\U/msb/m
/n/12 Z$\OT1/cmr/m/n/12 , Ann. of Math. \OT1/cmr/bx/n/12 175 \OT1/cmr/m/n/12 (2
012), 949--976;

Underfull \hbox (badness 1946) in paragraph at lines 1204--1206
\OT1/cmr/m/it/12 The-ory and Arith-metic Ge-om-e-try\OT1/cmr/m/n/12 , Adv. Stud
. Pure Math. \OT1/cmr/bx/n/12 63 \OT1/cmr/m/n/12 (2012), 31--58;

Underfull \hbox (badness 2119) in paragraph at lines 1239--1241
[]\OT1/cmr/m/n/12 A. Ku-pers, D. Rudenko, I. Sierra, \OT1/cmr/m/it/12 The Gon-c
harov Lie coal-ge-bra of a field\OT1/cmr/m/n/12 ,
[20] [21] (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `lie-coalgebra-of-observables.out' has cha
nged.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/euler/eufm7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/symbols/msam10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/cm-super/sfrm1200.pfb>
Output written on /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables
.pdf (21 pages, 351937 bytes).
Transcript written on /private/tmp/lieobs-latex-review/lie-coalgebra-of-observa
bles.log.
Latexmk: Getting log file '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.log'
Latexmk: Examining '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.fls'
Latexmk: Examining '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.log'
Latexmk: Missing input file 'lie-coalgebra-of-observables.toc' message in .log file:
  No file lie-coalgebra-of-observables.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux
  /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.out
  /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/lieobs-latex-review"  "papers/latex/lie-coalgebra-of-observables.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/lie-coalgebra-of-observables.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcore.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathutil.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathparser.code.tex
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.basic
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.trigo
nometric.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.rando
m.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.compa
rison.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.base.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.round
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.misc.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.integ
erarithmetics.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathcalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfloat.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfint.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepoints.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathconst
ruct.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathusage
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorescopes.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoregraphicst
ate.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretransform
ations.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorequick.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreobjects.c
ode.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathproce
ssing.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorearrows.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreshade.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreimage.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreexternal.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorelayers.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretranspare
ncy.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepatterns.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorerdf.code.
tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleshapes.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleplot.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-0-65.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-1-18.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgffor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfkeys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/math/pgfmath.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgffor.code.tex))

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/tikz.cod
e.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryplothan
dlers.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmodulematrix.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarytopaths.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/tikz-cd/tikzlibrarycd.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarymatrix.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryquotes.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryarrows.
meta.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/kvsetkeys/kvsetkeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/kvdefinekeys/kvdefinekeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdfescape/pdfescape.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/ltxcmds/ltxcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdftexcmds/pdftexcmds.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/infwarerr/infwarerr.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hycolor/hycolor.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/nameref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/refcount/refcount.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/gettitlestring/gettitlestring.s
ty (/usr/local/texlive/2026/texmf-dist/tex/latex/kvoptions/kvoptions.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/stringenc/stringenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/pd1enc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/intcalc/intcalc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/puenc.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty

Package everypage Warning: Functionality similar to this package has recently
(everypage)                been implemented in LaTeX. This package is now in
(everypage)                legacy status.
(everypage)                Please, don't use it in new documents and packages.


Package everypage Warning: You appear to be running a version of LaTeX
(everypage)                providing the new functionality.
(everypage)                Doing the best to deliver the original `everypage`
(everypage)                interface on top of it. Strict equivalence is
(everypage)                not possible, breakage may occur.
(everypage)                If truly needed, Use `everypage-1x` to force the
(everypage)                loading of an older code base.

) (/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
 (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.out)
(/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.toc [1{/usr/loca
l/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}] [2])
Underfull \hbox (badness 1490) in paragraph at lines 204--204
[]\OT1/cmr/m/n/12 Field $\OML/cmm/m/it/12 F$\OT1/cmr/m/n/12 , group $\OML/cmm/m
/it/12 F[]$\OT1/cmr/m/n/12 , cross-

Underfull \hbox (badness 10000) in paragraph at lines 205--205
[]$[][]$\OT1/cmr/m/n/12 , it-er-ated in-te-grals,

Underfull \hbox (badness 10000) in paragraph at lines 205--205
\OT1/cmr/m/n/12 weight/depth, the sym-

Underfull \hbox (badness 10000) in paragraph at lines 205--206
[]\OT1/cmr/m/n/12 Transcendental depth $=$

Underfull \hbox (badness 5847) in paragraph at lines 206--207
[]\OT1/cmr/m/n/12 The pre-numerical ob-ject

Underfull \hbox (badness 3635) in paragraph at lines 208--208
\OT1/cmr/m/n/12 co-ho-mol-ogy, pe-riod pair-ing

Underfull \hbox (badness 10000) in paragraph at lines 209--209
[]\OT1/cmr/m/n/12 Recomposition into
[3] [4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}]
Underfull \hbox (badness 4899) in paragraph at lines 265--266
[]\OT1/cmr/m/n/12 Kinematic/coordinate do-main of

Underfull \hbox (badness 1838) in paragraph at lines 268--269
[]\OT1/cmr/m/n/12 Measurable phys-i-cal num-ber ob-

Underfull \hbox (badness 2376) in paragraph at lines 276--277
[]\OT1/cmr/m/n/12 Passage from mo-tivic ob-ject to

Underfull \hbox (badness 10000) in paragraph at lines 278--279
[]\OT1/cmr/m/n/12 Topological/path/integration-cycle
[5]
Underfull \hbox (badness 10000) in paragraph at lines 301--301
[]\OT1/cmr/m/n/12 Strong heuris-

Underfull \hbox (badness 10000) in paragraph at lines 301--301
\OT1/cmr/m/n/12 tic representation-
[6] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [7]
[8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18] [19] [20] [21]
Underfull \hbox (badness 1412) in paragraph at lines 1200--1202
[]\OT1/cmr/m/n/12 F. Brown, \OT1/cmr/m/it/12 Mixed Tate mo-tives over $\U/msb/m
/n/12 Z$\OT1/cmr/m/n/12 , Ann. of Math. \OT1/cmr/bx/n/12 175 \OT1/cmr/m/n/12 (2
012), 949--976;

Underfull \hbox (badness 1946) in paragraph at lines 1204--1206
\OT1/cmr/m/it/12 The-ory and Arith-metic Ge-om-e-try\OT1/cmr/m/n/12 , Adv. Stud
. Pure Math. \OT1/cmr/bx/n/12 63 \OT1/cmr/m/n/12 (2012), 31--58;
[22]
Underfull \hbox (badness 2119) in paragraph at lines 1239--1241
[]\OT1/cmr/m/n/12 A. Ku-pers, D. Rudenko, I. Sierra, \OT1/cmr/m/it/12 The Gon-c
harov Lie coal-ge-bra of a field\OT1/cmr/m/n/12 ,
[23] (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/euler/eufm7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/symbols/msam10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/cm-super/sfrm1200.pfb>
Output written on /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables
.pdf (23 pages, 366185 bytes).
Transcript written on /private/tmp/lieobs-latex-review/lie-coalgebra-of-observa
bles.log.
Latexmk: Getting log file '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.log'
Latexmk: Examining '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.fls'
Latexmk: Examining '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux
  /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/lieobs-latex-review"  "papers/latex/lie-coalgebra-of-observables.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/lie-coalgebra-of-observables.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amstext.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsgen.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsbsy.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsmath/amsopn.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amssymb.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/amsfonts.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amscls/amsthm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mathtools.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/keyval.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/calc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mathtools/mhsetup.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/tikz-cd/tikz-cd.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/frontendlayer/tikz.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgf.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfrcs.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-common.te
x)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfutil-latex.def
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfrcs.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/pgf.revision.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/basiclayer/pgfcore.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/systemlayer/pgfsys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeyslibraryfil
tered.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgf.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-pdftex.d
ef
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsys-common-p
df.def)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsyssoftpath.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/systemlayer/pgfsysprotocol.
code.tex)) (/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcore.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathutil.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathparser.code.tex
)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.basic
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.trigo
nometric.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.rando
m.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.compa
rison.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.base.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.round
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.misc.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfunctions.integ
erarithmetics.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathcalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmathfloat.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfint.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepoints.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathconst
ruct.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathusage
.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorescopes.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoregraphicst
ate.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretransform
ations.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorequick.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreobjects.c
ode.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepathproce
ssing.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorearrows.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreshade.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreimage.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoreexternal.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorelayers.co
de.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcoretranspare
ncy.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorepatterns.
code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/basiclayer/pgfcorerdf.code.
tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleshapes.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmoduleplot.code.
tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-0-65.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/compatibility/pgfcomp-version
-1-18.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgffor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/utilities/pgfkeys.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgfkeys.code.tex)
) (/usr/local/texlive/2026/texmf-dist/tex/latex/pgf/math/pgfmath.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/math/pgfmath.code.tex))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/utilities/pgffor.code.tex))

(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/tikz.cod
e.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryplothan
dlers.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/modules/pgfmodulematrix.cod
e.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarytopaths.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/tikz-cd/tikzlibrarycd.code.tex
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarymatrix.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryquotes.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/libraries/pgflibraryarrows.
meta.code.tex)))
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarypositioning.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/kvsetkeys/kvsetkeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/kvdefinekeys/kvdefinekeys.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdfescape/pdfescape.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/ltxcmds/ltxcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pdftexcmds/pdftexcmds.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/infwarerr/infwarerr.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hycolor/hycolor.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/nameref.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/refcount/refcount.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/gettitlestring/gettitlestring.s
ty (/usr/local/texlive/2026/texmf-dist/tex/latex/kvoptions/kvoptions.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/etoolbox/etoolbox.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/stringenc/stringenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/pd1enc.def)
(/usr/local/texlive/2026/texmf-dist/tex/generic/intcalc/intcalc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/puenc.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/url/url.sty)
(/usr/local/texlive/2026/texmf-dist/tex/generic/bitset/bitset.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/bigintcalc/bigintcalc.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hpdftex.def
(/usr/local/texlive/2026/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty

(/usr/local/texlive/2026/texmf-dist/tex/generic/uniquecounter/uniquecounter.sty
))) (/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty)
==> First Aid for cleveref.sty applied!
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty))
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty

Package everypage Warning: Functionality similar to this package has recently
(everypage)                been implemented in LaTeX. This package is now in
(everypage)                legacy status.
(everypage)                Please, don't use it in new documents and packages.


Package everypage Warning: You appear to be running a version of LaTeX
(everypage)                providing the new functionality.
(everypage)                Doing the best to deliver the original `everypage`
(everypage)                interface on top of it. Strict equivalence is
(everypage)                not possible, breakage may occur.
(everypage)                If truly needed, Use `everypage-1x` to force the
(everypage)                loading of an older code base.

) (/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
 (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.out)
(/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.toc [1{/usr/loca
l/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}] [2])
Underfull \hbox (badness 1490) in paragraph at lines 204--204
[]\OT1/cmr/m/n/12 Field $\OML/cmm/m/it/12 F$\OT1/cmr/m/n/12 , group $\OML/cmm/m
/it/12 F[]$\OT1/cmr/m/n/12 , cross-

Underfull \hbox (badness 10000) in paragraph at lines 205--205
[]$[][]$\OT1/cmr/m/n/12 , it-er-ated in-te-grals,

Underfull \hbox (badness 10000) in paragraph at lines 205--205
\OT1/cmr/m/n/12 weight/depth, the sym-

Underfull \hbox (badness 10000) in paragraph at lines 205--206
[]\OT1/cmr/m/n/12 Transcendental depth $=$

Underfull \hbox (badness 5847) in paragraph at lines 206--207
[]\OT1/cmr/m/n/12 The pre-numerical ob-ject

Underfull \hbox (badness 3635) in paragraph at lines 208--208
\OT1/cmr/m/n/12 co-ho-mol-ogy, pe-riod pair-ing

Underfull \hbox (badness 10000) in paragraph at lines 209--209
[]\OT1/cmr/m/n/12 Recomposition into
[3] [4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}]
Underfull \hbox (badness 4899) in paragraph at lines 265--266
[]\OT1/cmr/m/n/12 Kinematic/coordinate do-main of

Underfull \hbox (badness 1838) in paragraph at lines 268--269
[]\OT1/cmr/m/n/12 Measurable phys-i-cal num-ber ob-

Underfull \hbox (badness 2376) in paragraph at lines 276--277
[]\OT1/cmr/m/n/12 Passage from mo-tivic ob-ject to

Underfull \hbox (badness 10000) in paragraph at lines 278--279
[]\OT1/cmr/m/n/12 Topological/path/integration-cycle
[5]
Underfull \hbox (badness 10000) in paragraph at lines 301--301
[]\OT1/cmr/m/n/12 Strong heuris-

Underfull \hbox (badness 10000) in paragraph at lines 301--301
\OT1/cmr/m/n/12 tic representation-
[6] (/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [7]
[8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18] [19] [20] [21]
Underfull \hbox (badness 1412) in paragraph at lines 1200--1202
[]\OT1/cmr/m/n/12 F. Brown, \OT1/cmr/m/it/12 Mixed Tate mo-tives over $\U/msb/m
/n/12 Z$\OT1/cmr/m/n/12 , Ann. of Math. \OT1/cmr/bx/n/12 175 \OT1/cmr/m/n/12 (2
012), 949--976;

Underfull \hbox (badness 1946) in paragraph at lines 1204--1206
\OT1/cmr/m/it/12 The-ory and Arith-metic Ge-om-e-try\OT1/cmr/m/n/12 , Adv. Stud
. Pure Math. \OT1/cmr/bx/n/12 63 \OT1/cmr/m/n/12 (2012), 31--58;
[22]
Underfull \hbox (badness 2119) in paragraph at lines 1239--1241
[]\OT1/cmr/m/n/12 A. Ku-pers, D. Rudenko, I. Sierra, \OT1/cmr/m/it/12 The Gon-c
harov Lie coal-ge-bra of a field\OT1/cmr/m/n/12 ,
[23] (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.aux) )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/
public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/euler/eufm7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/symbols/msam10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/cm-super/sfrm1200.pfb>
Output written on /private/tmp/lieobs-latex-review/lie-coalgebra-of-observables
.pdf (23 pages, 366183 bytes).
Transcript written on /private/tmp/lieobs-latex-review/lie-coalgebra-of-observa
bles.log.
Latexmk: Getting log file '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.log'
Latexmk: Examining '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.fls'
Latexmk: Examining '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.log'
Latexmk: Log file says output to '/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.pdf'
Latexmk: All targets (/private/tmp/lieobs-latex-review/lie-coalgebra-of-observables.pdf) are up-to-date


codex
The paper compiles cleanly to a 23-page PDF under TeX Live 2026 after latexmk’s reruns, so I’m narrowing the review to remaining warnings and source-level problems that are likely to matter for arXiv or maintainability.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "rg -n \"\\\\mathrm\\{SL\\}_2\\(\\\\ZZ\\)|\\\\Cref\\{|\\\\coprod|\\\\log\\{|\\\\text\\{|\\\\operatorname|\\\\left\\(|\\\\right\\)\" papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 2 in 0ms:
rg: regex parse error:
    (?:\mathrm\{SL\}_2\(\ZZ\)|\Cref\{|\coprod|\log\{|\text\{|\operatorname|\left\(|\right\))
       ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|Undefined|undefined|LaTeX Warning|Package .*Warning|Overfull|Underfull|multiply defined|Citation|Reference|Token not allowed|pdfTeX warning|LaTeX Error|Package .*Error)" /tmp/lieobs-latex-review/lie-coalgebra-of-observables.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
658:Package everypage Warning: Functionality similar to this package has recently
664:Package everypage Warning: You appear to be running a version of LaTeX
783:Underfull \hbox (badness 1490) in paragraph at lines 204--204
789:Underfull \hbox (badness 10000) in paragraph at lines 205--205
794:Underfull \hbox (badness 10000) in paragraph at lines 205--205
799:Underfull \hbox (badness 10000) in paragraph at lines 205--206
804:Underfull \hbox (badness 5847) in paragraph at lines 206--207
809:Underfull \hbox (badness 3635) in paragraph at lines 208--208
814:Underfull \hbox (badness 10000) in paragraph at lines 209--209
820:Underfull \hbox (badness 4899) in paragraph at lines 265--266
825:Underfull \hbox (badness 1838) in paragraph at lines 268--269
830:Underfull \hbox (badness 2376) in paragraph at lines 276--277
835:Underfull \hbox (badness 10000) in paragraph at lines 278--279
840:Underfull \hbox (badness 10000) in paragraph at lines 301--301
845:Underfull \hbox (badness 10000) in paragraph at lines 301--301
856:Underfull \hbox (badness 1412) in paragraph at lines 1200--1202
863:Underfull \hbox (badness 1946) in paragraph at lines 1204--1206
869:Underfull \hbox (badness 2119) in paragraph at lines 1239--1241

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\bibitem\\{|\\\\begin\\{thebibliography\\}|\\\\end\\{thebibliography\\}\" papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 2 in 0ms:
rg: regex parse error:
    (?:\bibitem\{|\begin\{thebibliography\}|\end\{thebibliography\})
                                            ^^
error: unrecognized escape sequence

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\Cref\\{|\\\\ref\\{|\\\\eqref\\{|\\\\cite\\{\" papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 2 in 0ms:
rg: regex parse error:
    (?:\Cref\{|\ref\{|\eqref\{|\cite\{)
       ^^
error: unrecognized escape sequence

codex
I found no unresolved `\ref`, `\cref`, or `\cite` after the final rerun, and no fatal math-mode/undefined-control-sequence errors. The remaining issues are mostly layout warnings plus a couple of source constructs that compile but typeset poorly.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '258,282p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   258	
   259	\subsection{The mathematics \texorpdfstring{$\to$}{->} physics dictionary}
   260	
   261	\begin{center}
   262	\renewcommand{\arraystretch}{1.2}
   263	\begin{tabular}{p{5.6cm}|p{6.4cm}}
   264	\textbf{Mathematics} & \textbf{Physical representation} \\ \hline
   265	Field $F$ & Kinematic/coordinate domain of possible values \\
   266	Element of $\Fx$ & Ratio, cross-ratio, scale, observable parameter \\
   267	Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
   268	Period & Measurable physical number obtained from geometry \\
   269	Motive & Pre-numerical informational object behind the measurement \\
   270	Lie algebra & Infinitesimal symmetry / generator structure \\
   271	Lie coalgebra & Decomposition law of observables \\
   272	Cobracket $\cobr$ & Factorization channel, cut, boundary, or information split \\
   273	Weight grading & Complexity depth / loop order / transcendental depth \\
   274	Primitive element & Irreducible informational unit \\
   275	Coproduct & Full hierarchical decomposition \\
   276	Regulator map & Passage from motivic object to physical real number \\
   277	Hodge/de Rham realization & Analytic form seen by calculation \\
   278	Betti realization & Topological/path/integration-cycle form \\
   279	Period pairing & Physical observable as pairing of form and cycle \\
   280	\end{tabular}
   281	\end{center}
   282	

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '294,304p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   294	Every dictionary entry and every claim is tagged with one of three status labels.
   295	
   296	\begin{center}
   297	\renewcommand{\arraystretch}{1.3}
   298	\begin{tabular}{c|p{4.3cm}|p{6.0cm}}
   299	\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\ \hline
   300	\statusS & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\
   301	\statusH & Strong heuristic representation-dictionary entry & Cobracket as ``factorization channel'' \\
   302	\statusP & Speculative philosophical ontology & A universal cosmic Galois group acting on all QFT amplitudes \\
   303	\end{tabular}
   304	\end{center}

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '1196,1243p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '190,214p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
  1196	A.~B. Goncharov, M. Spradlin, C. Vergu, A. Volovich, \emph{Classical Polylogarithms for Amplitudes
  1197	and Wilson Loops}, Phys. Rev. Lett. \textbf{105} (2010) 151605; arXiv:1006.5703.
  1198	
  1199	\bibitem{BrownMTZ}
  1200	F. Brown, \emph{Mixed Tate motives over $\mathbb{Z}$}, Ann. of Math. \textbf{175} (2012), 949--976;
  1201	arXiv:1102.1312.
  1202	
  1203	\bibitem{BrownDecomp}
  1204	F. Brown, \emph{On the decomposition of motivic multiple zeta values}, in \emph{Galois--Teichm\"uller
  1205	Theory and Arithmetic Geometry}, Adv. Stud. Pure Math. \textbf{63} (2012), 31--58; arXiv:1102.1310.
  1206	
  1207	\bibitem{BrownCosmic}
  1208	F. Brown, \emph{Feynman amplitudes, coaction principle, and cosmic Galois group}, Commun. Number
  1209	Theory Phys. \textbf{11} (2017), 453--556; arXiv:1512.06409.
  1210	
  1211	\bibitem{BrownPeriods}
  1212	F. Brown, \emph{Periods and Feynman amplitudes}, arXiv:1512.09265 (2015).
  1213	
  1214	\bibitem{BrownSVMZV}
  1215	F. Brown, \emph{Single-valued periods and multiple zeta values}, Forum Math. Sigma \textbf{2}
  1216	(2014), e25; arXiv:1309.5309.
  1217	
  1218	\bibitem{PanzerSchnetz}
  1219	E. Panzer, O. Schnetz, \emph{The Galois coaction on $\phi^4$ periods}, Commun. Number Theory Phys.
  1220	\textbf{11} (2017), 657--705; arXiv:1603.04289.
  1221	
  1222	\bibitem{ConnesKreimer}
  1223	A. Connes, D. Kreimer, \emph{Renormalization in quantum field theory and the Riemann--Hilbert
  1224	problem I: The Hopf algebra structure of graphs and the main theorem}, Comm. Math. Phys. \textbf{210}
  1225	(2000), 249--273; arXiv:hep-th/9912092.
  1226	
  1227	\bibitem{DeligneGoncharov}
  1228	P. Deligne, A.~B. Goncharov, \emph{Groupes fondamentaux motiviques de Tate mixte}, Ann. Sci. \'Ecole
  1229	Norm. Sup. \textbf{38} (2005), 1--56; arXiv:math/0302267.
  1230	
  1231	\bibitem{DuhrGanglRhodes}
  1232	C. Duhr, H. Gangl, J. Rhodes, \emph{From polygons and symbols to polylogarithmic functions}, JHEP
  1233	\textbf{10} (2012) 075; arXiv:1110.0458.
  1234	
  1235	\bibitem{Michaelis}
  1236	W. Michaelis, \emph{Lie coalgebras}, Adv. Math. \textbf{38} (1980), 1--54.
  1237	
  1238	\bibitem{KRS}
  1239	A. Kupers, D. Rudenko, I. Sierra, \emph{The Goncharov Lie coalgebra of a field}, arXiv:2606.23863
  1240	(2026).
  1241	
  1242	\bibitem{GKLZ}
  1243	Z. Greenberg, D. Kaufman, H. Li, C.~K. Zickert, \emph{The Lie coalgebra of multiple polylogarithms},

 succeeded in 0ms:
   190	$\cobr$, the Lie coalgebra $\LG(F)$, and the primitive elements. Its emergent property is
   191	the decomposition law itself.
   192	
   193	\subsection{The modular ladder}
   194	\label{sec:ladder}
   195	
   196	This is a \emph{modular} framework, not a unified one. It is organized as a ladder of five
   197	rungs plus a synthesis, each a standalone development, each composing with its neighbour to
   198	add exactly one structural property that the level below cannot express.
   199	
   200	\begin{center}
   201	\renewcommand{\arraystretch}{1.35}
   202	\begin{tabular}{c|p{5.4cm}|p{5.1cm}}
   203	\textbf{Rung} & \textbf{New structure} & \textbf{Emergent property} \\ \hline
   204	I & Field $F$, group $\Fx$, cross-ratios, moduli $M_{0,n}$ & A disciplined domain of observable values \\
   205	II & $\Li_n$, iterated integrals, weight/depth, the symbol & Transcendental depth $=$ loop order \\
   206	III & Motives, realizations, comparison isomorphism, mixed Tate motives & The pre-numerical object behind measurement \\
   207	\textbf{IV} & \textbf{Hopf algebra $\HH$, coproduct $\coprod$, cobracket $\cobr$, $\LG(F)$, primitives} & \textbf{The decomposition law of observables} \\
   208	V & Regulators, Deligne--Beilinson cohomology, period pairing $\int_\Gamma\omega$ & Passage from motive to measurable number \\
   209	Synth. & Recomposition into $\text{observable}=\per(\text{motive})$ & Measurement as closure of the ladder \\
   210	\end{tabular}
   211	\end{center}
   212	
   213	The present paper is Rung IV, printed in bold. It is the \emph{core}: every other rung
   214	either builds toward it (Rungs I--III supply the domain, functions, and pre-numerical

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '552,564p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   552	kinematic invariants). Let $\HH=\HH(F)$ be the connected graded commutative Hopf algebra of
   553	\emph{framed mixed Tate motives over $F$} --- equivalently, the Hopf algebra of motivic iterated
   554	integrals on $\PP^1\setminus\{0,1,\infty\}$ and its cyclotomic variants, generated by the motivic
   555	polylogarithm classes $\Lim_n(x)$ and their multiple analogues, graded by weight. The
   556	\emph{Goncharov Lie coalgebra} is
   557	\[
   558	\LG(F)\;=\;\bigoplus_{n\ge1}\LG(F)_n\;=\;\Hbar/\Hbar^2,
   559	\]
   560	the space of indecomposables of $\Cref{def:indec}$, equipped with the weight grading and the
   561	cobracket $\cobr$ of \Cref{def:cobracket}, whose well-definedness is \Cref{thm:welldef}.
   562	\end{definition}
   563	
   564	The existence of $\HH(F)$ as an \emph{actually constructed} (not conjectural) object over a number

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '1068,1076p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
  1068	a sequence of cuts.} This is the emergent property of Rung IV.
  1069	
  1070	\begin{center}
  1071	\begin{tikzcd}[column sep=large, row sep=large]
  1072	\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\
  1073	\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})
  1074	\end{tikzcd}
  1075	\end{center}
  1076	

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/lie-coalgebra-of-observables.tex | sed -n '14,112p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
    14	\usepackage{tikz-cd}
    15	\usepackage{tikz}
    16	\usetikzlibrary{arrows.meta, positioning}
    17	
    18	% References
    19	\usepackage{hyperref}
    20	\usepackage{cleveref}
    21	
    22	% Graphics
    23	\usepackage{graphicx}
    24	
    25	% Page layout
    26	\usepackage[margin=1in]{geometry}
    27	
    28	% GrokRxiv sidebar
    29	\usepackage{everypage}
    30	\usepackage{xcolor}
    31	
    32	% ---------- Theorem environments ----------
    33	\newtheorem{theorem}{Theorem}[section]
    34	\newtheorem{proposition}[theorem]{Proposition}
    35	\newtheorem{lemma}[theorem]{Lemma}
    36	\newtheorem{corollary}[theorem]{Corollary}
    37	\theoremstyle{definition}
    38	\newtheorem{definition}[theorem]{Definition}
    39	\newtheorem{example}[theorem]{Example}
    40	\theoremstyle{remark}
    41	\newtheorem{remark}[theorem]{Remark}
    42	
    43	% ---------- Operators & macros ----------
    44	\DeclareMathOperator{\Ext}{Ext}
    45	\DeclareMathOperator{\Real}{Real}
    46	\DeclareMathOperator{\Aut}{Aut}
    47	\DeclareMathOperator{\End}{End}
    48	\DeclareMathOperator{\Hom}{Hom}
    49	\DeclareMathOperator{\MTM}{MTM}
    50	\DeclareMathOperator{\MM}{MM}
    51	\DeclareMathOperator{\DM}{DM}
    52	\DeclareMathOperator{\coker}{coker}
    53	\DeclareMathOperator{\im}{im}
    54	\DeclareMathOperator{\id}{id}
    55	\DeclareMathOperator{\Disc}{Disc}
    56	\DeclareMathOperator{\Prim}{Prim}
    57	\DeclareMathOperator{\Sym}{Sym}
    58	\DeclareMathOperator{\gr}{gr}
    59	\DeclareMathOperator{\Lie}{Lie}
    60	\DeclareMathOperator{\rank}{rank}
    61	
    62	\newcommand{\HH}{\mathcal{H}}
    63	\newcommand{\Hbar}{\overline{\mathcal{H}}}
    64	\newcommand{\LG}{\mathcal{L}_{G}}
    65	\newcommand{\Lc}{\mathcal{L}}
    66	\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
    67	\newcommand{\Amp}{\mathcal{A}}
    68	\newcommand{\per}{\operatorname{per}}
    69	\newcommand{\wt}{\operatorname{wt}}
    70	\newcommand{\dep}{\operatorname{dep}}
    71	\newcommand{\Li}{\operatorname{Li}}
    72	\newcommand{\QQ}{\mathbb{Q}}
    73	\newcommand{\RR}{\mathbb{R}}
    74	\newcommand{\CC}{\mathbb{C}}
    75	\newcommand{\ZZ}{\mathbb{Z}}
    76	\newcommand{\PP}{\mathbb{P}}
    77	\newcommand{\GG}{\mathbb{G}}
    78	\newcommand{\Fx}{F^{\times}}
    79	\renewcommand{\coprod}{\Delta}
    80	\newcommand{\rcoprod}{\Delta'}
    81	\newcommand{\cobr}{\delta}
    82	\newcommand{\mfr}{\mathfrak{m}}
    83	\newcommand{\logm}{\log^{\mathfrak{m}}}
    84	\newcommand{\Lim}{\Li^{\mathfrak{m}}}
    85	\newcommand{\tensor}{\otimes}
    86	\newcommand{\Gc}{G_{c}}
    87	\newcommand{\HCK}{H_{\mathrm{CK}}}
    88	\newcommand{\HMT}{H_{\mathrm{MT}}}
    89	
    90	% Status tags
    91	\newcommand{\statusS}{{\normalfont\sffamily\bfseries[S]}}
    92	\newcommand{\statusH}{{\normalfont\sffamily\bfseries[H]}}
    93	\newcommand{\statusP}{{\normalfont\sffamily\bfseries[P]}}
    94	\newcommand{\statusSH}{{\normalfont\sffamily\bfseries[S/H]}}
    95	\newcommand{\statusHP}{{\normalfont\sffamily\bfseries[H/P]}}
    96	
    97	% ---------- GrokRxiv DOI sidebar ----------
    98	\definecolor{grokgray}{RGB}{110,110,110}
    99	\AddEverypageHook{%
   100	  \ifnum\value{page}=1
   101	    \begin{tikzpicture}[remember picture, overlay]
   102	      \node[
   103	        rotate=90,
   104	        anchor=south,
   105	        font=\Large\sffamily\bfseries\color{grokgray},
   106	        inner sep=0pt
   107	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   108	      {GrokRxiv:2026.07.lie-coalgebra-of-observables\quad
   109	       [\,math.NT\,]\quad
   110	       05 Jul 2026};
   111	    \end{tikzpicture}
   112	  \fi

codex
I’m doing one extra lint-style pass for common LaTeX source problems that TeX will tolerate, then I’ll return only concrete findings with fixes and the required verdict line.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "rg -n -F '\\Cref{' papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
222:\item \Cref{sec:dictionary} reproduces, verbatim, the mathematics-to-physics dictionary and
225:\item \Cref{sec:framework} develops the coalgebra/comodule/Hopf-algebra machinery from first
227:\item \Cref{sec:cobracket} proves the \emph{cobracket well-definedness theorem}
228:(\Cref{thm:welldef}): the reduced coproduct descends to indecomposables, its
231:\item \Cref{sec:goncharov} defines the Goncharov Lie coalgebra $\LG(F)$, records Goncharov's
234:\item \Cref{sec:main} proves the main structural theorems: Conditional Amplitude Decomposition
235:(\Cref{thm:cad}), termination and primitivity of the anatomy tree (\Cref{prop:terminate}), and
236:the \emph{cogeneration theorem} (\Cref{thm:cogen}) with $P_1\cong\Fx\otimes\QQ$.
237:\item \Cref{sec:examples} carries out the two load-bearing worked examples: the symbol and
238:cobracket of the dilogarithm (\Cref{ex:dilog}) with the five-term relation and Bloch group, and
239:the one-loop cut computed as the first coaction slot (\Cref{prop:disc}).
240:\item \Cref{sec:obstruction} proves the Non-Tate Obstruction theorem (\Cref{thm:nontate}),
241:delimiting the tame regime, and \Cref{sec:cosmic} states the (speculative) cosmic-Galois
243:\item \Cref{sec:law} states the emergent \emph{decomposition law of observables}.
244:\Cref{sec:discussion} discusses limitations, tabulates status statistics, and lists open problems;
245:\Cref{sec:conclusion} concludes.
400:$\Hbar^{\otimes 3}$ by \Cref{lem:notadpole} applied slotwise.
417:The point of \Cref{sec:cobracket} is that $\Lc$ carries a canonical Lie \emph{coalgebra}
439:which is well defined by \Cref{thm:welldef} below. Concretely, for
481:(\Cref{lem:notadpole}). Then $(x\otimes1)\rcoprod y=\sum_j xc_j\otimes d_j$; its left factors
495:by \Cref{lem:notadpole} every term of $\rcoprod$ on $\Hbar_n$ has both factors of weight $\ge1$
507:cobracket $\cobr$ of \Cref{def:cobracket} up to the identification $\pi=\tfrac12(\id-\tau)$ on the
511:For co-Jacobi we lift back to $\Hbar$, where $\rcoprod$ is coassociative (\Cref{lem:rcoass}):
526:\Cref{thm:welldef} is the exact dual of a familiar statement: for a graded connected commutative
560:the space of indecomposables of $\Cref{def:indec}$, equipped with the weight grading and the
561:cobracket $\cobr$ of \Cref{def:cobracket}, whose well-definedness is \Cref{thm:welldef}.
585:the arithmetic mechanism behind the ``cuts'' of the physics dictionary (\Cref{sec:examples}).
617:polylogarithms; \Cref{ex:dilog} computes it for the dilogarithm. The relation to the cobracket is
648:The physically relevant ``period realization'' is \emph{not} an instance of \Cref{thm:cad}: the
661:coproduct on polylogarithms. \Cref{prop:disc} below is the concrete numerical shadow of this
681:As pure algebra, \Cref{thm:cad} is a formal property of coproduct-compatible Hopf homomorphisms ---
687:hypothesis fails over the Tate Hopf algebra (\Cref{thm:nontate}); the decomposition is then only
706:between $1$ and $n$; the weight-one primitives are logarithms (\Cref{thm:cogen}(b)), but higher-weight
713:By \Cref{lem:notadpole} every term of $\rcoprod(\Am)$ has both factors of weight $\ge1$ summing to
753:The dual Lie algebra of \Cref{thm:cogen}(c) is free on generators in each odd weight $\ge3$, so it is
756:logarithms can reach. The physical reading (\Cref{rem:cogen-phys}) must therefore include these
768:$p+q$ with $p,q\ge1$, \Cref{prop:terminate} gives $\cobr|_{\LG(F)_1}=0$, so $P_1=\LG(F)_1$.
794:reconstructed from its iterated cobrackets; by \Cref{prop:terminate} the iteration terminates after
803:single discontinuity/cut. \Cref{thm:cogen} then reads: \emph{all amplitude complexity is generated by
868:Define $\{x\}\in\LG(F)_2$ as the class of $\Lim_2(x)$. By \Cref{ex:dilog},
869:$\cobr\{x\}=(1-x)\wedge x$ in $\Lambda^2(\Fx\otimes\QQ)=\Lambda^2\LG(F)_1$ (\Cref{thm:cogen}(b)). A
880:\Cref{prop:bloch} is exactly what licenses Rung V's Bloch--Wigner regulator: the well-definedness of
891:$s$; it is the numerical incarnation of the comodule coaction of \Cref{rem:comodule}.
919:For the one-loop bubble/triangle contributing a dilogarithm $\Li_2(1-s/m^2)$, \Cref{ex:dilog} gives
921:\Cref{prop:disc} returns $\Disc_{s}\,\Amp=2\pi i\,\log(s/m^2)$ across the physical threshold. The
933:The tame, weight-graded polylogarithmic anatomy of \Cref{thm:cogen} is not universal. The following
944:\item[(ii)] the weight-graded polylogarithmic anatomy of \Cref{thm:cogen} is unavailable: the
948:\item[(iii)] one must replace $\HMT$ by an elliptic-polylogarithm coalgebra, and \Cref{thm:cad}
964:\Cref{thm:cad} is restored.
968:\Cref{thm:nontate} is the exact form of the standard caveat ``not every physical observable is known
971:polylogarithms). Status-monotonicity (\Cref{def:monotone}) then forbids advertising the tame
986:\Cref{thm:cad}.
992:structure by definition, and \Cref{thm:cad} transports this equivariance through
999:This is the most speculative claim of the rung; by \Cref{def:monotone} it is labelled \statusHP{} and
1043:\item[(1)] its coalgebraic anatomy tree (\Cref{def:anatomy}) is finite of depth $\le n$
1044:(\Cref{prop:terminate});
1046:(\Cref{thm:cogen}(b)), together with the irreducible higher-weight constants of $\bigoplus_{k\ge2}P_k$
1047:(such as the odd zeta values), each with vanishing cobracket (\Cref{thm:cogen}(c), \Cref{rem:allprim});
1049:(\Cref{thm:cogen}(a),(c));
1050:\item[(4)] the geometric realizations transport the decomposition functorially (\Cref{thm:cad}),
1051:while the numerical period realization is the comodule coaction (\Cref{rem:comodule}) whose first slot
1052:computes the physical discontinuity/cut (\Cref{prop:disc}),
1056:(\Cref{thm:nontate}).
1060:Claim (1) is \Cref{prop:terminate}. Claim (2) is \Cref{thm:cogen}(b),(c) together with
1061:\Cref{rem:allprim}. Claim (3) is \Cref{thm:cogen}(a),(c). Claim (4) combines \Cref{thm:cad},
1062:\Cref{rem:comodule}, and \Cref{prop:disc}. The final tame proviso is \Cref{thm:nontate}.
1078:are the period realization. The diagram commutes by \Cref{thm:cad} and \Cref{prop:disc}: \emph{to
1090:out the single realization $\alpha=\per$ from the family in \Cref{thm:cad}, and the well-definedness
1091:of its Bloch--Wigner regulator is a shadow of the cobracket kernel of \Cref{prop:bloch}. Rung II's
1092:symbol is the maximal iteration of the reduced coproduct (\Cref{def:symbol}); Rung I's raw ratios
1093:$\Fx$ are literally the weight-one primitives $P_1$ (\Cref{thm:cogen}(b)). The core object thus
1100:(\Cref{thm:welldef,thm:cogen,thm:cad}) are status \textbf{S} as mathematics; their universal
1107:\Cref{thm:nontate} makes this a precise, citable limitation.
1108:\item The cosmic Galois group (\Cref{prop:cosmic}) is the most speculative component; it retains
1109:status \statusHP{} and, by \Cref{def:monotone}, cannot be upgraded by composition.
1114:For transparency (following \Cref{sec:shp}) we tabulate the status labels attached to the numbered
1122:\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},
1125:\textbf{S/H} (std.\ math, heur.\ physics) & 2 & \Cref{ex:oneloop}, \Cref{thm:law} \\
1126:\textbf{H} (heuristic) & 2 & \Cref{rem:bite}, \Cref{rem:cogen-phys} \\
1127:\textbf{H/P} (heur.\/speculative) & 1 & \Cref{prop:cosmic} \\
1141:conjecture, \Cref{prop:cosmic}); track the recent $K$-theoretic reformulations of the Goncharov Lie
1144:literature (\Cref{prop:disc}) against the formal Beilinson/Borel regulator machinery of Rung V.
1145:\item Extension of the cogeneration theorem (\Cref{thm:cogen}) to the elliptic and modular non-Tate
1146:regime obstructed in \Cref{thm:nontate}: what replaces $P_1\cong\Fx\otimes\QQ$ once one passes to the
1152:Two very recent constructions bear directly on \Cref{thm:cogen}. Kupers--Rudenko--Sierra \cite{KRS}
1167:well-defined and satisfies co-Jacobi (\Cref{thm:welldef}), and established the cogeneration theorem
1168:(\Cref{thm:cogen}) identifying the weight-one primitives with $\Fx\otimes\QQ$ and showing that the
1170:constants (\Cref{rem:allprim}) --- cogenerate the whole coalgebra. We transported the coaction through
1171:the geometric Tannakian realizations (\Cref{thm:cad}), identified the numerical period realization as
1172:Brown's comodule coaction (\Cref{rem:comodule}), computed the one-loop cut as its first coaction slot
1173:(\Cref{prop:disc}), identified the five-term relation as a cobracket kernel (\Cref{prop:bloch}), and
1174:delimited the tame regime with the Non-Tate Obstruction (\Cref{thm:nontate}). The synthesis is the
1175:\emph{decomposition law of observables} (\Cref{thm:law}): an observable is a word in a graded Lie

exec
/usr/local/bin/zsh -lc "rg -n -F '\\ref{' papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "rg -n -F '\\cite{' papers/latex/lie-coalgebra-of-observables.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
1122:\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},
1123:\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},
1124:\ref{prop:disc}, \ref{thm:nontate}, \ref{thm:ck} \\

 succeeded in 0ms:
517:(Michaelis \cite{Michaelis}). Concretely, expanding $(\cobr\otimes\id)\cobr$ through
565:field is the theorem of Deligne--Goncharov \cite{DeligneGoncharov}, Bloch--Kriz \cite{BlochKriz},
566:and Levine, building on the mixed Tate motive formalism; Brown's work \cite{BrownMTZ} completes the
593:\begin{proof}[Proof (Goncharov \cite{GoncharovGalois}).]
598:product and gradedness are Goncharov's Theorem in \cite{GoncharovGalois}; connectedness is
653:\cite{BrownCosmic,BrownPeriods}), and $\rho$ is a comodule morphism intertwining the coproduct of
686:\cite{PanzerSchnetz}). For amplitudes requiring elliptic or higher motivic structures the comodule
772:fundamental group of $\MTM(F)$. By Deligne--Goncharov \cite{DeligneGoncharov} and Borel's
773:computation of the ranks of $K$-groups of number fields \cite{Borel}, for a number field $F$ the
875:\cite{ZagierPolylog,BlochBook} identify $\ker(\cobr|_{\LG(F)_2})$ with the relations defining
962:iterated integrals of modular forms/functions on $E$ (Levin--Racinet \cite{LevinRacinet};
963:Broedel--Duhr--Dulat--Tancredi \cite{BDDT}); over this larger algebra the comodule hypothesis of
994:\emph{general} QFT is open (Brown's conjecture \cite{BrownCosmic}); verified instances are the
995:coaction on $\phi^4$ periods up to high loop order (Panzer--Schnetz \cite{PanzerSchnetz}), which give
1018:\begin{proof}[Proof (Connes--Kreimer \cite{ConnesKreimer}).]
1026:Tate cases, e.g.\ Panzer--Schnetz \cite{PanzerSchnetz}).
1142:coalgebra \cite{KRS,GKLZ} for any bearing on it.
1152:Two very recent constructions bear directly on \Cref{thm:cogen}. Kupers--Rudenko--Sierra \cite{KRS}
1158:\cite{GKLZ} give a complementary explicit construction directly from multiple polylogarithms. Both

exec
/usr/local/bin/zsh -lc 'command -v chktex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Library/TeX/texbin/chktex

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'chktex -q -n8 -n13 -n22 -n30 -n46 papers/latex/lie-coalgebra-of-observables.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 2 in 288ms:
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 142: You should enclose the previous parenthesis with `{}'.
break apart. We construct the Goncharov Lie coalgebra $\LG(F)=\bigoplus_{n\ge1}\LG(F)_n$  
                                                                                    ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 145: You should enclose the previous parenthesis with `{}'.
the cobracket $\cobr:\LG(F)_n\to\bigoplus_{p+q=n}\LG(F)_p\wedge\LG(F)_q$, and the  
                          ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 145: You should enclose the previous parenthesis with `{}'.
the cobracket $\cobr:\LG(F)_n\to\bigoplus_{p+q=n}\LG(F)_p\wedge\LG(F)_q$, and the  
                                                      ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 145: You should enclose the previous parenthesis with `{}'.
the cobracket $\cobr:\LG(F)_n\to\bigoplus_{p+q=n}\LG(F)_p\wedge\LG(F)_q$, and the  
                                                                    ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 150: You should enclose the previous parenthesis with `{}'.
$P_n=\ker(\cobr|_{\LG(F)_n})$ cogenerate the whole coalgebra, with a canonical  
                       ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 169: Delete this space to maintain correct pagereferences.
\label{sec:intro}  
^
Warning 38 in papers/latex/lie-coalgebra-of-observables.tex line 183: You should not use punctuation in front of quotes.
observable made of?'' is answered not by further computation but by a \emph{coalgebraic  
                  ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 194: Delete this space to maintain correct pagereferences.
\label{sec:ladder}  
^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 202: User Regex: -2:Vertical rules in tables are ugly.
\begin{tabular}{c|p{5.4cm}|p{5.1cm}}  
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 203: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\textbf{Rung} & \textbf{New structure} & \textbf{Emergent property} \\ \hline  
                                                                       ^^^^^^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 253: Delete this space to maintain correct pagereferences.
\label{sec:dictionary}  
^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 263: User Regex: -2:Vertical rules in tables are ugly.
\begin{tabular}{p{5.6cm}|p{6.4cm}}  
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 264: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\textbf{Mathematics} & \textbf{Physical representation} \\ \hline  
                                                           ^^^^^^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 286: You should put a space in front of parenthesis.
observable = realization(motivic information)\\  
                        ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 292: Delete this space to maintain correct pagereferences.
\label{sec:shp}  
^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 298: User Regex: -2:Vertical rules in tables are ugly.
\begin{tabular}{c|p{4.3cm}|p{6.0cm}}  
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 299: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\ \hline  
                                                                  ^^^^^^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 300: Command terminated with space.
\statusS & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\  
        ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 301: Command terminated with space.
\statusH & Strong heuristic representation-dictionary entry & Cobracket as ``factorization channel'' \\  
        ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 302: Command terminated with space.
\statusP & Speculative philosophical ontology & A universal cosmic Galois group acting on all QFT amplitudes \\  
        ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 310: Delete this space to maintain correct pagereferences.
\label{def:monotone}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 324: Delete this space to maintain correct pagereferences.
\label{sec:framework}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 332: Delete this space to maintain correct pagereferences.
\label{def:coalg}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 341: Delete this space to maintain correct pagereferences.
\label{def:comod}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 348: Delete this space to maintain correct pagereferences.
\label{def:hopf}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 364: Delete this space to maintain correct pagereferences.
\label{def:rcoprod}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 373: Delete this space to maintain correct pagereferences.
\label{lem:notadpole}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 389: Delete this space to maintain correct pagereferences.
\label{lem:rcoass}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 406: Delete this space to maintain correct pagereferences.
\label{def:indec}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 412: You should enclose the previous parenthesis with `{}'.
\qquad \Lc_n=\Hbar_n/(\Hbar^2)_n .  
                             ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 422: Delete this space to maintain correct pagereferences.
\label{sec:cobracket}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 431: Delete this space to maintain correct pagereferences.
\label{def:cobracket}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 449: Delete this space to maintain correct pagereferences.
\label{thm:welldef}  
^
Warning 25 in papers/latex/lie-coalgebra-of-observables.tex line 487: You might wish to put this between a pair of `{}'
then $(\rcoprod x)(\rcoprod y)=\sum_{i,j} a_ic_j\otimes b_id_j$ with $a_ic_j,\;b_id_j\in\Hbar^2$, so  
                                            ^^
Warning 25 in papers/latex/lie-coalgebra-of-observables.tex line 487: You might wish to put this between a pair of `{}'
then $(\rcoprod x)(\rcoprod y)=\sum_{i,j} a_ic_j\otimes b_id_j$ with $a_ic_j,\;b_id_j\in\Hbar^2$, so  
                                                          ^^
Warning 25 in papers/latex/lie-coalgebra-of-observables.tex line 487: You might wish to put this between a pair of `{}'
then $(\rcoprod x)(\rcoprod y)=\sum_{i,j} a_ic_j\otimes b_id_j$ with $a_ic_j,\;b_id_j\in\Hbar^2$, so  
                                                                        ^^
Warning 25 in papers/latex/lie-coalgebra-of-observables.tex line 487: You might wish to put this between a pair of `{}'
then $(\rcoprod x)(\rcoprod y)=\sum_{i,j} a_ic_j\otimes b_id_j$ with $a_ic_j,\;b_id_j\in\Hbar^2$, so  
                                                                                 ^^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 517: Non-breaking space (`~') should have been used.
(Michaelis \cite{Michaelis}). Concretely, expanding $(\cobr\otimes\id)\cobr$ through  
          ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 525: Delete this space to maintain correct pagereferences.
\label{rem:duality}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 530: You should enclose the previous parenthesis with `{}'.
$\Lc=Q(\HH)=\Prim(\HH^\vee)^\vee$ is the graded Lie \emph{coalgebra} obtained by transposing the  
                          ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 545: Delete this space to maintain correct pagereferences.
\label{sec:goncharov}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 550: Delete this space to maintain correct pagereferences.
\label{def:goncharov}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 558: You should enclose the previous parenthesis with `{}'.
\LG(F)\;=\;\bigoplus_{n\ge1}\LG(F)_n\;=\;\Hbar/\Hbar^2,  
                                 ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 565: Non-breaking space (`~') should have been used.
field is the theorem of Deligne--Goncharov \cite{DeligneGoncharov}, Bloch--Kriz \cite{BlochKriz},  
                                          ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 565: Non-breaking space (`~') should have been used.
field is the theorem of Deligne--Goncharov \cite{DeligneGoncharov}, Bloch--Kriz \cite{BlochKriz},  
                                                                               ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 566: Non-breaking space (`~') should have been used.
and Levine, building on the mixed Tate motive formalism; Brown's work \cite{BrownMTZ} completes the  
                                                                     ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 587: Non-breaking space (`~') should have been used.
\begin{proposition}[Coassociativity of \eqref{eq:goncharov}, \statusS]  
                                      ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 588: Delete this space to maintain correct pagereferences.
\label{prop:goncharov-coass}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 589: Non-breaking space (`~') should have been used.
The coproduct \eqref{eq:goncharov} is coassociative and, together with the shuffle product and the  
             ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 593: Non-breaking space (`~') should have been used.
\begin{proof}[Proof (Goncharov \cite{GoncharovGalois}).]  
                              ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 598: Non-breaking space (`~') should have been used.
product and gradedness are Goncharov's Theorem in \cite{GoncharovGalois}; connectedness is  
                                                 ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 605: Delete this space to maintain correct pagereferences.
\label{def:symbol}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 610: You should enclose the previous parenthesis with `{}'.
\in \HH_1^{\otimes n}\cong(\Fx\otimes\QQ)^{\otimes n},  
                                        ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 623: Delete this space to maintain correct pagereferences.
\label{sec:main}  
^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 627: Command terminated with space.
\begin{theorem}[Conditional Amplitude Decomposition, \statusS on a conditional hypothesis]  
                                                             ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 628: Delete this space to maintain correct pagereferences.
\label{thm:cad}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 647: Delete this space to maintain correct pagereferences.
\label{rem:comodule}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 653: Non-breaking space (`~') should have been used.
\cite{BrownCosmic,BrownPeriods}), and $\rho$ is a comodule morphism intertwining the coproduct of  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 658: Non-breaking space (`~') should have been used.
The decomposition \eqref{eq:cad} then holds in the comodule form  
                 ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 673: Non-breaking space (`~') should have been used.
using the intertwining hypothesis gives \eqref{eq:cad}. Existence of $r_\alpha$ as a graded  
                                       ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 680: Delete this space to maintain correct pagereferences.
\label{rem:bite}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 686: Non-breaking space (`~') should have been used.
\cite{PanzerSchnetz}). For amplitudes requiring elliptic or higher motivic structures the comodule  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 694: Delete this space to maintain correct pagereferences.
\label{def:anatomy}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 703: Delete this space to maintain correct pagereferences.
\label{prop:terminate}  
^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 706: You should put a space in front of parenthesis.
between $1$ and $n$; the weight-one primitives are logarithms (\Cref{thm:cogen}(b)), but higher-weight  
                                                                               ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 730: Delete this space to maintain correct pagereferences.
\label{thm:cogen}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 731: You should enclose the previous parenthesis with `{}'.
Let $F$ be a number field and $\LG(F)=\bigoplus_n\LG(F)_n$ with cobracket $\cobr$ and primitives  
                                                      ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 732: You should enclose the previous parenthesis with `{}'.
$P_n=\ker(\cobr|_{\LG(F)_n})$. Then:  
                       ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 738: You should enclose the previous parenthesis with `{}'.
isomorphism $P_1=\LG(F)_1\cong\Fx\otimes\QQ$ that sends $x\in\Fx$ to the Kummer class whose  
                      ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 743: You should enclose the previous parenthesis with `{}'.
$P_n\cong\Ext^1_{\MTM(F)}(\QQ(0),\QQ(n))^\vee$ are the weight-$n$ cogenerators; they are nonzero in  
                                       ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 751: Delete this space to maintain correct pagereferences.
\label{rem:allprim}  
^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 753: You should put a space in front of parenthesis.
The dual Lie algebra of \Cref{thm:cogen}(c) is free on generators in each odd weight $\ge3$, so it is  
                                        ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 764: You should enclose the previous parenthesis with `{}'.
\LG(F)_1\;\cong\;\Ext^1_{\MTM(F)}(\QQ(0),\QQ(1))\;\cong\;\Fx\otimes\QQ,  
     ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 768: You should enclose the previous parenthesis with `{}'.
$p+q$ with $p,q\ge1$, \Cref{prop:terminate} gives $\cobr|_{\LG(F)_1}=0$, so $P_1=\LG(F)_1$.  
                                                                ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 768: You should enclose the previous parenthesis with `{}'.
$p+q$ with $p,q\ge1$, \Cref{prop:terminate} gives $\cobr|_{\LG(F)_1}=0$, so $P_1=\LG(F)_1$.  
                                                                                      ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 770: You should enclose the previous parenthesis with `{}'.
\textbf{(c)} The graded dual $\LG(F)^\vee=\bigoplus_n(\LG(F)_n)^\vee$ is the motivic Galois Lie  
                                   ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 770: You should enclose the previous parenthesis with `{}'.
\textbf{(c)} The graded dual $\LG(F)^\vee=\bigoplus_n(\LG(F)_n)^\vee$ is the motivic Galois Lie  
                                                           ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 770: You should enclose the previous parenthesis with `{}'.
\textbf{(c)} The graded dual $\LG(F)^\vee=\bigoplus_n(\LG(F)_n)^\vee$ is the motivic Galois Lie  
                                                              ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 772: Non-breaking space (`~') should have been used.
fundamental group of $\MTM(F)$. By Deligne--Goncharov \cite{DeligneGoncharov} and Borel's  
                                                     ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 773: Non-breaking space (`~') should have been used.
computation of the ranks of $K$-groups of number fields \cite{Borel}, for a number field $F$ the  
                                                       ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 776: You should enclose the previous parenthesis with `{}'.
\dim_\QQ \big(\mathfrak{g}^{\mathrm{ab}}\big)_n  
                                            ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 801: Delete this space to maintain correct pagereferences.
\label{rem:cogen-phys}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 815: Delete this space to maintain correct pagereferences.
\label{sec:examples}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 824: Delete this space to maintain correct pagereferences.
\label{ex:dilog}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 832: You should enclose the previous parenthesis with `{}'.
\mathcal S\big(\Li_2(x)\big)=-(1-x)\otimes x\in(\Fx\otimes\QQ)^{\otimes2},  
                                                             ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 836: You should enclose the previous parenthesis with `{}'.
\cobr\,\Lim_2(x)=\logm(1-x)\wedge\logm(x)\in\Lambda^2\LG(F)_1.  
                                                          ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 854: Delete this space to maintain correct pagereferences.
\label{prop:bloch}  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 859: You should enclose the previous parenthesis with `{}'.
\cobr\colon \LG(F)_2\longrightarrow \Lambda^2\big(\Fx\otimes\QQ\big),  
                 ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 868: You should enclose the previous parenthesis with `{}'.
Define $\{x\}\in\LG(F)_2$ as the class of $\Lim_2(x)$. By \Cref{ex:dilog},  
                     ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 869: You should enclose the previous parenthesis with `{}'.
$\cobr\{x\}=(1-x)\wedge x$ in $\Lambda^2(\Fx\otimes\QQ)=\Lambda^2\LG(F)_1$ (\Cref{thm:cogen}(b)). A  
                                                                      ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 869: You should put a space in front of parenthesis.
$\cobr\{x\}=(1-x)\wedge x$ in $\Lambda^2(\Fx\otimes\QQ)=\Lambda^2\LG(F)_1$ (\Cref{thm:cogen}(b)). A  
                                                                                            ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 872: You should enclose the previous parenthesis with `{}'.
$\sum(-1)^i\{[\cdots]\}$ maps to $0$ under $\cobr$; this is the well-known verification that the  
        ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 875: Non-breaking space (`~') should have been used.
\cite{ZagierPolylog,BlochBook} identify $\ker(\cobr|_{\LG(F)_2})$ with the relations defining  
^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 875: You should enclose the previous parenthesis with `{}'.
\cite{ZagierPolylog,BlochBook} identify $\ker(\cobr|_{\LG(F)_2})$ with the relations defining  
                                                           ^
Warning 3 in papers/latex/lie-coalgebra-of-observables.tex line 882: You should enclose the previous parenthesis with `{}'.
$\LG(F)$, of the cobracket combination $\sum(-1)^i D([\cdots])$. The regulator's very existence is a  
                                               ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 894: Delete this space to maintain correct pagereferences.
\label{prop:disc}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 912: Non-breaking space (`~') should have been used.
with coefficient $2\pi i=\per(\QQ(1))$. Realizing gives \eqref{eq:disc}; iterating on the first  
                                                       ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 918: Delete this space to maintain correct pagereferences.
\label{ex:oneloop}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 931: Delete this space to maintain correct pagereferences.
\label{sec:obstruction}  
^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 936: Command terminated with space.
\begin{theorem}[Non-Tate Obstruction, \statusS as mathematics]  
                                              ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 937: Delete this space to maintain correct pagereferences.
\label{thm:nontate}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 962: Non-breaking space (`~') should have been used.
iterated integrals of modular forms/functions on $E$ (Levin--Racinet \cite{LevinRacinet};  
                                                                    ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 963: Non-breaking space (`~') should have been used.
Broedel--Duhr--Dulat--Tancredi \cite{BDDT}); over this larger algebra the comodule hypothesis of  
                              ^
Warning 38 in papers/latex/lie-coalgebra-of-observables.tex line 969: You should not use punctuation in front of quotes.
to be a period expressible in the tame (mixed Tate) coalgebra.'' It converts a vague warning into a  
                                                             ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 977: Delete this space to maintain correct pagereferences.
\label{sec:cosmic}  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 982: Delete this space to maintain correct pagereferences.
\label{prop:cosmic}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 994: Non-breaking space (`~') should have been used.
\emph{general} QFT is open (Brown's conjecture \cite{BrownCosmic}); verified instances are the  
                                              ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 995: Non-breaking space (`~') should have been used.
coaction on $\phi^4$ periods up to high loop order (Panzer--Schnetz \cite{PanzerSchnetz}), which give  
                                                                   ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 1007: Delete this space to maintain correct pagereferences.
\label{thm:ck}  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1018: Non-breaking space (`~') should have been used.
\begin{proof}[Proof (Connes--Kreimer \cite{ConnesKreimer}).]  
                                    ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1022: Non-breaking space (`~') should have been used.
coproduct \eqref{eq:goncharov}: where Goncharov's $\coprod$ decomposes the \emph{value} of an  
         ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1025: Command terminated with space.
compatibility square commutes exactly when the amplitude admits a motivic lift (\statusS for mixed  
                                                                                        ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1026: Non-breaking space (`~') should have been used.
Tate cases, e.g.\ Panzer--Schnetz \cite{PanzerSchnetz}).  
                                 ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 1031: Delete this space to maintain correct pagereferences.
\label{sec:law}  
^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1036: Command terminated with space.
\begin{theorem}[Decomposition Law of Observables, \statusS as mathematics / \statusH as physical reading]  
                                                          ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1036: Command terminated with space.
\begin{theorem}[Decomposition Law of Observables, \statusS as mathematics / \statusH as physical reading]  
                                                                                    ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 1037: Delete this space to maintain correct pagereferences.
\label{thm:law}  
^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1046: You should put a space in front of parenthesis.
(\Cref{thm:cogen}(b)), together with the irreducible higher-weight constants of $\bigoplus_{k\ge2}P_k$  
                 ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1047: You should put a space in front of parenthesis.
(such as the odd zeta values), each with vanishing cobracket (\Cref{thm:cogen}(c), \Cref{rem:allprim});  
                                                                              ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1049: You should put a space in front of parenthesis.
(\Cref{thm:cogen}(a),(c));  
                 ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1049: You should put a space in front of parenthesis.
(\Cref{thm:cogen}(a),(c));  
                     ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1060: You should put a space in front of parenthesis.
Claim (1) is \Cref{prop:terminate}. Claim (2) is \Cref{thm:cogen}(b),(c) together with  
                                                                 ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1060: You should put a space in front of parenthesis.
Claim (1) is \Cref{prop:terminate}. Claim (2) is \Cref{thm:cogen}(b),(c) together with  
                                                                     ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1061: You should put a space in front of parenthesis.
\Cref{rem:allprim}. Claim (3) is \Cref{thm:cogen}(a),(c). Claim (4) combines \Cref{thm:cad},  
                                                 ^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1061: You should put a space in front of parenthesis.
\Cref{rem:allprim}. Claim (3) is \Cref{thm:cogen}(a),(c). Claim (4) combines \Cref{thm:cad},  
                                                     ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Command terminated with space.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
   ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
              ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                       ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                    ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                         ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Command terminated with space.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                            ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                       ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                                      ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                                                   ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                                                                   ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Command terminated with space.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                                                                                           ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                                                                                                        ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1072: Use either `` or '' as an alternative to `"'.
\Am \arrow[r, "\rcoprod"] \arrow[d, "\per"'] & \Lc\otimes\Lc \arrow[r, "\text{iterate}"] \arrow[d, "\per\otimes\per"] & \textstyle\bigwedge P \arrow[d, "\per"]\\  
                                                                                                                                                             ^
Warning 1 in papers/latex/lie-coalgebra-of-observables.tex line 1073: Command terminated with space.
\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})  
    ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1073: Use either `` or '' as an alternative to `"'.
\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})  
               ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1073: Use either `` or '' as an alternative to `"'.
\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})  
                     ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1073: Use either `` or '' as an alternative to `"'.
\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})  
                                                       ^
Warning 18 in papers/latex/lie-coalgebra-of-observables.tex line 1073: Use either `` or '' as an alternative to `"'.
\Amp \arrow[r, "\Disc"'] & (\text{cut data}) \arrow[r, "\text{iterate}"'] & (\log\text{s \& constants})  
                                                                      ^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 1083: Delete this space to maintain correct pagereferences.
\label{sec:discussion}  
^
Warning 36 in papers/latex/lie-coalgebra-of-observables.tex line 1093: You should put a space in front of parenthesis.
$\Fx$ are literally the weight-one primitives $P_1$ (\Cref{thm:cogen}(b)). The core object thus  
                                                                     ^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 1119: User Regex: -2:Vertical rules in tables are ugly.
\begin{tabular}{l|c|p{7cm}}  
^^^^^^^^^^^^^^^^^^^^^^^^^^^
Warning 44 in papers/latex/lie-coalgebra-of-observables.tex line 1120: User Regex: -2:Use \toprule, \midrule, or \bottomrule from booktabs.
\textbf{Status} & \textbf{Count} & \textbf{Results} \\ \hline  
                                                       ^^^^^^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1122: Non-breaking space (`~') should have been used.
\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},  
                     ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1122: Non-breaking space (`~') should have been used.
\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},  
                                       ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1122: Non-breaking space (`~') should have been used.
\Cref{lem:notadpole}, \ref{lem:rcoass}, \ref{thm:welldef}, \ref{prop:goncharov-coass},  
                                                          ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1123: Non-breaking space (`~') should have been used.
\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1123: Non-breaking space (`~') should have been used.
\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},  
                     ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1123: Non-breaking space (`~') should have been used.
\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},  
                                      ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1123: Non-breaking space (`~') should have been used.
\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},  
                                                         ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1123: Non-breaking space (`~') should have been used.
\ref{prop:terminate}, \ref{thm:cogen}, \ref{rem:allprim}, \ref{rem:comodule}, \ref{prop:bloch},  
                                                                             ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1124: Non-breaking space (`~') should have been used.
\ref{prop:disc}, \ref{thm:nontate}, \ref{thm:ck} \\  
^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1124: Non-breaking space (`~') should have been used.
\ref{prop:disc}, \ref{thm:nontate}, \ref{thm:ck} \\  
                ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1124: Non-breaking space (`~') should have been used.
\ref{prop:disc}, \ref{thm:nontate}, \ref{thm:ck} \\  
                                   ^
Warning 4 in papers/latex/lie-coalgebra-of-observables.tex line 1127: Italic correction (`\/') found in non-italic buffer.
\textbf{H/P} (heur.\/speculative) & 1 & \Cref{prop:cosmic} \\  
                   ^^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1142: Non-breaking space (`~') should have been used.
coalgebra \cite{KRS,GKLZ} for any bearing on it.  
         ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1152: Non-breaking space (`~') should have been used.
Two very recent constructions bear directly on \Cref{thm:cogen}. Kupers--Rudenko--Sierra \cite{KRS}  
                                                                                        ^
Warning 2 in papers/latex/lie-coalgebra-of-observables.tex line 1158: Non-breaking space (`~') should have been used.
\cite{GKLZ} give a complementary explicit construction directly from multiple polylogarithms. Both  
^
Warning 24 in papers/latex/lie-coalgebra-of-observables.tex line 1163: Delete this space to maintain correct pagereferences.
\label{sec:conclusion}  
^
Warning 12 in papers/latex/lie-coalgebra-of-observables.tex line 1200: Interword spacing (`\ ') should perhaps be used.
F. Brown, \emph{Mixed Tate motives over $\mathbb{Z}$}, Ann. of Math. \textbf{175} (2012), 949--976;  
                                                           ^
Warning 12 in papers/latex/lie-coalgebra-of-observables.tex line 1258: Interword spacing (`\ ') should perhaps be used.
S. Bloch, I. Kriz, \emph{Mixed Tate Motives}, Ann. of Math. \textbf{140} (1994), 557--605.  
                                                  ^

codex
Compiled with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/lieobs-latex-review papers/latex/lie-coalgebra-of-observables.tex`.

No fatal errors: no undefined control sequences, missing packages, unresolved refs/cites, or overfull boxes after reruns.

Findings:

- Lines 29 and 99: `everypage` emits legacy-package warnings on TeX Live 2026. Remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook:
  ```tex
  \AddToHook{shipout/background}{%
    \ifnum\value{page}=1\relax
      ...
    \fi
  }
  ```

- Lines 204-209, 265-279, 301: repeated `Underfull \hbox` warnings from narrow justified `p{...}` table columns. Use ragged table columns, e.g. add `array,ragged2e,tabularx` and use `>{\RaggedRight\arraybackslash}X` columns, or widen the columns.

- Lines 1200-1206 and 1239-1241: bibliography entries produce underfull boxes. Wrap the bibliography in `{\raggedright ...}` or manually rebreak the long journal/title lines.

- Line 560: `$\Cref{def:indec}$` puts a textual cross-reference in math mode. Change to `\Cref{def:indec}`.

- Lines 431-436 vs. 507: notation is inconsistent. The definition says no factor `1/2` is inserted in `\pi(a\otimes b)=a\wedge b`, but line 507 says `\pi=\tfrac12(\id-\tau)`. Reword line 507 to refer to the standard embedding of `\Lambda^2\Lc` into antisymmetric tensors, or remove the `1/2` equality.

- Line 1073: `(\log\text{s \& constants})` typesets as the operator `log` followed by text `s`. Use `\text{logs \& constants}`.

- Line 79: `\renewcommand{\coprod}{\Delta}` overrides the standard LaTeX `\coprod` symbol. Prefer a paper-specific macro such as `\newcommand{\coDelta}{\Delta}` and replace usages.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
90,294
Compiled with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/lieobs-latex-review papers/latex/lie-coalgebra-of-observables.tex`.

No fatal errors: no undefined control sequences, missing packages, unresolved refs/cites, or overfull boxes after reruns.

Findings:

- Lines 29 and 99: `everypage` emits legacy-package warnings on TeX Live 2026. Remove `\usepackage{everypage}` and replace `\AddEverypageHook{...}` with the LaTeX kernel hook:
  ```tex
  \AddToHook{shipout/background}{%
    \ifnum\value{page}=1\relax
      ...
    \fi
  }
  ```

- Lines 204-209, 265-279, 301: repeated `Underfull \hbox` warnings from narrow justified `p{...}` table columns. Use ragged table columns, e.g. add `array,ragged2e,tabularx` and use `>{\RaggedRight\arraybackslash}X` columns, or widen the columns.

- Lines 1200-1206 and 1239-1241: bibliography entries produce underfull boxes. Wrap the bibliography in `{\raggedright ...}` or manually rebreak the long journal/title lines.

- Line 560: `$\Cref{def:indec}$` puts a textual cross-reference in math mode. Change to `\Cref{def:indec}`.

- Lines 431-436 vs. 507: notation is inconsistent. The definition says no factor `1/2` is inserted in `\pi(a\otimes b)=a\wedge b`, but line 507 says `\pi=\tfrac12(\id-\tau)`. Reword line 507 to refer to the standard embedding of `\Lambda^2\Lc` into antisymmetric tensors, or remove the `1/2` equality.

- Line 1073: `(\log\text{s \& constants})` typesets as the operator `log` followed by text `s`. Use `\text{logs \& constants}`.

- Line 79: `\renewcommand{\coprod}{\Delta}` overrides the standard LaTeX `\coprod` symbol. Prefer a paper-specific macro such as `\newcommand{\coDelta}{\Delta}` and replace usages.

VERDICT: NEEDS_FIX
