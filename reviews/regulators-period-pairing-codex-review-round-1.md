---
reviewer: codex (gpt-5.5)
type: formatting
paper: regulators-period-pairing
round: 1
date: 2026-07-05T23:12:47Z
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
session id: 019f348e-49c1-7a52-bf41-e00ef58b04c2
--------
user
Review this arXiv LaTeX paper (piped on stdin; also at papers/latex/regulators-period-pairing.tex) for LaTeX formatting/compilation issues: undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, overfull/underfull boxes, inconsistent notation. Give concrete fixes with line numbers. End with exactly one line: 'VERDICT: PASS' or 'VERDICT: NEEDS_FIX'.

<stdin>
\documentclass[12pt]{article}

% ===== Core math =====
\usepackage{amsmath, amssymb, amsthm}
\usepackage{mathtools}
% ===== Diagrams =====
\usepackage{tikz-cd}
\usepackage{tikz}
\usetikzlibrary{arrows.meta, positioning, calc, fit, backgrounds}
% ===== References =====
\usepackage{hyperref}
\usepackage{cleveref}
% ===== Graphics / layout =====
\usepackage{graphicx}
\usepackage[margin=1in]{geometry}
% ===== GrokRxiv sidebar =====
% `everypage` provides the page-1 hook for the GrokRxiv DOI sidebar below.
% Modern LaTeX kernels emit a benign "legacy status" informational notice on
% load (not an error); the document compiles cleanly.
\usepackage{everypage}
\usepackage{xcolor}
% ===== Misc =====
\usepackage{booktabs}
\usepackage{array}
\usepackage{longtable}
\usepackage{enumitem}
\usepackage{mdframed}

% Ragged-right fixed-width column type for wrapping tables (avoids overfull
% boxes and hyphenation overruns in the dictionary tables).
\newcolumntype{L}[1]{>{\raggedright\arraybackslash}p{#1}}

\hypersetup{
  colorlinks=true,
  linkcolor=blue!55!black,
  citecolor=green!45!black,
  urlcolor=blue!65!black,
  pdftitle={Regulators and the Period Pairing: From Motivic Object to Measurable Number},
  pdfauthor={Matthew Long}
}

% ===== Theorem environments =====
\newtheorem{theorem}{Theorem}[section]
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\newtheorem{conjecture}[theorem]{Conjecture}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}

% ===== Status-box environment (S/H/P epistemic labels) =====
\newmdenv[
  linecolor=gray!55,
  backgroundcolor=gray!7,
  linewidth=0.6pt,
  skipabove=8pt,
  skipbelow=8pt,
  innertopmargin=6pt,
  innerbottommargin=6pt
]{statusbox}

% ===== Notation macros =====
\providecommand{\llbracket}{[\![}
\providecommand{\rrbracket}{]\!]}
\newcommand{\Mot}{\mathrm{Mot}}
\newcommand{\Real}{\mathrm{Real}}
\newcommand{\Obs}{\mathrm{Obs}}
\newcommand{\per}{\mathrm{per}}
\newcommand{\Am}{\mathcal{A}}
\newcommand{\Amm}{\mathcal{A}^{\mathfrak{m}}}
\newcommand{\Lie}{\mathcal{L}}
\newcommand{\LG}{\mathcal{L}_{G}}
\newcommand{\Bl}{\mathcal{B}}
\newcommand{\Dom}{\mathsf{Dom}}
\newcommand{\Math}{\mathsf{Math}}
\newcommand{\Phys}{\mathsf{Phys}}
\newcommand{\Betti}{\mathrm{B}}
\newcommand{\dR}{\mathrm{dR}}
\newcommand{\Hdg}{\mathrm{Hdg}}
\newcommand{\etale}{\text{\'et}}
\newcommand{\Li}{\mathrm{Li}}
\newcommand{\wt}{\mathrm{wt}}
\newcommand{\dep}{\mathrm{dep}}
\newcommand{\coA}{\Delta}
\newcommand{\cobr}{\delta}
\newcommand{\Prim}{\mathrm{Prim}}
\newcommand{\Zmot}{\mathcal{H}}
\newcommand{\Kthy}{K}
\newcommand{\HD}{H_{\mathcal{D}}}
\newcommand{\MTM}{\mathrm{MTM}}
\newcommand{\Ext}{\mathrm{Ext}}
\newcommand{\Qbb}{\mathbb{Q}}
\newcommand{\Zbb}{\mathbb{Z}}
\newcommand{\Cbb}{\mathbb{C}}
\newcommand{\Rbb}{\mathbb{R}}
\newcommand{\Pbb}{\mathbb{P}}
\newcommand{\Nbb}{\mathbb{N}}
\newcommand{\Gm}{\mathbb{G}_m}
\newcommand{\id}{\mathrm{id}}
\newcommand{\Hom}{\mathrm{Hom}}
\newcommand{\ol}[1]{\overline{#1}}
\DeclareMathOperator{\Discop}{Disc}
\DeclareMathOperator{\imag}{Im}
\DeclareMathOperator{\real}{Re}
\DeclareMathOperator{\rank}{rank}
\DeclareMathOperator{\covol}{covol}
\DeclareMathOperator{\vol}{vol}
% Status labels rendered so they are identical in text and math mode.
\newcommand{\Slab}{\ensuremath{\mathsf{S}}}
\newcommand{\Hlab}{\ensuremath{\mathsf{H}}}
\newcommand{\Plab}{\ensuremath{\mathsf{P}}}

% ===== GrokRxiv DOI sidebar =====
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
      {GrokRxiv:2026.07.regulators-period-pairing\quad
       [\,math.NT\,]\quad
       05 Jul 2026};
    \end{tikzpicture}
  \fi
}

\title{\bfseries Regulators and the Period Pairing:\\ From Motivic Object to Measurable Number\\[4pt]
\large Part V of \emph{Mathematics $\leftrightarrow$ Physical Representation:\\ A Modular Library}}

\author{Matthew Long \\
\textit{The YonedaAI Collaboration} \\
\textit{YonedaAI Research Collective} \\
Chicago, IL \\
\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{5 July 2026}

\begin{document}
\maketitle

\begin{abstract}
This is Part V, the final constructive rung, of the modular library \emph{Mathematics $\leftrightarrow$ Physical Representation}, whose governing thesis is that a Goncharov-style Lie coalgebra is a \emph{bookkeeping system} for how physical observables decompose into irreducible informational constituents, and that a physical number is the \emph{realization} of a pre-numerical motivic object along the pipeline $\text{observable}=\per(\text{motive})$. Rungs I--IV built, in turn, the disciplined domain of observable ratios ($F^\times$), the transcendental functions valued on it ($\Li_n$, iterated integrals), the pre-numerical object behind those functions (the motive), and the coalgebraic decomposition law that anatomizes it (the coproduct $\coA$ and cobracket $\cobr$ on the Goncharov Lie coalgebra $\LG(F)$). What has been missing is the arrow that actually \emph{evaluates} the structure: the map that turns a motivic object into the single real number an experimentalist could compare to data. This paper supplies it. We formalize the \emph{period datum} $\Pi=(X,D,\omega,\Gamma)$ and the \emph{period pairing} $\per(\Pi)=\int_\Gamma\omega$, and we introduce the \emph{regulator map} $r_\alpha\colon \Kthy_\bullet(X)\otimes\Qbb\to \HD^\bullet(X,\Qbb(n))$ from algebraic $K$-theory to Deligne--Beilinson cohomology. We prove (T1) multiplicativity and additivity of the period pairing, licensing $\Am=\per(\Amm)$ as a ring homomorphism compatible with amplitude factorization; (T2) Borel's rank-and-covolume theorem tying the regulator lattice to Dedekind $\zeta$-values; and we state (T3) Beilinson's conjecture as the general $L$-value template. The centrepiece is a fully worked derivation, carried the whole way from the dilogarithm five-term relation of Rung II, of the \emph{Bloch--Wigner regulator} $r\colon \Kthy_3^{\mathrm{ind}}(F)\to \Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$: we show its very well-definedness \emph{is} the vanishing, in $\LG(F)$, of the cobracket combination $\sum(-1)^i D([\cdots])$, and we exhibit the concrete number the machine outputs ($D(i)$ equals Catalan's constant; $D(e^{i\pi/3})$ is the volume of the regular ideal tetrahedron). Throughout we retain the S/H/P epistemic-status discipline of the series, name the emergent property added by this rung --- the passage from motive to measurable real number --- and show how the regulator's output re-enters Rung~I's domain $F^\times$, closing the ladder into a loop. A compiling Haskell formalization and a Lean sketch of the period/regulator/Bloch-group types accompany the theory.
\end{abstract}

\tableofcontents

% =====================================================================
\section{Introduction}
\label{sec:intro}

\subsection{The modular ladder and where Part V sits}
\label{subsec:ladder}

The library \emph{Mathematics $\leftrightarrow$ Physical Representation} formalizes a single
thesis:
\begin{quote}
A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a
\emph{bookkeeping system} for how physical quantities break apart into irreducible
informational constituents.
\end{quote}
A physical observable --- a scattering amplitude, a Feynman period, an entropy, a
special value of an $L$-function --- is treated as the \emph{numerical realization} of a
deeper, pre-numerical, structured object (a \emph{motive}), and the question ``what is
this observable made of?'' is answered not by further computation but by a
\emph{coalgebraic decomposition law}. The library is deliberately \emph{modular}: rather
than positing a single universal functor from all of mathematics to all of physics, it
builds a ladder of domain-indexed rungs, each defensible on its own, each composing with
its neighbour to add one emergent structural property that the level below cannot
express.

\begin{center}
\small
\begin{tabular}{@{}c L{0.30\textwidth} L{0.46\textwidth}@{}}
\toprule
\textbf{Rung} & \textbf{New structure} & \textbf{Emergent property} \\
\midrule
I & $F$, $F^\times$, cross-ratios, $M_{0,n}$ & disciplined domain of observable values \\
II & $\Li_n$, iterated integrals, symbol & transcendental depth $=$ loop order \\
III & motives $\Mot(X)$, realizations, comparison iso.\ & the pre-numerical object behind measurement \\
IV & $\coA$, $\cobr$, Goncharov Lie coalgebra $\LG(F)$ & the decomposition law of observables \\
\textbf{V} & \textbf{regulators, period pairing} $\per(\Pi)=\int_\Gamma\omega$ & \textbf{passage from motive to measurable number} \\
Synth.\ & recomposition $\text{observable}=\per(\text{motive})$ & measurement as closure of the ladder \\
\bottomrule
\end{tabular}
\end{center}

Rungs I--IV assemble an elaborate pre-numerical machine but never turn its crank. Rung~I
supplies the raw ratios $F^\times$; Rung~II supplies the special functions $\Li_n$ valued
on Rung~I's domain; Rung~III recognizes the specific transcendental numbers of Rung~II as
\emph{periods} of one geometric-arithmetic object; Rung~IV endows that object with a
coproduct $\coA$ and cobracket $\cobr$ that expose its primitive pieces. At the end of
Rung~IV we possess a fully anatomized \emph{motivic amplitude object} $\Amm$ --- but $\Amm$
is not a number. \emph{This paper builds the arrow that makes it one.}

\subsection{The emergent property added by Part V}
\label{subsec:emergent}

The structure introduced by this rung is the pair
\begin{equation}
\label{eq:masterV}
\boxed{\;
\per(\Pi)=\int_\Gamma\omega,\qquad
\Pi=(X,D,\omega,\Gamma),
\qquad
r_\alpha\colon \Kthy_\bullet(X)\otimes\Qbb\longrightarrow \HD^\bullet(X,\Qbb(n)).
\;}
\end{equation}
The first is the \emph{period pairing}: a differential form $\omega$ (de Rham data, the
integrand) paired against an integration cycle $\Gamma$ (Betti data, the domain of
accumulation) produces a complex number. The second is the \emph{regulator map}: a map
from the algebraic $K$-theory (equivalently, motivic cohomology) of a variety to a
realization cohomology carrying real-analytic data, whose composite with a period pairing
extracts genuine real numbers --- the numbers appearing in Borel's theorem and the
Beilinson conjectures.

The emergent property is exactly what its name says: \textbf{the passage from a motivic
object to a measurable real number}. Rung~IV could decompose an amplitude into its
primitive constituents but produced no number; Rung~V evaluates the constituents against
a concrete cycle and returns the number. Crucially, that number is \emph{itself} an
element of Rung~I's domain $F^\times$ (a scale, a ratio, a measured invariant), so the
ladder does not terminate at measurement --- it \emph{closes into a loop}, re-entering its
own ground floor. This loop closure is the subject of the synthesis rung; here we prove
the arrow that makes it possible.

\subsection{The epistemic-status discipline}
\label{subsec:status}

Following the whole series, we tag every dictionary entry and every claim with one of
three epistemic-status labels, and we regard these labels as \emph{part of the
formalism}, not as decoration. They are the series' core honesty device: a chain of
translations is only as reliable as its weakest link.

\begin{statusbox}
\begin{center}
\begin{tabular}{@{}c L{0.42\textwidth} L{0.40\textwidth}@{}}
\toprule
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
\midrule
\Slab{} & standard use in mathematics or mathematical physics & the Borel regulator; the Bloch--Wigner function on $\Bl(F)$ \\
\Hlab{} & strong heuristic representation-dictionary entry & regulator as ``measurement/numerical extraction'' \\
\Plab{} & speculative philosophical ontology & physical reality as the realization layer of motivic information \\
\bottomrule
\end{tabular}
\end{center}
\end{statusbox}

\noindent
Composite labels \Slab/\Hlab{} and \Hlab/\Plab{} occur where an entry is standard as pure
mathematics but heuristic or speculative in its \emph{physical} reading. We adopt the
following rule verbatim.

\begin{statusbox}
\noindent\textbf{Rule of composition (status monotonicity).} If two representation
entries or theorems compose, the status of the composite is the minimum under the order
$\Slab<\Hlab<\Plab$. A \Plab-labelled step cannot be upgraded to \Slab{} merely by
composing it with otherwise-rigorous results.
\end{statusbox}

\subsection{Summary of results}
\label{subsec:summary}

\begin{itemize}[leftmargin=1.4em]
\item \Cref{sec:dictionary} reproduces the master Math$\to$Physics dictionary of the
series verbatim, together with the regulator-specific refinement of it, each entry
carrying its S/H/P label.
\item \Cref{sec:periods} formalizes the period datum $\Pi=(X,D,\omega,\Gamma)$ and the
period map, identifies periods as matrix entries of the comparison isomorphism, and
proves \textbf{\Cref{thm:mult}} (multiplicativity and additivity of the period pairing),
with \textbf{\Cref{cor:factor}} showing periods respect factorized amplitudes. This is
the rigorous backbone licensing the master formula $\Am=\per(\Amm)$.
\item \Cref{sec:regulators} defines Deligne--Beilinson cohomology and the general
regulator map, proves \textbf{\Cref{thm:borel}} (Borel's rank-and-covolume theorem tying
the regulator lattice to Dedekind $\zeta$-values), and states
\textbf{\Cref{conj:beilinson}} (Beilinson's conjecture) as the general $L$-value
template.
\item \Cref{sec:dilog} is the payoff: the dilogarithm five-term relation of Rung~II is
carried all the way to the \textbf{Bloch--Wigner regulator}
$r\colon \Kthy_3^{\mathrm{ind}}(F)\to\Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$
(\textbf{\Cref{thm:bwreg}}), whose well-definedness \emph{is} the vanishing of a cobracket
combination in $\LG(F)$. We compute concrete numbers.
\item \Cref{sec:physics} tabulates the physical interpretation; \Cref{sec:discussion}
collects limitations, open problems, the novel cut-versus-regulator comparison, and the
loop closure toward synthesis; \Cref{sec:formal} describes the accompanying Haskell and
Lean formalizations.
\end{itemize}

% =====================================================================
\section{The Math \texorpdfstring{$\to$}{->} Physics Dictionary}
\label{sec:dictionary}

Every paper in the series reproduces, verbatim, the seed dictionary as its opening
translation table; each rung then refines it in its own direction. We reproduce the seed
table first, then the regulator-specific refinement.

\subsection{The seed dictionary (reproduced verbatim)}

\begin{center}
\small
\begin{longtable}{@{}L{0.44\textwidth} L{0.44\textwidth}@{}}
\toprule
\textbf{Mathematics} & \textbf{Physical representation} \\
\midrule
\endfirsthead
\toprule
\textbf{Mathematics} & \textbf{Physical representation} \\
\midrule
\endhead
Field $F$ & Kinematic/coordinate domain of possible values \\
Element of $F^\times$ & Ratio, cross-ratio, scale, observable parameter \\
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
\bottomrule
\end{longtable}
\end{center}

\noindent
The central slogans that recur across the series:
\begin{center}
\footnotesize\ttfamily
\begin{tabular}{@{}l@{}}
observable = realization(motivic information)\\
coalgebra = grammar of physical decomposition\\
Physics observes numerical shadows of deeper motivic structures.\\
Physical reality is the realization layer of structured mathematical info.
\end{tabular}
\end{center}

The two dictionary entries that this paper makes precise are highlighted:
\emph{Regulator map} $\leftrightarrow$ \emph{passage from motivic object to physical real
number}, and \emph{Period pairing} $\leftrightarrow$ \emph{physical observable as pairing
of form and cycle}. Everything below is an elaboration of these two lines.

\subsection{The regulator-specific refinement}
\label{subsec:refine}

\begin{center}
\small
\begin{longtable}{@{}L{0.215\textwidth} L{0.235\textwidth} L{0.25\textwidth} c@{}}
\toprule
\textbf{Mathematics} & \textbf{Phys.\ representation} & \textbf{Semantic meaning} & \textbf{Status} \\
\midrule
\endfirsthead
\toprule
\textbf{Mathematics} & \textbf{Phys.\ representation} & \textbf{Semantic meaning} & \textbf{Status} \\
\midrule
\endhead
Period pairing $\int_\Gamma\omega$ & Observable amplitude contribution & Pairing of form and integration cycle & \Slab \\
Differential form $\omega$ & Integrand / local observable density & What is being accumulated & \Slab \\
Cycle $\Gamma$ & Integration domain, path, history class & Where physical accumulation occurs & \Slab \\
Regulator map $r_\alpha$ & Motive to analytic number & Measurement / numerical extraction & \Slab/\Hlab \\
Period ring $\mathcal{P}$ & Physically reachable transcendental constants & Numbers a calculation could produce & \Slab/\Hlab \\
Beilinson conjecture & Special $L$-value $\leftrightarrow$ regulator determinant & Arithmetic $\leftrightarrow$ analytic bridge & \Hlab\ (gen.)\ / \Slab\ (proven) \\
Borel regulator & Archimedean measurement of a $K$-class & Lattice covolume becoming a real number & \Slab \\
Bloch--Wigner regulator & Weight-2 period pairing via $D(z)$ & Worked passage motive $\to$ number & \Slab \\
\bottomrule
\end{longtable}
\end{center}

% =====================================================================
\section{The Period Pairing}
\label{sec:periods}

\subsection{Master formulas and notation}
\label{subsec:master}

We fix the shared notation of the series. $F$ is a field, typically a number field or a
field of kinematic invariants; $F^\times$ its multiplicative group. A variety $X$ is
smooth over $F\subset\Cbb$; $D\subset X$ is a (reduced) normal-crossings divisor; $\omega$
is an algebraic differential form on $X\setminus D$; $\Gamma$ is a relative homology cycle
of complementary dimension. $\Amm$ denotes a motivic amplitude object living in a
connected graded Hopf algebra $\Zmot=\bigoplus_{n\ge0}\Zmot_n$ of motivic periods, with
$\per(\Amm)=\Am$ its numerical realization. $\LG(F)=\bigoplus_{n\ge1}\LG(F)_n$ is the
Goncharov Lie coalgebra of primitives, graded by weight $n$, with cobracket
$\cobr\colon\LG(F)_n\to\bigoplus_{p+q=n}\LG(F)_p\wedge\LG(F)_q$. The master formulas of the
series are
\begin{align}
\Am &= \per(\Amm), &
\coA(\Amm) &= \sum_i \Amm_{i,1}\otimes\Amm_{i,2}, &
\cobr&\colon\Lie\to\Lambda^2\Lie, \label{eq:master1}\\
\per(\Pi) &= \int_\Gamma\omega, & \Pi&=(X,D,\omega,\Gamma), &
r_\alpha&\colon \Kthy_\bullet(X)\otimes\Qbb\to\HD^\bullet(X,\Qbb(n)). \label{eq:master2}
\end{align}
The cobracket $\cobr$ is the antisymmetrization of the reduced coproduct
$\coA'(x):=\coA(x)-x\otimes1-1\otimes x$, landing in $\Lambda^2\Lie$ rather than
$\Lie\otimes\Lie$. This paper is about the second line \eqref{eq:master2}: the two arrows
--- period pairing and regulator --- that produce numbers.

\subsection{Period data and the period map}
\label{subsec:perdatum}

\begin{definition}[Period datum; period map, status \Slab]
\label{def:perdatum}
A \emph{period datum} is a quadruple $\Pi=(X,D,\omega,\Gamma)$ in which $X$ is a smooth
$F$-variety of dimension $d$, $D\subset X$ a normal-crossings divisor, $\omega\in
\Omega^k_{X\setminus D}(X\setminus D)$ a closed algebraic $k$-form, and
$\Gamma\in H_k\big(X(\Cbb),D(\Cbb);\Qbb\big)$ a relative singular cycle of dimension $k$.
Its \emph{period} is the complex number
\begin{equation}
\per(\Pi)=\int_\Gamma\omega\in\Cbb.
\end{equation}
A complex number is a \emph{period} (in the sense of Kontsevich--Zagier) if it is the
period of some datum with $X,D,\omega,\Gamma$ all defined over $\ol\Qbb$. The set of all
periods forms a $\Qbb$-algebra $\mathcal P$, the \emph{Kontsevich--Zagier period ring},
which contains $\ol\Qbb$, $\log 2$, $\pi$, $\zeta(3)$, and the amplitude constants of
perturbative quantum field theory.
\end{definition}

\begin{remark}[Periods as matrix entries of the comparison isomorphism, status \Slab]
The number $\per(\Pi)$ is exactly a matrix entry of the comparison isomorphism
$\mathrm{comp}\colon H^k_{\dR}(X\setminus D/F)\otimes_F\Cbb\xrightarrow{\sim}
H^k_{\Betti}(X\setminus D,\Cbb)$ of the motive $M=H^k(X\setminus D)$ (equivalently, of the
relative motive $H^k(X,D)$): $\omega$ names a class in the de Rham side, $\Gamma$ names a
class in the Betti dual, and $\int_\Gamma\omega=\langle \mathrm{comp}(\omega),\Gamma\rangle$
is the pairing of the two. This is the precise sense in which a period is the \emph{single
number} extracted from the two-sided motivic object of Rung~III: de Rham (the form the
calculation sees) paired against Betti (the cycle the integration runs over).
\end{remark}

\begin{example}[The logarithm as a Kummer period, status \Slab]
\label{ex:kummer}
Let $X=\Gm=\Pbb^1\setminus\{0,\infty\}$, and take the relative cycle $\Gamma=[1,x]$ (a path
from $1$ to $x\in F^\times$) with $\omega=dt/t$. Then
\begin{equation}
\per(\Pi)=\int_1^x\frac{dt}{t}=\log x.
\end{equation}
The underlying motive is the \emph{Kummer motive} $M=H_1(\Gm,\{1,x\})$ (the relative
homology; equivalently the Tate twist $H^1(\Gm,\{1,x\})(1)$, since $H^1(\Gm)=\Qbb(-1)$),
a nonsplit extension of $\Qbb(0)$ by $\Qbb(1)$, classified by
$\Ext^1_{\MTM(F)}(\Qbb(0),\Qbb(1))\cong F^\times\otimes\Qbb$. Thus the weight-one primitive
attached to $x$ has period $\log x$: \emph{the raw ratios $F^\times$ of Rung~I are literally
the periods of the weight-one layer of the whole edifice.} In the functional-essence
reading (status \Hlab), $\log x$ is a numerical shadow of the Kummer motive, and the
Kummer motive is the pre-numerical source common to every way of presenting $\log x$.
\end{example}

\subsection{Multiplicativity of the period pairing}
\label{subsec:mult}

The following is the rigorous backbone that licenses treating $\per$ as a ring
homomorphism --- i.e.\ that licenses the master formula $\Am=\per(\Amm)$ to interact
correctly with amplitude factorization.

\begin{theorem}[Additivity and multiplicativity of the period pairing, status \Slab]
\label{thm:mult}
Let $\Pi_1=(X_1,D_1,\omega_1,\Gamma_1)$ and $\Pi_2=(X_2,D_2,\omega_2,\Gamma_2)$ be period
data.
\begin{enumerate}[label=\textup{(\roman*)},leftmargin=2.2em]
\item \textup{(Additivity / bilinearity.)} $\per$ is $\Qbb$-bilinear in the pair
$(\omega,\Gamma)$: for $a,b\in\Qbb$,
$\int_{a\Gamma+b\Gamma'}\omega=a\int_\Gamma\omega+b\int_{\Gamma'}\omega$ and
$\int_\Gamma(a\omega+b\omega')=a\int_\Gamma\omega+b\int_\Gamma\omega'$. In particular, for
data sharing $(X,D,\omega)$ with disjoint cycles,
$\per(\Pi_1\sqcup\Pi_2)=\per(\Pi_1)+\per(\Pi_2)$.
\item \textup{(Multiplicativity.)} Define the product period datum
\begin{equation}
\Pi_1\otimes\Pi_2:=\big(X_1\times X_2,\ D_1\times X_2\cup X_1\times D_2,\
p_1^*\omega_1\wedge p_2^*\omega_2,\ \Gamma_1\times\Gamma_2\big),
\end{equation}
where $p_j$ is the projection to $X_j$. Then
\begin{equation}
\per(\Pi_1\otimes\Pi_2)=\per(\Pi_1)\cdot\per(\Pi_2).
\end{equation}
\end{enumerate}
Consequently the period ring $\mathcal P$ is closed under addition and multiplication,
with the product realized by the product datum.
\end{theorem}

\begin{proof}
(i) Integration of a fixed form over a chain is $\Qbb$-linear in the chain by definition of
the integral against a singular chain, and integration of a form over a fixed chain is
$\Qbb$-linear in the form by linearity of the integrand; disjointness of cycles gives
$\int_{\Gamma_1\sqcup\Gamma_2}\omega=\int_{\Gamma_1}\omega+\int_{\Gamma_2}\omega$.

(ii) Write $\omega_1\wedge\omega_2:=p_1^*\omega_1\wedge p_2^*\omega_2$, a form on
$(X_1\setminus D_1)\times(X_2\setminus D_2)$ of degree $k_1+k_2=\dim(\Gamma_1\times\Gamma_2)$.
The product cycle $\Gamma_1\times\Gamma_2$ has complementary dimension in the product, and
by Fubini's theorem for the product of chains,
\begin{equation}
\int_{\Gamma_1\times\Gamma_2} p_1^*\omega_1\wedge p_2^*\omega_2
=\Big(\int_{\Gamma_1}\omega_1\Big)\Big(\int_{\Gamma_2}\omega_2\Big).
\end{equation}
This is the analytic incarnation of the K\"unneth decomposition
$H^\bullet(X_1\times X_2)\cong H^\bullet(X_1)\otimes H^\bullet(X_2)$ at the level of the
comparison isomorphism: the period matrix of a tensor product of motives is the Kronecker
product of the two period matrices, so the $(\Gamma_1\times\Gamma_2,\omega_1\wedge\omega_2)$
entry is the product of the $(\Gamma_i,\omega_i)$ entries.
\end{proof}

\begin{remark}[What is and is not asserted]
The nontrivial content of \Cref{thm:mult} is not the formal bilinearity of an integral;
it is that the period ring $\mathcal P$ --- the \emph{image} of $\per$ --- is closed under
multiplication \emph{with the product realized by an explicit product period datum}. This
is what makes $\per$ a ring homomorphism rather than merely a linear functional, and it is
what allows the motivic side (a Hopf algebra with a compatible product) and the numerical
side (the ring $\mathcal P$) to be compared as \emph{ring} objects.
\end{remark}

\begin{corollary}[Periods respect factorized amplitudes, status \Slab]
\label{cor:factor}
Suppose a physical amplitude $\Am$ factorizes as $\Am=\Am_1\cdot\Am_2$, each factor
$\Am_i$ realized by a period datum $\Pi_i$, and suppose the joint amplitude is realized by
$\Pi_1\otimes\Pi_2$. Then the motivic identity $\Amm=\Amm_1\otimes\Amm_2$ realizes
$\Am=\per(\Amm)$ compatibly with the factorization:
\begin{equation}
\per(\Amm_1\otimes\Amm_2)=\per(\Amm_1)\per(\Amm_2)=\Am_1\Am_2=\Am.
\end{equation}
\end{corollary}

\begin{proof}
Immediate from \Cref{thm:mult}(ii).
\end{proof}

\noindent
\Cref{cor:factor} is the period-pairing counterpart of Rung~IV's discontinuity principle
(the cobracket $\cobr$ predicts how an amplitude splits across a cut). Where Rung~IV's
$\cobr$ decomposes the amplitude on the \emph{motivic} side, \Cref{cor:factor} shows the
\emph{numerical} side respects the same factorization: the master formula
$\Am=\per(\Amm)$ is consistent with amplitude factorization at any kinematic channel where
the underlying geometry degenerates to a product.

\begin{example}[Two familiar periods, status \Slab]
\label{ex:pizeta}
Two archetypes worth naming explicitly, because they are the constants a physicist meets
first. (a) $\pi=\int_{\{x^2+y^2\le1\}}dx\,dy$ is a period: $X=\mathbb A^2$, no poles, and
$\Gamma$ the real disc; equivalently $2\pi i=\int_{|t|=1}dt/t$ is the period of the Tate
motive $\Qbb(1)$. (b) $\zeta(3)=\int_{0<t_1<t_2<t_3<1}\frac{dt_1}{t_1}\frac{dt_2}{t_2}
\frac{dt_3}{1-t_3}$ is a period of $\pi_1^{\mathrm{mot}}(\Pbb^1\setminus\{0,1,\infty\})$.
Both are elements of $\mathcal P$; both are (conjecturally) irrational realizations of
pre-numerical Tate/mixed-Tate objects. They are the ``numbers a calculation could in
principle produce'' of the dictionary --- status \Slab/\Hlab.
\end{example}

% =====================================================================
\section{Regulator Maps}
\label{sec:regulators}

The period pairing evaluates a \emph{single} motivic object against a \emph{single} cycle.
The regulator map is the systematic, $K$-theoretic packaging of this operation: it takes
the whole motivic cohomology of a variety and maps it to a real-analytic target,
producing not one number but a lattice of them, whose covolume is the arithmetic invariant
of interest.

\subsection{Motivic cohomology and algebraic \texorpdfstring{$K$}{K}-theory}
\label{subsec:ktheory}

For a smooth variety $X/F$, Quillen's algebraic $K$-groups $\Kthy_m(X)$ carry a
$\gamma$-filtration whose graded pieces $\Kthy_m(X)^{(n)}\otimes\Qbb$ are identified with
motivic cohomology $H^{2n-m}_{\mathcal M}(X,\Qbb(n))$. For $X=\operatorname{Spec}F$ with $F$
a number field, the relevant groups are governed by Borel's computation of the ranks of
$\Kthy_m(F)$; the weight-$n$ part
$\Kthy_{2n-1}(F)^{(n)}\otimes\Qbb\cong H^1_{\mathcal M}(F,\Qbb(n))$ is the source of the
regulator of interest to us. In the dictionary, a class in $H^1_{\mathcal M}(F,\Qbb(n))$
is a pre-numerical motivic object (status \Slab/\Hlab); the regulator is the arrow that
makes it a number.

\subsection{Deligne--Beilinson cohomology}
\label{subsec:deligne}

\begin{definition}[Deligne--Beilinson cohomology, status \Slab]
\label{def:deligne}
For a smooth projective variety $X/\Cbb$ and $n\ge0$, the Deligne complex $\Qbb_{\mathcal D}(n)$
is the complex of sheaves (in the analytic topology)
\begin{equation}
\Qbb(n)\longrightarrow \mathcal O_X\longrightarrow \Omega^1_X\longrightarrow\cdots
\longrightarrow\Omega^{n-1}_X,
\end{equation}
with $\Qbb(n)=(2\pi i)^n\Qbb$ in degree $0$ and the truncated de Rham complex in the
remaining degrees. Its hypercohomology $\HD^i(X,\Qbb(n)):=\mathbb H^i(X,\Qbb_{\mathcal D}(n))$
is \emph{Deligne--Beilinson cohomology}. It sits in exact sequences relating it to Betti
cohomology $H^{i-1}(X,\Cbb/\Qbb(n))$ and to the Hodge filtration, and it is the natural
target carrying the real-analytic (archimedean) data of the motive.
\end{definition}

The point, for the dictionary, is that $\HD^\bullet(X,\Qbb(n))$ is a real vector space
built from \emph{both} the Betti cycle data and the de Rham form data of $X$ --- exactly
the two sides whose pairing is a period. A regulator lands here precisely so that its
image can be paired against cycles to give real numbers.

\subsection{The regulator map}
\label{subsec:regmap}

\begin{definition}[Regulator map, general, status \Slab]
\label{def:regmap}
A \emph{regulator} is a natural map
\begin{equation}
r_{\mathcal D}\colon \Kthy_{2n-i}(X)\otimes\Qbb\cong H^i_{\mathcal M}(X,\Qbb(n))
\longrightarrow \HD^i(X,\Qbb(n)),
\end{equation}
from motivic cohomology to Deligne--Beilinson cohomology, compatible with products and
functorial in $X$. Composed with a choice of topological cycle / period pairing, it
produces the actual real numbers appearing in the Beilinson conjectures relating special
values of $L$-functions to regulator determinants.
\end{definition}

In the language of this rung, \Cref{def:regmap} is the concrete instance $\alpha=\per$ of
Rung~IV's abstract realization homomorphism $r_\alpha$: where Rung~IV's Theorem
(Conditional Amplitude Decomposition) held for an \emph{arbitrary} Hopf-algebra
homomorphism induced by a Tannakian realization functor, Rung~V picks out the specific
realization --- the regulator/period channel --- that produces honest numbers. Every other
$r_\alpha$ (Betti, \'etale, Hodge) rearranges structure; only this one measures.

\subsection{The Borel regulator}
\label{subsec:borel}

\begin{definition}[Borel regulator, status \Slab]
\label{def:borel}
Let $F$ be a number field with $r_1$ real and $r_2$ complex places. For $m\ge2$, Borel's
regulator is a homomorphism
\begin{equation}
r_B\colon \Kthy_{2m-1}(F)\otimes\Qbb\longrightarrow \Rbb^{d_m},
\qquad
d_m=\begin{cases} r_1+r_2 & m\ \text{odd},\\ r_2 & m\ \text{even},\end{cases}
\end{equation}
constructed from the Borel/van~Est class in the continuous cohomology of $\mathrm{GL}_N(\Cbb)$
(resp.\ $\mathrm{GL}_N(\Rbb)$), applied to the stable homology of $\mathrm{GL}(\mathcal O_F)$.
\end{definition}

\begin{theorem}[Borel's rank and covolume theorem, status \Slab]
\label{thm:borel}
With notation as in \Cref{def:borel}, for each $m\ge2$:
\begin{enumerate}[label=\textup{(\roman*)},leftmargin=2.2em]
\item $\rank_{\Zbb}\Kthy_{2m-1}(\mathcal O_F)=\dim_\Qbb\big(\Kthy_{2m-1}(F)\otimes\Qbb\big)=d_m$;
\item $r_B$ is injective with image a full lattice $\Lambda_m(F)\subset\Rbb^{d_m}$;
\item the covolume of $\Lambda_m(F)$ equals, up to an explicit nonzero rational factor,
the leading Taylor coefficient $\zeta_F^*(1-m)$ of the Dedekind zeta function at $s=1-m$:
\begin{equation}
\covol\big(\Lambda_m(F)\big)\;\doteq\;\zeta_F^*(1-m)\qquad(\text{mod }\Qbb^\times).
\end{equation}
\end{enumerate}
\end{theorem}

\begin{proof}[Proof (sketch; Borel 1977)]
Borel computes the ranks of the higher $K$-groups of $\mathcal O_F$ via the stable
cohomology of $\mathrm{SL}_N(\mathcal O_F)$ and the Borel regulator classes, obtaining (i)
and the injectivity in (ii). The covolume statement (iii) follows from comparing the Borel
class to the archimedean part of the functional equation of $\zeta_F$: the leading term at
$s=1-m$ is, up to the standard $\Gamma$-factors and a rational number, the covolume of the
regulator lattice. Full details are in Borel's paper; the low-weight case $m=2$ is the
Bloch--Wigner regulator worked out completely in \Cref{sec:dilog}.
\end{proof}

\begin{remark}[Why this is the paradigm of the emergent property]
\Cref{thm:borel} is the archimedean regulator's paradigmatic theorem, and it is the
cleanest general statement of this rung's emergent property. A $K$-theory class is a
pre-numerical motivic object (Rung~III/IV); the regulator $r_B$ turns it into a point of a
lattice in $\Rbb^{d_m}$; and the covolume of that lattice is tied to an
\emph{independently computable} number --- a special value of a zeta function. The
passage ``motive $\to$ measurable number'' is here not a slogan but a theorem, and the
number it produces ($\zeta_F^*(1-m)$) is exactly the kind of real number one could tabulate
and, in physical instances, compare to data.
\end{remark}

\subsection{The Beilinson regulator and conjecture}
\label{subsec:beilinson}

\begin{definition}[Beilinson regulator, status \Slab]
\label{def:beilreg}
For a smooth projective variety $X/F$ over a number field and integers $i,n$, the Beilinson
regulator is the map
\begin{equation}
r_{\mathcal D}\colon \Kthy_{2n-i}(X)\otimes\Qbb\longrightarrow \HD^i(X_{/\Rbb},\Rbb(n)),
\end{equation}
the real-Deligne-cohomology-valued instance of \Cref{def:regmap}, generalizing the Borel
regulator (the case $X=\operatorname{Spec}F$).
\end{definition}

\begin{conjecture}[Beilinson, status \Slab\ as a precise conjecture; \Hlab\ as a physics-generality claim]
\label{conj:beilinson}
Let $X/F$ be smooth projective over a number field and $i,n$ integers with $2n-i\neq1$.
Then $r_{\mathcal D}$ is an isomorphism onto a subspace of the expected dimension (the
Beilinson--Soul\'e / non-vanishing part), and the determinant of $r_{\mathcal D}$ against an
integral $K$-theory basis and a natural $\Qbb$-structure equals, up to $\Qbb^\times$, the
leading Taylor coefficient of the motivic $L$-function $L(H^{i-1}(X),s)$ at the near-central
integer $s=n$:
\begin{equation}
\det r_{\mathcal D}\;\doteq\;L^*\big(H^{i-1}(X),n\big)\qquad(\text{mod }\Qbb^\times).
\end{equation}
\end{conjecture}

\begin{remark}[Status discipline]
\Cref{conj:beilinson} is a precise conjecture (status \Slab\ as a mathematical statement),
proven in a growing but still limited list of low-weight/rank-one cases --- Borel's theorem
(\Cref{thm:borel}) is the case $X=\operatorname{Spec}F$; Beilinson, Deligne, and others
handle Dirichlet $L$-values, elliptic curves in low rank, and modular forms. Its
\emph{extrapolation} to ``every physical amplitude's $L$-value is a regulator determinant''
is status \Hlab: a heuristic hope, not a theorem. Per the rule of composition, any physical
conclusion drawn through \Cref{conj:beilinson} inherits status $\ge\Hlab$.
\end{remark}

% =====================================================================
\section{The Dilogarithm, the Bloch Group, and the \texorpdfstring{$K_3$}{K3} Regulator}
\label{sec:dilog}

This section is the analytic payoff of the whole library. The dilogarithm five-term
relation, introduced in Rung~II as the fundamental functional equation of $\Li_2$ and
re-read in Rung~IV as a vanishing cobracket, is carried here all the way to a regulator:
a concrete, fully worked map from a pre-numerical $K$-theory group to a single real number.
It is the cleanest illustration in the series of the dictionary entry
\emph{regulator $\leftrightarrow$ passage from motivic object to physical real number}.

\subsection{The five-term relation (recalled from Rung II)}
\label{subsec:fiveterm}

\begin{definition}[Rogers, Bloch--Wigner, and cross-ratio dilogarithms, status \Slab]
\label{def:dilogs}
The \emph{Rogers dilogarithm} is
$L(x):=\Li_2(x)+\tfrac12\log(x)\log(1-x)$ for $0<x<1$. The \emph{Bloch--Wigner function} is
\begin{equation}
D(z):=\imag\big(\Li_2(z)\big)+\arg(1-z)\,\log|z|,\qquad z\in\Cbb,
\end{equation}
a real-analytic, single-valued function on $\Pbb^1(\Cbb)$, continuous on all of
$\Pbb^1(\Cbb)$, vanishing at $0,1,\infty$, and odd under $z\mapsto\bar z$ and
$z\mapsto1/z$.
\end{definition}

\begin{proposition}[The five-term relation, three equivalent forms, status \Slab]
\label{prop:fiveterm}
The following hold.
\begin{enumerate}[label=\textup{(\alph*)},leftmargin=2.2em]
\item \textup{(Rogers form.)} For $0<x,y<1$,
\begin{equation}
L(x)+L(y)=L(xy)+L\!\left(\tfrac{x(1-y)}{1-xy}\right)+L\!\left(\tfrac{y(1-x)}{1-xy}\right).
\end{equation}
\item \textup{(Bloch--Wigner form.)} For $u,v\in\Cbb$,
\begin{equation}
\label{eq:bwfive}
D(u)+D(v)+D\!\left(\tfrac{1-u}{1-uv}\right)+D(1-uv)+D\!\left(\tfrac{1-v}{1-uv}\right)=0.
\end{equation}
\item \textup{(Cross-ratio / geometric form.)} For five points $z_0,\dots,z_4\in\Pbb^1(\Cbb)$
in general position, with $[\,\widehat{z_i}\,]$ the cross-ratio of the four points remaining
after omitting $z_i$,
\begin{equation}
\sum_{i=0}^{4}(-1)^i\,D\big([\,\widehat{z_i}\,]\big)=0.
\end{equation}
\end{enumerate}
\end{proposition}

\begin{proof}[Proof (sketch, standard)]
All three forms are equivalent by direct substitution of cross-ratios of five points into
the algebraic five-term relation among $\Li_2$-values; the geometric form follows by
applying the relation to the five cross-ratios of a $5$-point configuration and using the
$\mathrm{PGL}_2$-invariance of $D\circ(\text{cross-ratio})$. Wojtkowiak's theorem shows every
one-variable functional equation of the dilogarithm is a consequence of this single
relation. See Zagier's survey \cite{ZagierDilog2007} and \cite{ZagierBW1990}.
\end{proof}

\subsection{The Bloch group}
\label{subsec:blochgroup}

\begin{definition}[Bloch group, status \Slab]
\label{def:blochgroup}
Let $F$ be a field. Let $\Zbb[F^\flat]$ be the free abelian group on symbols $[x]$, one for
each $x\in F^\flat:=F\setminus\{0,1\}$, and let
\begin{equation}
\cobr_2\colon \Zbb[F^\flat]\longrightarrow \Lambda^2(F^\times),
\qquad [x]\longmapsto (1-x)\wedge x .
\end{equation}
Write $\Bl_2(F):=\ker\cobr_2$ (the \emph{Bloch elements}, on which the cobracket into
$\Lambda^2 F^\times$ vanishes). The \emph{Bloch group} is the quotient
\begin{equation}
\Bl(F):=\Bl_2(F)\big/\langle\text{five-term relations}\rangle,
\end{equation}
where the five-term relations are the elements
$[x]-[y]+[\tfrac{y}{x}]-[\tfrac{1-x^{-1}}{1-y^{-1}}]+[\tfrac{1-x}{1-y}]$ (Suslin's
normalization). Equivalently, $\Bl(F)=\Zbb[F^\flat]/\langle\text{five-term}\rangle$
intersected with $\ker\cobr_2$.
\end{definition}

\begin{remark}[The Bloch group is the weight-2 piece of $\LG(F)$, status \Slab]
\label{rem:blochcoalg}
The map $\cobr_2$ of \Cref{def:blochgroup} is exactly the weight-$2$ cobracket of Rung~IV:
for the motivic dilogarithm class $\Li_2^{\mathfrak m}(x)$ one has
$\cobr\,\Li_2^{\mathfrak m}(x)=(1-x)\wedge x\in\Lambda^2\big(F^\times\otimes\Qbb\big)$, since
the reduced coproduct is
$\coA'\Li_2^{\mathfrak m}(x)=-\Li_1^{\mathfrak m}(x)\otimes\log^{\mathfrak m}(x)
=\log^{\mathfrak m}(1-x)\otimes\log^{\mathfrak m}(x)$ (using $\Li_1(x)=-\log(1-x)$), whose
antisymmetrization is $\log(1-x)\wedge\log(x)=(1-x)\wedge x$. Thus the kernel
$\Bl_2(F)$ is the subgroup of $\Zbb[F^\flat]$ on which the weight-$2$ cobracket vanishes,
and $\Bl(F)\otimes\Qbb$ is, up to identification, the weight-$2$ part $\LG(F)_2$ of the
Goncharov Lie coalgebra. \emph{The five-term relation is not an accident of $\Li_2$; it is
the defining relation of $\LG(F)_2$.}
\end{remark}

\subsection{The Bloch--Wigner regulator}
\label{subsec:bwreg}

\begin{theorem}[The Bloch--Wigner regulator on $\Kthy_3^{\mathrm{ind}}(F)$, status \Slab]
\label{thm:bwreg}
Let $F\subset\Cbb$ be a field. The Bloch--Wigner function induces a well-defined group
homomorphism
\begin{equation}
D_*\colon \Bl(F)\longrightarrow\Rbb,\qquad \textstyle\sum_j n_j[x_j]\longmapsto \sum_j n_j\,D(x_j),
\end{equation}
and, composed with Suslin's isomorphism $\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb\cong
\Bl(F)\otimes\Qbb$, yields the \emph{Bloch--Wigner regulator}
\begin{equation}
\label{eq:bwreg}
r\colon \Kthy_3^{\mathrm{ind}}(F)\xrightarrow{\ \sim\ }\Bl(F)\otimes\Qbb
\xrightarrow{\ D_*\ }\Rbb.
\end{equation}
Its well-definedness is equivalent to $D$ satisfying the five-term relation
\eqref{eq:bwfive}; i.e.\ to the vanishing, in $\LG(F)_2$, of the cobracket combination
$\sum(-1)^iD([\widehat{z_i}])$.
\end{theorem}

\begin{proof}
By \Cref{rem:blochcoalg}, the weight-$2$ part of $\LG(F)$ is generated by classes $[x]$,
$x\in F^\flat$, subject to exactly the relations that make the cobracket
$\cobr[x]=(1-x)\wedge x$ consistent; the five-term relation is the statement that a specific
alternating sum of such classes lies in the kernel of the map to $\LG(F)_2$, i.e.\ is a
relation in $\Bl(F)$. The function $D$ is real-analytic and single-valued on $\Pbb^1(\Cbb)$,
and by \Cref{prop:fiveterm}(b) it satisfies the five-term relation identically; hence
$D_*$ annihilates the relation subgroup and descends to a homomorphism $\Bl(F)\to\Rbb$.
Suslin's theorem \cite{Suslin1990} provides the isomorphism
$\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb\cong\Bl(F)\otimes\Qbb$; composing gives $r$.
\end{proof}

\begin{remark}[The single cleanest instance of the emergent property]
\Cref{thm:bwreg} is the library's showcase. The object being mapped,
$\Kthy_3^{\mathrm{ind}}(F)$ (equivalently the weight-$2$ part of $\LG(F)$), is
\emph{pre-numerical}: a $K$-theory class, an element of a coalgebra of framed motives
(Rung~III/IV). The regulator $D$ is the arrow that finally \emph{produces a real number}.
And the arrow is well-defined \emph{precisely because} of Rung~II/IV's functional-equation
bookkeeping: the five-term relation, which in Rung~IV is the vanishing of a cobracket, is
in Rung~V the algebraic identity that lets a motivic $K$-theory class map consistently to a
single real number. The cobracket $\cobr$ (``factorization channel / information split''
in the dictionary) is exactly the obstruction whose vanishing licenses measurement.
\end{remark}

\subsection{The number the machine outputs}
\label{subsec:numbers}

The whole point of a regulator is that it emits a \emph{number}. We exhibit three.

\begin{example}[$D(i)$ is Catalan's constant, status \Slab]
\label{ex:catalan}
Take $z=i$. Since $|i|=1$ we have $\log|i|=0$, so the second term of $D$ vanishes and
\begin{equation}
D(i)=\imag\big(\Li_2(i)\big)=\sum_{k\ge0}\frac{(-1)^k}{(2k+1)^2}=G=0.9159655941\ldots,
\end{equation}
\emph{Catalan's constant}. Indeed $\Li_2(i)=-\tfrac{\pi^2}{48}+iG$, so the imaginary part is
$G$ exactly. This is a genuine, checkable real number produced by the regulator on the
weight-$2$ motivic class $[i]\in\Bl(\Qbb(i))$.
\end{example}

\begin{example}[The maximum of $D$ and the regular ideal tetrahedron, status \Slab]
\label{ex:tetra}
On the upper half-plane $D$ attains its maximum at the sixth root of unity
$z=e^{i\pi/3}=\tfrac{1+i\sqrt3}{2}$, with
\begin{equation}
D\big(e^{i\pi/3}\big)=\imag\,\Li_2\big(e^{i\pi/3}\big)=1.0149416064\ldots,
\end{equation}
which is exactly the hyperbolic volume of the \emph{regular ideal tetrahedron}. The
figure-eight knot complement decomposes into two such tetrahedra, so its volume is
$2\,D(e^{i\pi/3})\approx2.02988\ldots$. Here the regulator's output is literally a
\emph{measurable geometric quantity} --- a hyperbolic volume --- and, via Borel's theorem
(\Cref{thm:borel}) specialized to $m=2$ and $F=\Qbb(\sqrt{-3})$, this same number is (up to
an explicit rational and powers of $\pi$) the special value $\zeta_F(2)$. This is the
tightest possible knot of the whole ladder: one real number is simultaneously a
dilogarithm value (Rung~II), a Bloch-group regulator (Rung~V), a hyperbolic volume
(geometry), and a zeta special value (arithmetic).
\end{example}

\begin{example}[A rational multiple in disguise, status \Slab]
\label{ex:pisq}
For a real argument, $D$ degenerates ($D$ vanishes on $\Pbb^1(\Rbb)$), but the underlying
$\Li_2$ still emits recognizable periods: $\Li_2(1)=\zeta(2)=\pi^2/6$ and
$\Li_2(\tfrac12)=\tfrac{\pi^2}{12}-\tfrac12(\log2)^2$. These are the ``rational-multiple''
boundary of the regulator: weight-$2$ classes whose regulator collapses to a period times a
rational, reflecting that the corresponding $K_3$-class is torsion or defined over $\Qbb$
(where $\Kthy_3^{\mathrm{ind}}(\Qbb)\otimes\Qbb=0$). They mark exactly where ``motive $\to$
number'' produces something already visible in Rung~I.
\end{example}

\subsection{The cobracket--regulator square}
\label{subsec:square}

We can now display the exact commuting relationship between Rung~IV's cobracket and
Rung~V's regulator, which is the structural heart of this paper.

\begin{center}
\begin{tikzcd}[column sep=large, row sep=large]
\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb \arrow[r,"\sim"] \arrow[d,"r"'] &
\LG(F)_2 \arrow[d,"\cobr"] \\
\Rbb & \Lambda^2\big(F^\times\otimes\Qbb\big) \arrow[l,"?"']
\end{tikzcd}
\end{center}

The top row is Suslin's identification (\Cref{thm:bwreg}); the right arrow is Rung~IV's
weight-$2$ cobracket $\cobr[x]=(1-x)\wedge x$; the left arrow is Rung~V's regulator $r=D_*$.
The bottom arrow marked ``$?$'' does not exist as a map of the displayed groups --- and
that is the point. The regulator $r$ is defined on the \emph{kernel} of the cobracket
(the Bloch elements $\Bl_2(F)=\ker\cobr_2$): $D$ produces a well-defined number
\emph{exactly on those classes whose cobracket vanishes}. The cobracket detects the
``information split'' of a weight-$2$ observable; the regulator measures precisely the
part that does not split further. \emph{Measurement is the evaluation of the primitives
that survive the decomposition law.}

% =====================================================================
\section{Physical Interpretation via the Dictionary}
\label{sec:physics}

We collect the physical readings, each with its S/H/P label, and add the decomposition
semantics that this rung contributes to the series.

\begin{center}
\small
\begin{longtable}{@{}L{0.27\textwidth} L{0.30\textwidth} L{0.27\textwidth} c@{}}
\toprule
\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
\midrule
\endfirsthead
\toprule
\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
\midrule
\endhead
Period $\int_\Gamma\omega$ & Measured number from geometry & Value of a fully evaluated observable & \Slab \\
Form $\omega$ (de Rham) & Integrand seen by calculation & The analytic ``what'' & \Slab \\
Cycle $\Gamma$ (Betti) & Integration domain / history & The topological ``where'' & \Slab \\
Comparison pairing & Two calculational routes agree & Same number, two computations & \Slab \\
Regulator $r_\alpha$ & Measurement / numerical extraction & Evaluation of surviving primitives & \Slab/\Hlab \\
Borel regulator & Archimedean measurement of $K$-class & Lattice covolume $\to$ $\zeta_F^*(1-m)$ & \Slab \\
Bloch--Wigner $D$ & Weight-2 measured number & Regulator of a single cut-free primitive & \Slab \\
Bloch group $\Bl(F)$ & Space of weight-2 primitives & $\ker(\text{cobracket})$: what does not split & \Slab \\
Five-term relation & Consistency of measurement & Vanishing cobracket $=$ well-defined number & \Slab \\
Period ring $\mathcal P$ & Reachable physical constants & The measurable output space & \Slab/\Hlab \\
Beilinson conjecture & $L$-value $=$ regulator determinant & Arithmetic $\leftrightarrow$ analytic bridge & \Hlab\ (gen.) \\
Regulator output $\in F^\times$ & New measured scale & Re-entry into Rung~I (loop closure) & \Slab/\Hlab \\
\bottomrule
\end{longtable}
\end{center}

\noindent
The last line is this rung's specific contribution to the series' thesis. The regulator's
output is a real number, and a real number (a measured scale, ratio, or cross-ratio) is
exactly an element of Rung~I's domain $F^\times$. Measurement is therefore not an exit from
the mathematical structure but a \emph{re-entry} into its ground floor: the ladder closes
into a loop. This is the hand-off to the synthesis rung.

% =====================================================================
\section{Discussion}
\label{sec:discussion}

\subsection{Limitations}
\label{subsec:limits}

We reproduce the series' limitation discipline, specialized to this rung.
\begin{enumerate}[leftmargin=1.6em]
\item \textbf{Not every analogy is a theory.} \Cref{thm:mult,thm:borel,thm:bwreg} are
status \Slab\ as mathematics; their universal \emph{physical} reading (regulator $=$
measurement of any observable) is status \Hlab. The S/H/P labels are part of the formalism.
\item \textbf{The Beilinson conjecture is open in general.} Beyond low-weight/rank-one
cases (Borel, Dirichlet, some elliptic and modular cases), \Cref{conj:beilinson} is
unproven. Any physical conclusion routed through it inherits status $\ge\Hlab$ by the rule
of composition.
\item \textbf{The Non-Tate obstruction limits the tame story.} When a motivic amplitude
lift has the $H^1$ of an elliptic curve (or another non-Tate simple motive) as a
subquotient, the polylogarithmic anatomy of Rung~IV is unavailable and the period matrix
contains genuine elliptic periods $\omega_1,\omega_2$ (Legendre relation
$\omega_1\eta_2-\omega_2\eta_1=2\pi i$), not $\Qbb$-combinations of multiple zeta values.
The correct regulator then lives on an \emph{elliptic}-polylogarithm coalgebra; the
Bloch--Wigner regulator of \Cref{thm:bwreg} is the tame, weight-$2$, mixed-Tate case only.
\item \textbf{$p$-adic and syntomic regulators are a parallel story.} The archimedean
regulators of this paper have non-archimedean analogues (Besser's syntomic regulator,
Nekov\'a\v{r}'s $p$-adic Beilinson conjectures) that measure the same $K$-theory classes
against $p$-adic rather than real periods. They are outside our scope but are a natural
extension of the ``motive $\to$ number'' arrow to $p$-adic numbers.
\end{enumerate}

\subsection{A novel comparison: cuts versus regulators}
\label{subsec:novel}

Rung~IV showed (its Proposition on discontinuities) that the discontinuity of an amplitude
across a branch point associated to a weight-one primitive $\log s$ picks out exactly the
coaction terms whose second slot is $\log^{\mathfrak m}s$, with coefficient $2\pi i$. This is
a \emph{cut}: an operation that lowers weight by extracting a coaction slot. A regulator,
by contrast, is an operation that \emph{evaluates} a class against a cycle to produce a
number. To this KB's knowledge, no systematic comparison exists in the literature between
the informal ``cut/discontinuity'' operations of the amplitudes community and the
Beilinson/Borel regulator machinery of arithmetic geometry. The cobracket--regulator square
of \Cref{subsec:square} is a first step: it shows that on the weight-$2$ nose, the cut
(cobracket $\cobr[x]=(1-x)\wedge x$) and the measurement (regulator $D_*$) are defined on
complementary parts of the same group --- the cobracket on the whole of $\Zbb[F^\flat]$, the
regulator on its kernel $\Bl_2(F)$. A precise general statement --- that ``taking a
discontinuity'' and ``applying a regulator'' are adjoint operations on the motivic
coaction --- is, we believe, a genuinely open and physically motivated problem.

\subsection{Open problems}
\label{subsec:open}
\begin{itemize}[leftmargin=1.6em]
\item Extend the regulator/Beilinson formalism to the elliptic and modular non-Tate regime
obstructed above: what is the correct ``regulator'' on the elliptic-polylogarithm
coalgebra, and does an elliptic analogue of the Bloch--Wigner five-term consistency hold?
\item Make precise the cut-versus-regulator adjunction of \Cref{subsec:novel}.
\item Determine, for the recently reconstructed Goncharov Lie coalgebra
\cite{KRS2026}, the exact weight-$3$ (and higher) analogues of the Bloch--Wigner regulator,
i.e.\ the higher-weight measurement maps out of $\Kthy_5^{(3)}(F)$.
\end{itemize}

\subsection{Loop closure toward the synthesis}
\label{subsec:closure}

The composite of the five rungs,
\begin{equation}
\label{eq:composite}
F,F^\times\ \xrightarrow{\text{I}}\ \Li_n,\text{iter.\ int.}\ \xrightarrow{\text{II}}\
\Mot(X)\ \xrightarrow{\text{III}}\ \coA,\cobr,\LG(F)\ \xrightarrow{\text{IV}}\
\per,\ \text{regulator}\ \xrightarrow{\text{V}}\ \text{observable},
\end{equation}
reproduces the master formula $\text{observable}=\per(\text{motive})$, with each rung
supplying exactly one arrow. This paper supplied the last arrow --- the one that produces a
number. The number produced by Rung~V (a $\log x$, a $D(z)$, a Borel covolume) is itself an
element of Rung~I's domain $F^\times$: a measured scale one could feed back into a new
kinematic configuration. Measurement is therefore \emph{re-entry}, not exit; the ladder is
a loop. The synthesis rung recomposes \eqref{eq:composite} and tabulates the S/H/P
statistics of the whole; this paper's contribution to that synthesis is the rigorous arrow
$\per$ (\Cref{thm:mult}) and its worked, number-emitting instance $r$ (\Cref{thm:bwreg}).

% =====================================================================
\section{Formalization}
\label{sec:formal}

The theory is accompanied by machine-checkable artifacts, in the spirit of the series'
commitment to formal transparency. We summarize them; the full sources are distributed
with the paper.

\subsection{Haskell}
\label{subsec:haskell}

The Haskell module \texttt{Regulators} provides:
\begin{itemize}[leftmargin=1.6em]
\item a \texttt{PeriodDatum} type $(X,D,\omega,\Gamma)$ and a symbolic period algebra
witnessing the additivity/multiplicativity of \Cref{thm:mult} (the product datum realizes
the product of periods);
\item a numerical Bloch--Wigner function \texttt{blochWigner :: Complex Double -> Double}
via a series-plus-reflection evaluation of $\Li_2$, together with a numerical check of the
five-term relation \eqref{eq:bwfive} and the identity $D(i)=G$ (Catalan) of
\Cref{ex:catalan};
\item a representation of Bloch-group elements $\sum n_j[x_j]$, the weight-$2$ cobracket
$[x]\mapsto(1-x)\wedge x$ into $\Lambda^2 F^\times$, and a check that the five-term
combination lies in its kernel (\Cref{rem:blochcoalg});
\item the Borel rank function $d_m$ of \Cref{def:borel}.
\end{itemize}

\subsection{Lean}
\label{subsec:lean}

The Lean file \texttt{Regulators.lean} (self-contained, no \texttt{Mathlib} import,
namespace \texttt{Regulators}) declares the core structures --- \texttt{PeriodDatum}, the
period map, the \texttt{Regulator} map, and the \texttt{BlochGroup} as a quotient by the
five-term relation --- and states the main theorems: multiplicativity of the period pairing
(\Cref{thm:mult}), the Borel rank formula (\Cref{thm:borel}(i)), and well-definedness of the
Bloch--Wigner regulator (\Cref{thm:bwreg}). Statements provable from the elementary
scaffolding are proved; the deep theorems (Suslin's isomorphism, Borel's covolume) are
recorded as \texttt{theorem} statements with \texttt{sorry} and a comment naming the paper
result, in the honest spirit of the S/H/P discipline.

% =====================================================================
\section{Conclusion}
\label{sec:conclusion}

We built the arrow the ladder was missing. Rungs I--IV assemble a pre-numerical machine:
a disciplined domain of ratios, the transcendental functions on it, the motive behind
those functions, and the coalgebraic law that anatomizes the motive. Rung~V turns the
crank. The period pairing $\per(\Pi)=\int_\Gamma\omega$ pairs de Rham form against Betti
cycle to produce a number, and \Cref{thm:mult} shows this pairing is a ring homomorphism
compatible with amplitude factorization. The regulator map $r_\alpha$ packages the pairing
$K$-theoretically; Borel's theorem (\Cref{thm:borel}) ties its output lattice to Dedekind
zeta values, and Beilinson's conjecture (\Cref{conj:beilinson}) is the general $L$-value
template. The showcase is the Bloch--Wigner regulator (\Cref{thm:bwreg}): the dilogarithm
five-term relation of Rung~II, re-read as a vanishing cobracket in Rung~IV, is exactly what
makes a $K_3$-class map consistently to a single real number --- and that number is
Catalan's constant, or a hyperbolic volume, or a zeta value. The emergent property is the
passage from motivic object to measurable number; and because the number re-enters
Rung~I's $F^\times$, the ladder closes into a loop. Measurement, in this library, is the
evaluation of the primitives that survive the decomposition law.

% =====================================================================
\begin{thebibliography}{99}

\bibitem{KZ2001} M.~Kontsevich, D.~Zagier, ``Periods,'' in \emph{Mathematics Unlimited ---
2001 and Beyond}, Springer, 2001, pp.\ 771--808.

\bibitem{GonReg} A.~B.~Goncharov, ``Regulators,'' in \emph{Handbook of $K$-theory}, Vol.\
1--2, Springer, 2005, pp.\ 295--349; arXiv:math/0407308.

\bibitem{Borel1977} A.~Borel, ``Cohomologie de $\mathrm{SL}_n$ et valeurs de fonctions
z\^eta aux points entiers,'' \emph{Ann.\ Sc.\ Norm.\ Super.\ Pisa Cl.\ Sci.} (4) \textbf{4}
(1977), 613--636.

\bibitem{Bloch2000} S.~Bloch, \emph{Higher Regulators, Algebraic $K$-Theory, and Zeta
Functions of Elliptic Curves} (1978 Irvine lectures), CRM Monograph Series \textbf{11},
American Mathematical Society, 2000.

\bibitem{EV1988} H.~Esnault, E.~Viehweg, ``Deligne--Beilinson cohomology,'' in
\emph{Beilinson's Conjectures on Special Values of $L$-Functions}, Perspectives in
Mathematics \textbf{4}, Academic Press, 1988, pp.\ 43--91.

\bibitem{Nekovar1994} J.~Nekov\'a\v{r}, ``Beilinson's conjectures,'' in \emph{Motives}
(Seattle, WA, 1991), Proc.\ Sympos.\ Pure Math.\ \textbf{55}, Part 1, American Mathematical
Society, 1994, pp.\ 537--570.

\bibitem{Beilinson1985} A.~A.~Beilinson, ``Higher regulators and values of $L$-functions,''
\emph{J.\ Soviet Math.} \textbf{30} (1985), 2036--2070.

\bibitem{ZagierK1991} D.~Zagier, ``Polylogarithms, Dedekind zeta functions, and the
algebraic $K$-theory of fields,'' in \emph{Arithmetic Algebraic Geometry}, Progress in
Mathematics \textbf{89}, Birkh\"auser, 1991, pp.\ 391--430.

\bibitem{ZagierBW1990} D.~Zagier, ``The Bloch--Wigner--Ramakrishnan polylogarithm
function,'' \emph{Math.\ Ann.} \textbf{286} (1990), 613--624.

\bibitem{ZagierDilog2007} D.~Zagier, ``The Dilogarithm Function,'' in \emph{Frontiers in
Number Theory, Physics, and Geometry II}, Springer, 2007, pp.\ 3--65.

\bibitem{Suslin1990} A.~A.~Suslin, ``$K_3$ of a field, and the Bloch group,'' \emph{Proc.\
Steklov Inst.\ Math.} \textbf{183} (1991), 217--239 (Russian original 1990).

\bibitem{DG2005} P.~Deligne, A.~B.~Goncharov, ``Groupes fondamentaux motiviques de Tate
mixte,'' \emph{Ann.\ Sci.\ \'Ecole Norm.\ Sup.} \textbf{38} (2005), 1--56;
arXiv:math/0302267.

\bibitem{BlochKriz1994} S.~Bloch, I.~Kriz, ``Mixed Tate Motives,'' \emph{Ann.\ of Math.}
\textbf{140} (1994), 557--605.

\bibitem{GonMTM2001} A.~B.~Goncharov, ``Multiple polylogarithms and mixed Tate motives,''
arXiv:math/0103059 (2001).

\bibitem{BrownCosmic2017} F.~Brown, ``Feynman amplitudes, coaction principle, and cosmic
Galois group,'' \emph{Commun.\ Number Theory Phys.} \textbf{11} (2017), 453--556;
arXiv:1512.06409.

\bibitem{Besser2000} A.~Besser, ``Syntomic regulators and $p$-adic integration I:
rigid syntomic regulators,'' \emph{Israel J.\ Math.} \textbf{120} (2000), 291--334.

\bibitem{Neukirch1999} J.~Neukirch, \emph{Algebraic Number Theory}, Grundlehren der
mathematischen Wissenschaften \textbf{322}, Springer, 1999.

\bibitem{KRS2026} A.~Kupers, D.~Rudenko, I.~Sierra, ``The Goncharov Lie coalgebra of a
field,'' arXiv:2606.23863 (2026).

\end{thebibliography}

\end{document}
</stdin>
2026-07-05T23:12:52.617081Z ERROR codex_memories_write::phase2: Phase 2 no changes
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
hook: UserPromptSubmit Completed
codex
I’ll use the `superpowers:using-superpowers` skill first because the session instructions require it at the start, then I’ll compile/check the LaTeX and map findings back to file line numbers.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,220p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/using-superpowers/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
---
name: using-superpowers
description: Use when starting any conversation - establishes how to find and use skills, requiring skill invocation before ANY response including clarifying questions
---

<SUBAGENT-STOP>
If you were dispatched as a subagent to execute a specific task, ignore this skill.
</SUBAGENT-STOP>

<EXTREMELY-IMPORTANT>
If you think there is even a 1% chance a skill might apply to what you are doing, you ABSOLUTELY MUST invoke the skill.

IF A SKILL APPLIES TO YOUR TASK, YOU DO NOT HAVE A CHOICE. YOU MUST USE IT.

This is not negotiable. You cannot rationalize your way out of this.
</EXTREMELY-IMPORTANT>

## The Rule

**Invoke relevant or requested skills BEFORE any response or action** — including clarifying questions, exploring the codebase, or checking files. If it turns out wrong for the situation, you don't have to use it.

**Before entering plan mode:** if you haven't already brainstormed, invoke the brainstorming skill first.

Then announce "Using [skill] to [purpose]" and follow the skill exactly. If it has a checklist, create a todo per item.

## Skill Priority

When multiple skills apply, process skills come first — they set the approach, then implementation skills (frontend-design, etc.) carry it out. Brainstorming and systematic-debugging are Superpowers' most common process skills, but the rule holds for any of them.

- "Let's build X" → superpowers:brainstorming first, then implementation skills.
- "Fix this bug" → superpowers:systematic-debugging first, then domain skills.

## Red Flags

These thoughts mean STOP—you're rationalizing:

| Thought | Reality |
|---------|---------|
| "This is just a simple question" | Questions are tasks. Check for skills. |
| "I need more context first" | Skill check comes BEFORE clarifying questions. |
| "Let me explore the codebase first" | Skills tell you HOW to explore. Check first. |
| "I can check git/files quickly" | Files lack conversation context. Check for skills. |
| "Let me gather information first" | Skills tell you HOW to gather information. |
| "This doesn't need a formal skill" | If a skill exists, use it. |
| "I remember this skill" | Skills evolve. Read current version. |
| "This doesn't count as a task" | Action = task. Check for skills. |
| "The skill is overkill" | Simple things become complex. Use it. |
| "I'll just do this one thing first" | Check BEFORE doing anything. |
| "This feels productive" | Undisciplined action wastes time. Skills prevent this. |
| "I know what that means" | Knowing the concept ≠ using the skill. Invoke it. |

## Platform Adaptation

If your harness appears here, read its reference file for special instructions:

- Codex: `references/codex-tools.md`
- Pi: `references/pi-tools.md`
- Antigravity: `references/antigravity-tools.md`

## User Instructions

User instructions (CLAUDE.md, AGENTS.md, GEMINI.md, etc, direct requests) take precedence over skills, which in turn override default behavior. Only skip skill workflows or instructions when your human partner has explicitly told you to.

codex
Using `superpowers:using-superpowers` to keep the workflow aligned with the session’s required skill process.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,260p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/using-superpowers/references/codex-tools.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
## Subagent dispatch requires multi-agent support

Add to your Codex config (`~/.codex/config.toml`):

```toml
[features]
multi_agent = true
```

This enables `spawn_agent`, `wait_agent`, and `close_agent` for skills like `dispatching-parallel-agents` and `subagent-driven-development`. When using subagent-driven-development, you should always close implementer and reviewer subagents when they have finished all their work.

## Environment Detection

Skills that create worktrees or finish branches should detect their
environment with read-only git commands before proceeding:

```bash
GIT_DIR=$(cd "$(git rev-parse --git-dir)" 2>/dev/null && pwd -P)
GIT_COMMON=$(cd "$(git rev-parse --git-common-dir)" 2>/dev/null && pwd -P)
BRANCH=$(git branch --show-current)
```

- `GIT_DIR != GIT_COMMON` → already in a linked worktree (skip creation)
- `BRANCH` empty → detached HEAD (cannot branch/push/PR from sandbox)

See `using-git-worktrees` Step 0 and `finishing-a-development-branch`
Step 1 for how each skill uses these signals.

## Codex App Finishing

When the sandbox blocks branch/push operations (detached HEAD in an
externally managed worktree), the agent commits all work and informs
the user to use the App's native controls:

- **"Create branch"** — names the branch, then commit/push/PR via App UI
- **"Hand off to local"** — transfers work to the user's local checkout

The agent can still run tests, stage files, and output suggested branch
names, commit messages, and PR descriptions for the user to copy.

codex
I’m going to verify against the checked-in file rather than only the pasted copy, because line numbers and actual auxiliary-file behavior matter for LaTeX reviews.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^|/)regulators-period-pairing'"\\.tex"'$|(''^|/)AGENTS'"\\.md"'$|(''^|/)Makefile$|(''^|/)latexmkrc$|(''^|/)'"\\.latexmkrc"'$|(''^|/)references'"\\.bib"'$|(''^|/)bibliography'"\\.bib"'$'"'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Users/mlong/Documents/Development/mathematics-physical-representation
papers/latex/regulators-period-pairing.tex

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/regulators-period-pairing.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	% ===== Core math =====
     4	\usepackage{amsmath, amssymb, amsthm}
     5	\usepackage{mathtools}
     6	% ===== Diagrams =====
     7	\usepackage{tikz-cd}
     8	\usepackage{tikz}
     9	\usetikzlibrary{arrows.meta, positioning, calc, fit, backgrounds}
    10	% ===== References =====
    11	\usepackage{hyperref}
    12	\usepackage{cleveref}
    13	% ===== Graphics / layout =====
    14	\usepackage{graphicx}
    15	\usepackage[margin=1in]{geometry}
    16	% ===== GrokRxiv sidebar =====
    17	% `everypage` provides the page-1 hook for the GrokRxiv DOI sidebar below.
    18	% Modern LaTeX kernels emit a benign "legacy status" informational notice on
    19	% load (not an error); the document compiles cleanly.
    20	\usepackage{everypage}
    21	\usepackage{xcolor}
    22	% ===== Misc =====
    23	\usepackage{booktabs}
    24	\usepackage{array}
    25	\usepackage{longtable}
    26	\usepackage{enumitem}
    27	\usepackage{mdframed}
    28	
    29	% Ragged-right fixed-width column type for wrapping tables (avoids overfull
    30	% boxes and hyphenation overruns in the dictionary tables).
    31	\newcolumntype{L}[1]{>{\raggedright\arraybackslash}p{#1}}
    32	
    33	\hypersetup{
    34	  colorlinks=true,
    35	  linkcolor=blue!55!black,
    36	  citecolor=green!45!black,
    37	  urlcolor=blue!65!black,
    38	  pdftitle={Regulators and the Period Pairing: From Motivic Object to Measurable Number},
    39	  pdfauthor={Matthew Long}
    40	}
    41	
    42	% ===== Theorem environments =====
    43	\newtheorem{theorem}{Theorem}[section]
    44	\newtheorem{proposition}[theorem]{Proposition}
    45	\newtheorem{lemma}[theorem]{Lemma}
    46	\newtheorem{corollary}[theorem]{Corollary}
    47	\theoremstyle{definition}
    48	\newtheorem{definition}[theorem]{Definition}
    49	\newtheorem{example}[theorem]{Example}
    50	\newtheorem{conjecture}[theorem]{Conjecture}
    51	\theoremstyle{remark}
    52	\newtheorem{remark}[theorem]{Remark}
    53	
    54	% ===== Status-box environment (S/H/P epistemic labels) =====
    55	\newmdenv[
    56	  linecolor=gray!55,
    57	  backgroundcolor=gray!7,
    58	  linewidth=0.6pt,
    59	  skipabove=8pt,
    60	  skipbelow=8pt,
    61	  innertopmargin=6pt,
    62	  innerbottommargin=6pt
    63	]{statusbox}
    64	
    65	% ===== Notation macros =====
    66	\providecommand{\llbracket}{[\![}
    67	\providecommand{\rrbracket}{]\!]}
    68	\newcommand{\Mot}{\mathrm{Mot}}
    69	\newcommand{\Real}{\mathrm{Real}}
    70	\newcommand{\Obs}{\mathrm{Obs}}
    71	\newcommand{\per}{\mathrm{per}}
    72	\newcommand{\Am}{\mathcal{A}}
    73	\newcommand{\Amm}{\mathcal{A}^{\mathfrak{m}}}
    74	\newcommand{\Lie}{\mathcal{L}}
    75	\newcommand{\LG}{\mathcal{L}_{G}}
    76	\newcommand{\Bl}{\mathcal{B}}
    77	\newcommand{\Dom}{\mathsf{Dom}}
    78	\newcommand{\Math}{\mathsf{Math}}
    79	\newcommand{\Phys}{\mathsf{Phys}}
    80	\newcommand{\Betti}{\mathrm{B}}
    81	\newcommand{\dR}{\mathrm{dR}}
    82	\newcommand{\Hdg}{\mathrm{Hdg}}
    83	\newcommand{\etale}{\text{\'et}}
    84	\newcommand{\Li}{\mathrm{Li}}
    85	\newcommand{\wt}{\mathrm{wt}}
    86	\newcommand{\dep}{\mathrm{dep}}
    87	\newcommand{\coA}{\Delta}
    88	\newcommand{\cobr}{\delta}
    89	\newcommand{\Prim}{\mathrm{Prim}}
    90	\newcommand{\Zmot}{\mathcal{H}}
    91	\newcommand{\Kthy}{K}
    92	\newcommand{\HD}{H_{\mathcal{D}}}
    93	\newcommand{\MTM}{\mathrm{MTM}}
    94	\newcommand{\Ext}{\mathrm{Ext}}
    95	\newcommand{\Qbb}{\mathbb{Q}}
    96	\newcommand{\Zbb}{\mathbb{Z}}
    97	\newcommand{\Cbb}{\mathbb{C}}
    98	\newcommand{\Rbb}{\mathbb{R}}
    99	\newcommand{\Pbb}{\mathbb{P}}
   100	\newcommand{\Nbb}{\mathbb{N}}
   101	\newcommand{\Gm}{\mathbb{G}_m}
   102	\newcommand{\id}{\mathrm{id}}
   103	\newcommand{\Hom}{\mathrm{Hom}}
   104	\newcommand{\ol}[1]{\overline{#1}}
   105	\DeclareMathOperator{\Discop}{Disc}
   106	\DeclareMathOperator{\imag}{Im}
   107	\DeclareMathOperator{\real}{Re}
   108	\DeclareMathOperator{\rank}{rank}
   109	\DeclareMathOperator{\covol}{covol}
   110	\DeclareMathOperator{\vol}{vol}
   111	% Status labels rendered so they are identical in text and math mode.
   112	\newcommand{\Slab}{\ensuremath{\mathsf{S}}}
   113	\newcommand{\Hlab}{\ensuremath{\mathsf{H}}}
   114	\newcommand{\Plab}{\ensuremath{\mathsf{P}}}
   115	
   116	% ===== GrokRxiv DOI sidebar =====
   117	\definecolor{grokgray}{RGB}{110,110,110}
   118	\AddEverypageHook{%
   119	  \ifnum\value{page}=1
   120	    \begin{tikzpicture}[remember picture, overlay]
   121	      \node[
   122	        rotate=90,
   123	        anchor=south,
   124	        font=\Large\sffamily\bfseries\color{grokgray},
   125	        inner sep=0pt
   126	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   127	      {GrokRxiv:2026.07.regulators-period-pairing\quad
   128	       [\,math.NT\,]\quad
   129	       05 Jul 2026};
   130	    \end{tikzpicture}
   131	  \fi
   132	}
   133	
   134	\title{\bfseries Regulators and the Period Pairing:\\ From Motivic Object to Measurable Number\\[4pt]
   135	\large Part V of \emph{Mathematics $\leftrightarrow$ Physical Representation:\\ A Modular Library}}
   136	
   137	\author{Matthew Long \\
   138	\textit{The YonedaAI Collaboration} \\
   139	\textit{YonedaAI Research Collective} \\
   140	Chicago, IL \\
   141	\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
   142	
   143	\date{5 July 2026}
   144	
   145	\begin{document}
   146	\maketitle
   147	
   148	\begin{abstract}
   149	This is Part V, the final constructive rung, of the modular library \emph{Mathematics $\leftrightarrow$ Physical Representation}, whose governing thesis is that a Goncharov-style Lie coalgebra is a \emph{bookkeeping system} for how physical observables decompose into irreducible informational constituents, and that a physical number is the \emph{realization} of a pre-numerical motivic object along the pipeline $\text{observable}=\per(\text{motive})$. Rungs I--IV built, in turn, the disciplined domain of observable ratios ($F^\times$), the transcendental functions valued on it ($\Li_n$, iterated integrals), the pre-numerical object behind those functions (the motive), and the coalgebraic decomposition law that anatomizes it (the coproduct $\coA$ and cobracket $\cobr$ on the Goncharov Lie coalgebra $\LG(F)$). What has been missing is the arrow that actually \emph{evaluates} the structure: the map that turns a motivic object into the single real number an experimentalist could compare to data. This paper supplies it. We formalize the \emph{period datum} $\Pi=(X,D,\omega,\Gamma)$ and the \emph{period pairing} $\per(\Pi)=\int_\Gamma\omega$, and we introduce the \emph{regulator map} $r_\alpha\colon \Kthy_\bullet(X)\otimes\Qbb\to \HD^\bullet(X,\Qbb(n))$ from algebraic $K$-theory to Deligne--Beilinson cohomology. We prove (T1) multiplicativity and additivity of the period pairing, licensing $\Am=\per(\Amm)$ as a ring homomorphism compatible with amplitude factorization; (T2) Borel's rank-and-covolume theorem tying the regulator lattice to Dedekind $\zeta$-values; and we state (T3) Beilinson's conjecture as the general $L$-value template. The centrepiece is a fully worked derivation, carried the whole way from the dilogarithm five-term relation of Rung II, of the \emph{Bloch--Wigner regulator} $r\colon \Kthy_3^{\mathrm{ind}}(F)\to \Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$: we show its very well-definedness \emph{is} the vanishing, in $\LG(F)$, of the cobracket combination $\sum(-1)^i D([\cdots])$, and we exhibit the concrete number the machine outputs ($D(i)$ equals Catalan's constant; $D(e^{i\pi/3})$ is the volume of the regular ideal tetrahedron). Throughout we retain the S/H/P epistemic-status discipline of the series, name the emergent property added by this rung --- the passage from motive to measurable real number --- and show how the regulator's output re-enters Rung~I's domain $F^\times$, closing the ladder into a loop. A compiling Haskell formalization and a Lean sketch of the period/regulator/Bloch-group types accompany the theory.
   150	\end{abstract}
   151	
   152	\tableofcontents
   153	
   154	% =====================================================================
   155	\section{Introduction}
   156	\label{sec:intro}
   157	
   158	\subsection{The modular ladder and where Part V sits}
   159	\label{subsec:ladder}
   160	
   161	The library \emph{Mathematics $\leftrightarrow$ Physical Representation} formalizes a single
   162	thesis:
   163	\begin{quote}
   164	A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a
   165	\emph{bookkeeping system} for how physical quantities break apart into irreducible
   166	informational constituents.
   167	\end{quote}
   168	A physical observable --- a scattering amplitude, a Feynman period, an entropy, a
   169	special value of an $L$-function --- is treated as the \emph{numerical realization} of a
   170	deeper, pre-numerical, structured object (a \emph{motive}), and the question ``what is
   171	this observable made of?'' is answered not by further computation but by a
   172	\emph{coalgebraic decomposition law}. The library is deliberately \emph{modular}: rather
   173	than positing a single universal functor from all of mathematics to all of physics, it
   174	builds a ladder of domain-indexed rungs, each defensible on its own, each composing with
   175	its neighbour to add one emergent structural property that the level below cannot
   176	express.
   177	
   178	\begin{center}
   179	\small
   180	\begin{tabular}{@{}c L{0.30\textwidth} L{0.46\textwidth}@{}}
   181	\toprule
   182	\textbf{Rung} & \textbf{New structure} & \textbf{Emergent property} \\
   183	\midrule
   184	I & $F$, $F^\times$, cross-ratios, $M_{0,n}$ & disciplined domain of observable values \\
   185	II & $\Li_n$, iterated integrals, symbol & transcendental depth $=$ loop order \\
   186	III & motives $\Mot(X)$, realizations, comparison iso.\ & the pre-numerical object behind measurement \\
   187	IV & $\coA$, $\cobr$, Goncharov Lie coalgebra $\LG(F)$ & the decomposition law of observables \\
   188	\textbf{V} & \textbf{regulators, period pairing} $\per(\Pi)=\int_\Gamma\omega$ & \textbf{passage from motive to measurable number} \\
   189	Synth.\ & recomposition $\text{observable}=\per(\text{motive})$ & measurement as closure of the ladder \\
   190	\bottomrule
   191	\end{tabular}
   192	\end{center}
   193	
   194	Rungs I--IV assemble an elaborate pre-numerical machine but never turn its crank. Rung~I
   195	supplies the raw ratios $F^\times$; Rung~II supplies the special functions $\Li_n$ valued
   196	on Rung~I's domain; Rung~III recognizes the specific transcendental numbers of Rung~II as
   197	\emph{periods} of one geometric-arithmetic object; Rung~IV endows that object with a
   198	coproduct $\coA$ and cobracket $\cobr$ that expose its primitive pieces. At the end of
   199	Rung~IV we possess a fully anatomized \emph{motivic amplitude object} $\Amm$ --- but $\Amm$
   200	is not a number. \emph{This paper builds the arrow that makes it one.}
   201	
   202	\subsection{The emergent property added by Part V}
   203	\label{subsec:emergent}
   204	
   205	The structure introduced by this rung is the pair
   206	\begin{equation}
   207	\label{eq:masterV}
   208	\boxed{\;
   209	\per(\Pi)=\int_\Gamma\omega,\qquad
   210	\Pi=(X,D,\omega,\Gamma),
   211	\qquad
   212	r_\alpha\colon \Kthy_\bullet(X)\otimes\Qbb\longrightarrow \HD^\bullet(X,\Qbb(n)).
   213	\;}
   214	\end{equation}
   215	The first is the \emph{period pairing}: a differential form $\omega$ (de Rham data, the
   216	integrand) paired against an integration cycle $\Gamma$ (Betti data, the domain of
   217	accumulation) produces a complex number. The second is the \emph{regulator map}: a map
   218	from the algebraic $K$-theory (equivalently, motivic cohomology) of a variety to a
   219	realization cohomology carrying real-analytic data, whose composite with a period pairing
   220	extracts genuine real numbers --- the numbers appearing in Borel's theorem and the
   221	Beilinson conjectures.
   222	
   223	The emergent property is exactly what its name says: \textbf{the passage from a motivic
   224	object to a measurable real number}. Rung~IV could decompose an amplitude into its
   225	primitive constituents but produced no number; Rung~V evaluates the constituents against
   226	a concrete cycle and returns the number. Crucially, that number is \emph{itself} an
   227	element of Rung~I's domain $F^\times$ (a scale, a ratio, a measured invariant), so the
   228	ladder does not terminate at measurement --- it \emph{closes into a loop}, re-entering its
   229	own ground floor. This loop closure is the subject of the synthesis rung; here we prove
   230	the arrow that makes it possible.
   231	
   232	\subsection{The epistemic-status discipline}
   233	\label{subsec:status}
   234	
   235	Following the whole series, we tag every dictionary entry and every claim with one of
   236	three epistemic-status labels, and we regard these labels as \emph{part of the
   237	formalism}, not as decoration. They are the series' core honesty device: a chain of
   238	translations is only as reliable as its weakest link.
   239	
   240	\begin{statusbox}
   241	\begin{center}
   242	\begin{tabular}{@{}c L{0.42\textwidth} L{0.40\textwidth}@{}}
   243	\toprule
   244	\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
   245	\midrule
   246	\Slab{} & standard use in mathematics or mathematical physics & the Borel regulator; the Bloch--Wigner function on $\Bl(F)$ \\
   247	\Hlab{} & strong heuristic representation-dictionary entry & regulator as ``measurement/numerical extraction'' \\
   248	\Plab{} & speculative philosophical ontology & physical reality as the realization layer of motivic information \\
   249	\bottomrule
   250	\end{tabular}
   251	\end{center}
   252	\end{statusbox}
   253	
   254	\noindent
   255	Composite labels \Slab/\Hlab{} and \Hlab/\Plab{} occur where an entry is standard as pure
   256	mathematics but heuristic or speculative in its \emph{physical} reading. We adopt the
   257	following rule verbatim.
   258	
   259	\begin{statusbox}
   260	\noindent\textbf{Rule of composition (status monotonicity).} If two representation

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(ref|Cref|cref|cite)\\{|\\\\label\\{|\\\\usepackage|\\\\newcommand|\\\\DeclareMathOperator|\\\\begin\\{tikzcd\\}|\\\\AddEverypageHook|\\\\mathbb A|\\\\mathcal P|\\\\mathrm\\{comp\\}|KB' papers/latex/regulators-period-pairing.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
4:\usepackage{amsmath, amssymb, amsthm}
5:\usepackage{mathtools}
7:\usepackage{tikz-cd}
8:\usepackage{tikz}
11:\usepackage{hyperref}
12:\usepackage{cleveref}
14:\usepackage{graphicx}
15:\usepackage[margin=1in]{geometry}
20:\usepackage{everypage}
21:\usepackage{xcolor}
23:\usepackage{booktabs}
24:\usepackage{array}
25:\usepackage{longtable}
26:\usepackage{enumitem}
27:\usepackage{mdframed}
68:\newcommand{\Mot}{\mathrm{Mot}}
69:\newcommand{\Real}{\mathrm{Real}}
70:\newcommand{\Obs}{\mathrm{Obs}}
71:\newcommand{\per}{\mathrm{per}}
72:\newcommand{\Am}{\mathcal{A}}
73:\newcommand{\Amm}{\mathcal{A}^{\mathfrak{m}}}
74:\newcommand{\Lie}{\mathcal{L}}
75:\newcommand{\LG}{\mathcal{L}_{G}}
76:\newcommand{\Bl}{\mathcal{B}}
77:\newcommand{\Dom}{\mathsf{Dom}}
78:\newcommand{\Math}{\mathsf{Math}}
79:\newcommand{\Phys}{\mathsf{Phys}}
80:\newcommand{\Betti}{\mathrm{B}}
81:\newcommand{\dR}{\mathrm{dR}}
82:\newcommand{\Hdg}{\mathrm{Hdg}}
83:\newcommand{\etale}{\text{\'et}}
84:\newcommand{\Li}{\mathrm{Li}}
85:\newcommand{\wt}{\mathrm{wt}}
86:\newcommand{\dep}{\mathrm{dep}}
87:\newcommand{\coA}{\Delta}
88:\newcommand{\cobr}{\delta}
89:\newcommand{\Prim}{\mathrm{Prim}}
90:\newcommand{\Zmot}{\mathcal{H}}
91:\newcommand{\Kthy}{K}
92:\newcommand{\HD}{H_{\mathcal{D}}}
93:\newcommand{\MTM}{\mathrm{MTM}}
94:\newcommand{\Ext}{\mathrm{Ext}}
95:\newcommand{\Qbb}{\mathbb{Q}}
96:\newcommand{\Zbb}{\mathbb{Z}}
97:\newcommand{\Cbb}{\mathbb{C}}
98:\newcommand{\Rbb}{\mathbb{R}}
99:\newcommand{\Pbb}{\mathbb{P}}
100:\newcommand{\Nbb}{\mathbb{N}}
101:\newcommand{\Gm}{\mathbb{G}_m}
102:\newcommand{\id}{\mathrm{id}}
103:\newcommand{\Hom}{\mathrm{Hom}}
104:\newcommand{\ol}[1]{\overline{#1}}
105:\DeclareMathOperator{\Discop}{Disc}
106:\DeclareMathOperator{\imag}{Im}
107:\DeclareMathOperator{\real}{Re}
108:\DeclareMathOperator{\rank}{rank}
109:\DeclareMathOperator{\covol}{covol}
110:\DeclareMathOperator{\vol}{vol}
112:\newcommand{\Slab}{\ensuremath{\mathsf{S}}}
113:\newcommand{\Hlab}{\ensuremath{\mathsf{H}}}
114:\newcommand{\Plab}{\ensuremath{\mathsf{P}}}
118:\AddEverypageHook{%
156:\label{sec:intro}
159:\label{subsec:ladder}
203:\label{subsec:emergent}
207:\label{eq:masterV}
233:\label{subsec:status}
267:\label{subsec:summary}
270:\item \Cref{sec:dictionary} reproduces the master Math$\to$Physics dictionary of the
273:\item \Cref{sec:periods} formalizes the period datum $\Pi=(X,D,\omega,\Gamma)$ and the
275:proves \textbf{\Cref{thm:mult}} (multiplicativity and additivity of the period pairing),
276:with \textbf{\Cref{cor:factor}} showing periods respect factorized amplitudes. This is
278:\item \Cref{sec:regulators} defines Deligne--Beilinson cohomology and the general
279:regulator map, proves \textbf{\Cref{thm:borel}} (Borel's rank-and-covolume theorem tying
281:\textbf{\Cref{conj:beilinson}} (Beilinson's conjecture) as the general $L$-value
283:\item \Cref{sec:dilog} is the payoff: the dilogarithm five-term relation of Rung~II is
286:(\textbf{\Cref{thm:bwreg}}), whose well-definedness \emph{is} the vanishing of a cobracket
288:\item \Cref{sec:physics} tabulates the physical interpretation; \Cref{sec:discussion}
290:loop closure toward synthesis; \Cref{sec:formal} describes the accompanying Haskell and
296:\label{sec:dictionary}
352:\label{subsec:refine}
379:\label{sec:periods}
382:\label{subsec:master}
397:\cobr&\colon\Lie\to\Lambda^2\Lie, \label{eq:master1}\\
399:r_\alpha&\colon \Kthy_\bullet(X)\otimes\Qbb\to\HD^\bullet(X,\Qbb(n)). \label{eq:master2}
407:\label{subsec:perdatum}
410:\label{def:perdatum}
421:periods forms a $\Qbb$-algebra $\mathcal P$, the \emph{Kontsevich--Zagier period ring},
428:$\mathrm{comp}\colon H^k_{\dR}(X\setminus D/F)\otimes_F\Cbb\xrightarrow{\sim}
431:class in the Betti dual, and $\int_\Gamma\omega=\langle \mathrm{comp}(\omega),\Gamma\rangle$
438:\label{ex:kummer}
455:\label{subsec:mult}
462:\label{thm:mult}
482:Consequently the period ring $\mathcal P$ is closed under addition and multiplication,
508:The nontrivial content of \Cref{thm:mult} is not the formal bilinearity of an integral;
509:it is that the period ring $\mathcal P$ --- the \emph{image} of $\per$ --- is closed under
513:side (the ring $\mathcal P$) to be compared as \emph{ring} objects.
517:\label{cor:factor}
528:Immediate from \Cref{thm:mult}(ii).
532:\Cref{cor:factor} is the period-pairing counterpart of Rung~IV's discontinuity principle
534:$\cobr$ decomposes the amplitude on the \emph{motivic} side, \Cref{cor:factor} shows the
540:\label{ex:pizeta}
542:first. (a) $\pi=\int_{\{x^2+y^2\le1\}}dx\,dy$ is a period: $X=\mathbb A^2$, no poles, and
546:Both are elements of $\mathcal P$; both are (conjecturally) irrational realizations of
553:\label{sec:regulators}
562:\label{subsec:ktheory}
575:\label{subsec:deligne}
578:\label{def:deligne}
598:\label{subsec:regmap}
601:\label{def:regmap}
613:In the language of this rung, \Cref{def:regmap} is the concrete instance $\alpha=\per$ of
621:\label{subsec:borel}
624:\label{def:borel}
637:\label{thm:borel}
638:With notation as in \Cref{def:borel}, for each $m\ge2$:
657:Bloch--Wigner regulator worked out completely in \Cref{sec:dilog}.
661:\Cref{thm:borel} is the archimedean regulator's paradigmatic theorem, and it is the
672:\label{subsec:beilinson}
675:\label{def:beilreg}
681:the real-Deligne-cohomology-valued instance of \Cref{def:regmap}, generalizing the Borel
686:\label{conj:beilinson}
699:\Cref{conj:beilinson} is a precise conjecture (status \Slab\ as a mathematical statement),
701:(\Cref{thm:borel}) is the case $X=\operatorname{Spec}F$; Beilinson, Deligne, and others
705:conclusion drawn through \Cref{conj:beilinson} inherits status $\ge\Hlab$.
710:\label{sec:dilog}
720:\label{subsec:fiveterm}
723:\label{def:dilogs}
735:\label{prop:fiveterm}
744:\label{eq:bwfive}
762:relation. See Zagier's survey \cite{ZagierDilog2007} and \cite{ZagierBW1990}.
766:\label{subsec:blochgroup}
769:\label{def:blochgroup}
788:\label{rem:blochcoalg}
789:The map $\cobr_2$ of \Cref{def:blochgroup} is exactly the weight-$2$ cobracket of Rung~IV:
803:\label{subsec:bwreg}
806:\label{thm:bwreg}
815:\label{eq:bwreg}
825:By \Cref{rem:blochcoalg}, the weight-$2$ part of $\LG(F)$ is generated by classes $[x]$,
830:and by \Cref{prop:fiveterm}(b) it satisfies the five-term relation identically; hence
832:Suslin's theorem \cite{Suslin1990} provides the isomorphism
837:\Cref{thm:bwreg} is the library's showcase. The object being mapped,
849:\label{subsec:numbers}
854:\label{ex:catalan}
865:\label{ex:tetra}
875:(\Cref{thm:borel}) specialized to $m=2$ and $F=\Qbb(\sqrt{-3})$, this same number is (up to
883:\label{ex:pisq}
894:\label{subsec:square}
900:\begin{tikzcd}[column sep=large, row sep=large]
907:The top row is Suslin's identification (\Cref{thm:bwreg}); the right arrow is Rung~IV's
919:\label{sec:physics}
944:Period ring $\mathcal P$ & Reachable physical constants & The measurable output space & \Slab/\Hlab \\
960:\label{sec:discussion}
963:\label{subsec:limits}
967:\item \textbf{Not every analogy is a theory.} \Cref{thm:mult,thm:borel,thm:bwreg} are
971:cases (Borel, Dirichlet, some elliptic and modular cases), \Cref{conj:beilinson} is
980:Bloch--Wigner regulator of \Cref{thm:bwreg} is the tame, weight-$2$, mixed-Tate case only.
989:\label{subsec:novel}
996:number. To this KB's knowledge, no systematic comparison exists in the literature between
999:of \Cref{subsec:square} is a first step: it shows that on the weight-$2$ nose, the cut
1007:\label{subsec:open}
1012:\item Make precise the cut-versus-regulator adjunction of \Cref{subsec:novel}.
1014:\cite{KRS2026}, the exact weight-$3$ (and higher) analogues of the Bloch--Wigner regulator,
1019:\label{subsec:closure}
1023:\label{eq:composite}
1035:$\per$ (\Cref{thm:mult}) and its worked, number-emitting instance $r$ (\Cref{thm:bwreg}).
1039:\label{sec:formal}
1046:\label{subsec:haskell}
1051:witnessing the additivity/multiplicativity of \Cref{thm:mult} (the product datum realizes
1056:\Cref{ex:catalan};
1059:combination lies in its kernel (\Cref{rem:blochcoalg});
1060:\item the Borel rank function $d_m$ of \Cref{def:borel}.
1064:\label{subsec:lean}
1070:(\Cref{thm:mult}), the Borel rank formula (\Cref{thm:borel}(i)), and well-definedness of the
1071:Bloch--Wigner regulator (\Cref{thm:bwreg}). Statements provable from the elementary
1078:\label{sec:conclusion}
1084:cycle to produce a number, and \Cref{thm:mult} shows this pairing is a ring homomorphism
1086:$K$-theoretically; Borel's theorem (\Cref{thm:borel}) ties its output lattice to Dedekind
1087:zeta values, and Beilinson's conjecture (\Cref{conj:beilinson}) is the general $L$-value
1088:template. The showcase is the Bloch--Wigner regulator (\Cref{thm:bwreg}): the dilogarithm

codex
The source has the expected local package set and labels/citations are inline in the `.tex`; next I’m running a real LaTeX build so the review is based on compiler/log evidence, not only static inspection.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'mkdir -p /tmp/regulators-latex-review && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=/tmp/regulators-latex-review papers/latex/regulators-period-pairing.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 1844ms:
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/regulators-period-pairing.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarycalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryfit.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarybackgrounds.code.tex)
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mdframed/mdframed.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3packages/xparse/xparse.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3kernel/expl3.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)))
 (/usr/local/texlive/2026/texmf-dist/tex/latex/zref/zref-abspage.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/zref/zref-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/etexcmds/etexcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/auxhook/auxhook.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/needspace/needspace.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mdframed/md-frame-0.mdf))
(/private/tmp/regulators-latex-review/regulators-period-pairing.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
No file regulators-period-pairing.toc.
[2]

LaTeX Warning: Reference `sec:dictionary' on page 1 undefined on input line 270
.

[3]

LaTeX Warning: Reference `sec:periods' on page 1 undefined on input line 273.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 275.


LaTeX Warning: Reference `cor:factor' on page 1 undefined on input line 276.


LaTeX Warning: Reference `sec:regulators' on page 1 undefined on input line 278
.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 279.


LaTeX Warning: Reference `conj:beilinson' on page 1 undefined on input line 281
.


Overfull \hbox (3.05pt too wide) in paragraph at lines 278--283
[][] \OT1/cmr/m/n/12 de-fines Deligne--Beilinson co-ho-mol-ogy and the gen-eral
 reg-u-la-tor map, proves [] (Borel's

LaTeX Warning: Reference `sec:dilog' on page 1 undefined on input line 283.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 286.


LaTeX Warning: Reference `sec:physics' on page 1 undefined on input line 288.


LaTeX Warning: Reference `sec:discussion' on page 1 undefined on input line 288
.


LaTeX Warning: Reference `sec:formal' on page 1 undefined on input line 290.

 [4{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.en
c}]

Package longtable Warning: Column widths have changed
(longtable)                in table 2 on input line 374.

 [5]

LaTeX Warning: Reference `eq:master2' on page 6 undefined on input line 403.

[6] [7]

LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 508.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 528.


LaTeX Warning: Reference `cor:factor' on page 1 undefined on input line 532.


LaTeX Warning: Reference `cor:factor' on page 1 undefined on input line 534.

[8]

LaTeX Warning: Reference `def:regmap' on page 1 undefined on input line 613.

[9]

LaTeX Warning: Reference `def:borel' on page 1 undefined on input line 638.


LaTeX Warning: Reference `sec:dilog' on page 1 undefined on input line 657.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 661.


LaTeX Warning: Reference `def:regmap' on page 1 undefined on input line 681.

[10]

LaTeX Warning: Reference `conj:beilinson' on page 1 undefined on input line 699
.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 701.


LaTeX Warning: Reference `conj:beilinson' on page 1 undefined on input line 705
.

[11]

LaTeX Warning: Citation `ZagierDilog2007' on page 12 undefined on input line 76
2.


LaTeX Warning: Citation `ZagierBW1990' on page 12 undefined on input line 762.


LaTeX Warning: Reference `def:blochgroup' on page 1 undefined on input line 789
.

[12]

LaTeX Warning: Reference `eq:bwfive' on page 13 undefined on input line 820.


LaTeX Warning: Reference `rem:blochcoalg' on page 1 undefined on input line 825
.


LaTeX Warning: Reference `prop:fiveterm' on page 1 undefined on input line 830.



LaTeX Warning: Citation `Suslin1990' on page 13 undefined on input line 832.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 837.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 875.

[13]

LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 907.


Overfull \hbox (0.23431pt too wide) in alignment at lines 934--948
 [] [] [] [] 
[14]

Package longtable Warning: Column widths have changed
(longtable)                in table 3 on input line 948.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 967.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 967.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 967.


LaTeX Warning: Reference `conj:beilinson' on page 1 undefined on input line 971
.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 980.

[15]

LaTeX Warning: Reference `subsec:square' on page 1 undefined on input line 999.



LaTeX Warning: Reference `subsec:novel' on page 1 undefined on input line 1012.



LaTeX Warning: Citation `KRS2026' on page 16 undefined on input line 1014.

[16]

LaTeX Warning: Reference `eq:composite' on page 17 undefined on input line 1033
.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 1035.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 1035.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 1051.


LaTeX Warning: Reference `eq:bwfive' on page 17 undefined on input line 1055.


LaTeX Warning: Reference `ex:catalan' on page 1 undefined on input line 1056.


LaTeX Warning: Reference `rem:blochcoalg' on page 1 undefined on input line 105
9.


LaTeX Warning: Reference `def:borel' on page 1 undefined on input line 1060.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 1070.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 1070.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 1071.


LaTeX Warning: Reference `thm:mult' on page 1 undefined on input line 1084.


LaTeX Warning: Reference `thm:borel' on page 1 undefined on input line 1086.


LaTeX Warning: Reference `conj:beilinson' on page 1 undefined on input line 108
7.


LaTeX Warning: Reference `thm:bwreg' on page 1 undefined on input line 1088.

[17] [18]
Underfull \hbox (badness 10000) in paragraph at lines 1144--1146
[]\OT1/cmr/m/n/12 A. B. Gon-charov, ``Mul-ti-ple poly-log-a-rithms and mixed Ta
te mo-tives,''

Underfull \hbox (badness 1584) in paragraph at lines 1154--1156
[]\OT1/cmr/m/n/12 J. Neukirch, \OT1/cmr/m/it/12 Al-ge-braic Num-ber The-ory\OT1
/cmr/m/n/12 , Grundlehren der math-e-ma-tis-chen Wis-
[19]

Package longtable Warning: Table widths have changed. Rerun LaTeX.

(/private/tmp/regulators-latex-review/regulators-period-pairing.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `regulators-period-pairing.out' has change
d.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/cm-super/sfrm1200.pfb>
Output written on /private/tmp/regulators-latex-review/regulators-period-pairin
g.pdf (19 pages, 381699 bytes).
Transcript written on /private/tmp/regulators-latex-review/regulators-period-pa
iring.log.
Latexmk: Getting log file '/private/tmp/regulators-latex-review/regulators-period-pairing.log'
Latexmk: Examining '/private/tmp/regulators-latex-review/regulators-period-pairing.fls'
Latexmk: Examining '/private/tmp/regulators-latex-review/regulators-period-pairing.log'
Latexmk: Missing input file 'regulators-period-pairing.toc' message in .log file:
  No file regulators-period-pairing.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/regulators-latex-review/regulators-period-pairing.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/regulators-latex-review/regulators-period-pairing.aux
  /private/tmp/regulators-latex-review/regulators-period-pairing.out
  /private/tmp/regulators-latex-review/regulators-period-pairing.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/regulators-latex-review"  "papers/latex/regulators-period-pairing.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/regulators-period-pairing.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarycalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryfit.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarybackgrounds.code.tex)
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mdframed/mdframed.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3packages/xparse/xparse.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3kernel/expl3.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)))
 (/usr/local/texlive/2026/texmf-dist/tex/latex/zref/zref-abspage.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/zref/zref-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/etexcmds/etexcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/auxhook/auxhook.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/needspace/needspace.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mdframed/md-frame-0.mdf))
(/private/tmp/regulators-latex-review/regulators-period-pairing.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/regulators-latex-review/regulators-period-pairing.out)
(/private/tmp/regulators-latex-review/regulators-period-pairing.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/regulators-latex-review/regulators-period-pairing.toc [2])
[3] [4]
Overfull \hbox (1.59909pt too wide) in paragraph at lines 278--283
\OT1/cmr/bx/n/12 The-o-rem [][]4.4[][] \OT1/cmr/m/n/12 (Borel's rank-and-covolu
me the-o-rem ty-ing the reg-u-la-tor lat-tice to Dedekind
 [5{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.en
c}] [6] [7] [8] [9] [10] [11] [12] [13] [14]
Overfull \hbox (0.23431pt too wide) in alignment at lines 926--930
 [] [] [] [] 

Overfull \hbox (0.23431pt too wide) in alignment at lines 930--934
 [] [] [] [] 

Overfull \hbox (0.23431pt too wide) in alignment at lines 934--948
 [] [] [] [] 
[15] [16] [17] [18] [19]
Underfull \hbox (badness 10000) in paragraph at lines 1144--1146
[]\OT1/cmr/m/n/12 A. B. Gon-charov, ``Mul-ti-ple poly-log-a-rithms and mixed Ta
te mo-tives,''

Underfull \hbox (badness 1584) in paragraph at lines 1154--1156
[]\OT1/cmr/m/n/12 J. Neukirch, \OT1/cmr/m/it/12 Al-ge-braic Num-ber The-ory\OT1
/cmr/m/n/12 , Grundlehren der math-e-ma-tis-chen Wis-
[20] (/private/tmp/regulators-latex-review/regulators-period-pairing.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/cm-super/sfrm1200.pfb>
Output written on /private/tmp/regulators-latex-review/regulators-period-pairin
g.pdf (20 pages, 390635 bytes).
Transcript written on /private/tmp/regulators-latex-review/regulators-period-pa
iring.log.
Latexmk: Getting log file '/private/tmp/regulators-latex-review/regulators-period-pairing.log'
Latexmk: Examining '/private/tmp/regulators-latex-review/regulators-period-pairing.fls'
Latexmk: Examining '/private/tmp/regulators-latex-review/regulators-period-pairing.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/regulators-latex-review/regulators-period-pairing.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/regulators-latex-review/regulators-period-pairing.aux
  /private/tmp/regulators-latex-review/regulators-period-pairing.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/regulators-latex-review"  "papers/latex/regulators-period-pairing.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/regulators-period-pairing.tex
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
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarycalc.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibraryfit.code.tex)
(/usr/local/texlive/2026/texmf-dist/tex/generic/pgf/frontendlayer/tikz/librarie
s/tikzlibrarybackgrounds.code.tex)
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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mdframed/mdframed.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3packages/xparse/xparse.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3kernel/expl3.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)))
 (/usr/local/texlive/2026/texmf-dist/tex/latex/zref/zref-abspage.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/zref/zref-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/etexcmds/etexcmds.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/auxhook/auxhook.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/needspace/needspace.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/mdframed/md-frame-0.mdf))
(/private/tmp/regulators-latex-review/regulators-period-pairing.aux)
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/private/tmp/regulators-latex-review/regulators-period-pairing.out)
(/private/tmp/regulators-latex-review/regulators-period-pairing.out)
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [1{/usr/local/t
exlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(/private/tmp/regulators-latex-review/regulators-period-pairing.toc [2])
[3] [4]
Overfull \hbox (1.59909pt too wide) in paragraph at lines 278--283
\OT1/cmr/bx/n/12 The-o-rem [][]4.4[][] \OT1/cmr/m/n/12 (Borel's rank-and-covolu
me the-o-rem ty-ing the reg-u-la-tor lat-tice to Dedekind
 [5{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.en
c}] [6] [7] [8] [9] [10] [11] [12] [13] [14]
Overfull \hbox (0.23431pt too wide) in alignment at lines 926--930
 [] [] [] [] 

Overfull \hbox (0.23431pt too wide) in alignment at lines 930--934
 [] [] [] [] 

Overfull \hbox (0.23431pt too wide) in alignment at lines 934--948
 [] [] [] [] 
[15] [16] [17] [18] [19]
Underfull \hbox (badness 10000) in paragraph at lines 1144--1146
[]\OT1/cmr/m/n/12 A. B. Gon-charov, ``Mul-ti-ple poly-log-a-rithms and mixed Ta
te mo-tives,''

Underfull \hbox (badness 1584) in paragraph at lines 1154--1156
[]\OT1/cmr/m/n/12 J. Neukirch, \OT1/cmr/m/it/12 Al-ge-braic Num-ber The-ory\OT1
/cmr/m/n/12 , Grundlehren der math-e-ma-tis-chen Wis-
[20] (/private/tmp/regulators-latex-review/regulators-period-pairing.aux) )
(see the transcript file for additional information)</usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/amsfonts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/amsfonts/cm/cmss10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmss12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmssbx10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmti10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publ
ic/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public
/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/cm-super/sfrm1200.pfb>
Output written on /private/tmp/regulators-latex-review/regulators-period-pairin
g.pdf (20 pages, 390632 bytes).
Transcript written on /private/tmp/regulators-latex-review/regulators-period-pa
iring.log.
Latexmk: Getting log file '/private/tmp/regulators-latex-review/regulators-period-pairing.log'
Latexmk: Examining '/private/tmp/regulators-latex-review/regulators-period-pairing.fls'
Latexmk: Examining '/private/tmp/regulators-latex-review/regulators-period-pairing.log'
Latexmk: Log file says output to '/private/tmp/regulators-latex-review/regulators-period-pairing.pdf'
Latexmk: All targets (/private/tmp/regulators-latex-review/regulators-period-pairing.pdf) are up-to-date


codex
The build completes with `pdflatex` and all references/citations resolve after reruns. I’m now extracting the remaining log warnings and matching them to the exact source ranges.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/regulators-period-pairing.tex | sed -n '260,305p;918,952p;1136,1160p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   260	\noindent\textbf{Rule of composition (status monotonicity).} If two representation
   261	entries or theorems compose, the status of the composite is the minimum under the order
   262	$\Slab<\Hlab<\Plab$. A \Plab-labelled step cannot be upgraded to \Slab{} merely by
   263	composing it with otherwise-rigorous results.
   264	\end{statusbox}
   265	
   266	\subsection{Summary of results}
   267	\label{subsec:summary}
   268	
   269	\begin{itemize}[leftmargin=1.4em]
   270	\item \Cref{sec:dictionary} reproduces the master Math$\to$Physics dictionary of the
   271	series verbatim, together with the regulator-specific refinement of it, each entry
   272	carrying its S/H/P label.
   273	\item \Cref{sec:periods} formalizes the period datum $\Pi=(X,D,\omega,\Gamma)$ and the
   274	period map, identifies periods as matrix entries of the comparison isomorphism, and
   275	proves \textbf{\Cref{thm:mult}} (multiplicativity and additivity of the period pairing),
   276	with \textbf{\Cref{cor:factor}} showing periods respect factorized amplitudes. This is
   277	the rigorous backbone licensing the master formula $\Am=\per(\Amm)$.
   278	\item \Cref{sec:regulators} defines Deligne--Beilinson cohomology and the general
   279	regulator map, proves \textbf{\Cref{thm:borel}} (Borel's rank-and-covolume theorem tying
   280	the regulator lattice to Dedekind $\zeta$-values), and states
   281	\textbf{\Cref{conj:beilinson}} (Beilinson's conjecture) as the general $L$-value
   282	template.
   283	\item \Cref{sec:dilog} is the payoff: the dilogarithm five-term relation of Rung~II is
   284	carried all the way to the \textbf{Bloch--Wigner regulator}
   285	$r\colon \Kthy_3^{\mathrm{ind}}(F)\to\Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$
   286	(\textbf{\Cref{thm:bwreg}}), whose well-definedness \emph{is} the vanishing of a cobracket
   287	combination in $\LG(F)$. We compute concrete numbers.
   288	\item \Cref{sec:physics} tabulates the physical interpretation; \Cref{sec:discussion}
   289	collects limitations, open problems, the novel cut-versus-regulator comparison, and the
   290	loop closure toward synthesis; \Cref{sec:formal} describes the accompanying Haskell and
   291	Lean formalizations.
   292	\end{itemize}
   293	
   294	% =====================================================================
   295	\section{The Math \texorpdfstring{$\to$}{->} Physics Dictionary}
   296	\label{sec:dictionary}
   297	
   298	Every paper in the series reproduces, verbatim, the seed dictionary as its opening
   299	translation table; each rung then refines it in its own direction. We reproduce the seed
   300	table first, then the regulator-specific refinement.
   301	
   302	\subsection{The seed dictionary (reproduced verbatim)}
   303	
   304	\begin{center}
   305	\small
   918	\section{Physical Interpretation via the Dictionary}
   919	\label{sec:physics}
   920	
   921	We collect the physical readings, each with its S/H/P label, and add the decomposition
   922	semantics that this rung contributes to the series.
   923	
   924	\begin{center}
   925	\small
   926	\begin{longtable}{@{}L{0.27\textwidth} L{0.30\textwidth} L{0.27\textwidth} c@{}}
   927	\toprule
   928	\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
   929	\midrule
   930	\endfirsthead
   931	\toprule
   932	\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
   933	\midrule
   934	\endhead
   935	Period $\int_\Gamma\omega$ & Measured number from geometry & Value of a fully evaluated observable & \Slab \\
   936	Form $\omega$ (de Rham) & Integrand seen by calculation & The analytic ``what'' & \Slab \\
   937	Cycle $\Gamma$ (Betti) & Integration domain / history & The topological ``where'' & \Slab \\
   938	Comparison pairing & Two calculational routes agree & Same number, two computations & \Slab \\
   939	Regulator $r_\alpha$ & Measurement / numerical extraction & Evaluation of surviving primitives & \Slab/\Hlab \\
   940	Borel regulator & Archimedean measurement of $K$-class & Lattice covolume $\to$ $\zeta_F^*(1-m)$ & \Slab \\
   941	Bloch--Wigner $D$ & Weight-2 measured number & Regulator of a single cut-free primitive & \Slab \\
   942	Bloch group $\Bl(F)$ & Space of weight-2 primitives & $\ker(\text{cobracket})$: what does not split & \Slab \\
   943	Five-term relation & Consistency of measurement & Vanishing cobracket $=$ well-defined number & \Slab \\
   944	Period ring $\mathcal P$ & Reachable physical constants & The measurable output space & \Slab/\Hlab \\
   945	Beilinson conjecture & $L$-value $=$ regulator determinant & Arithmetic $\leftrightarrow$ analytic bridge & \Hlab\ (gen.) \\
   946	Regulator output $\in F^\times$ & New measured scale & Re-entry into Rung~I (loop closure) & \Slab/\Hlab \\
   947	\bottomrule
   948	\end{longtable}
   949	\end{center}
   950	
   951	\noindent
   952	The last line is this rung's specific contribution to the series' thesis. The regulator's
  1136	
  1137	\bibitem{DG2005} P.~Deligne, A.~B.~Goncharov, ``Groupes fondamentaux motiviques de Tate
  1138	mixte,'' \emph{Ann.\ Sci.\ \'Ecole Norm.\ Sup.} \textbf{38} (2005), 1--56;
  1139	arXiv:math/0302267.
  1140	
  1141	\bibitem{BlochKriz1994} S.~Bloch, I.~Kriz, ``Mixed Tate Motives,'' \emph{Ann.\ of Math.}
  1142	\textbf{140} (1994), 557--605.
  1143	
  1144	\bibitem{GonMTM2001} A.~B.~Goncharov, ``Multiple polylogarithms and mixed Tate motives,''
  1145	arXiv:math/0103059 (2001).
  1146	
  1147	\bibitem{BrownCosmic2017} F.~Brown, ``Feynman amplitudes, coaction principle, and cosmic
  1148	Galois group,'' \emph{Commun.\ Number Theory Phys.} \textbf{11} (2017), 453--556;
  1149	arXiv:1512.06409.
  1150	
  1151	\bibitem{Besser2000} A.~Besser, ``Syntomic regulators and $p$-adic integration I:
  1152	rigid syntomic regulators,'' \emph{Israel J.\ Math.} \textbf{120} (2000), 291--334.
  1153	
  1154	\bibitem{Neukirch1999} J.~Neukirch, \emph{Algebraic Number Theory}, Grundlehren der
  1155	mathematischen Wissenschaften \textbf{322}, Springer, 1999.
  1156	
  1157	\bibitem{KRS2026} A.~Kupers, D.~Rudenko, I.~Sierra, ``The Goncharov Lie coalgebra of a
  1158	field,'' arXiv:2606.23863 (2026).
  1159	
  1160	\end{thebibliography}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\(label|bibitem)\\{|\\\\(Cref|cref|ref|eqref|cite)\\{' papers/latex/regulators-period-pairing.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
156:\label{sec:intro}
159:\label{subsec:ladder}
203:\label{subsec:emergent}
207:\label{eq:masterV}
233:\label{subsec:status}
267:\label{subsec:summary}
270:\item \Cref{sec:dictionary} reproduces the master Math$\to$Physics dictionary of the
273:\item \Cref{sec:periods} formalizes the period datum $\Pi=(X,D,\omega,\Gamma)$ and the
275:proves \textbf{\Cref{thm:mult}} (multiplicativity and additivity of the period pairing),
276:with \textbf{\Cref{cor:factor}} showing periods respect factorized amplitudes. This is
278:\item \Cref{sec:regulators} defines Deligne--Beilinson cohomology and the general
279:regulator map, proves \textbf{\Cref{thm:borel}} (Borel's rank-and-covolume theorem tying
281:\textbf{\Cref{conj:beilinson}} (Beilinson's conjecture) as the general $L$-value
283:\item \Cref{sec:dilog} is the payoff: the dilogarithm five-term relation of Rung~II is
286:(\textbf{\Cref{thm:bwreg}}), whose well-definedness \emph{is} the vanishing of a cobracket
288:\item \Cref{sec:physics} tabulates the physical interpretation; \Cref{sec:discussion}
290:loop closure toward synthesis; \Cref{sec:formal} describes the accompanying Haskell and
296:\label{sec:dictionary}
352:\label{subsec:refine}
379:\label{sec:periods}
382:\label{subsec:master}
397:\cobr&\colon\Lie\to\Lambda^2\Lie, \label{eq:master1}\\
399:r_\alpha&\colon \Kthy_\bullet(X)\otimes\Qbb\to\HD^\bullet(X,\Qbb(n)). \label{eq:master2}
403:$\Lie\otimes\Lie$. This paper is about the second line \eqref{eq:master2}: the two arrows
407:\label{subsec:perdatum}
410:\label{def:perdatum}
438:\label{ex:kummer}
455:\label{subsec:mult}
462:\label{thm:mult}
508:The nontrivial content of \Cref{thm:mult} is not the formal bilinearity of an integral;
517:\label{cor:factor}
528:Immediate from \Cref{thm:mult}(ii).
532:\Cref{cor:factor} is the period-pairing counterpart of Rung~IV's discontinuity principle
534:$\cobr$ decomposes the amplitude on the \emph{motivic} side, \Cref{cor:factor} shows the
540:\label{ex:pizeta}
553:\label{sec:regulators}
562:\label{subsec:ktheory}
575:\label{subsec:deligne}
578:\label{def:deligne}
598:\label{subsec:regmap}
601:\label{def:regmap}
613:In the language of this rung, \Cref{def:regmap} is the concrete instance $\alpha=\per$ of
621:\label{subsec:borel}
624:\label{def:borel}
637:\label{thm:borel}
638:With notation as in \Cref{def:borel}, for each $m\ge2$:
657:Bloch--Wigner regulator worked out completely in \Cref{sec:dilog}.
661:\Cref{thm:borel} is the archimedean regulator's paradigmatic theorem, and it is the
672:\label{subsec:beilinson}
675:\label{def:beilreg}
681:the real-Deligne-cohomology-valued instance of \Cref{def:regmap}, generalizing the Borel
686:\label{conj:beilinson}
699:\Cref{conj:beilinson} is a precise conjecture (status \Slab\ as a mathematical statement),
701:(\Cref{thm:borel}) is the case $X=\operatorname{Spec}F$; Beilinson, Deligne, and others
705:conclusion drawn through \Cref{conj:beilinson} inherits status $\ge\Hlab$.
710:\label{sec:dilog}
720:\label{subsec:fiveterm}
723:\label{def:dilogs}
735:\label{prop:fiveterm}
744:\label{eq:bwfive}
762:relation. See Zagier's survey \cite{ZagierDilog2007} and \cite{ZagierBW1990}.
766:\label{subsec:blochgroup}
769:\label{def:blochgroup}
788:\label{rem:blochcoalg}
789:The map $\cobr_2$ of \Cref{def:blochgroup} is exactly the weight-$2$ cobracket of Rung~IV:
803:\label{subsec:bwreg}
806:\label{thm:bwreg}
815:\label{eq:bwreg}
820:\eqref{eq:bwfive}; i.e.\ to the vanishing, in $\LG(F)_2$, of the cobracket combination
825:By \Cref{rem:blochcoalg}, the weight-$2$ part of $\LG(F)$ is generated by classes $[x]$,
830:and by \Cref{prop:fiveterm}(b) it satisfies the five-term relation identically; hence
832:Suslin's theorem \cite{Suslin1990} provides the isomorphism
837:\Cref{thm:bwreg} is the library's showcase. The object being mapped,
849:\label{subsec:numbers}
854:\label{ex:catalan}
865:\label{ex:tetra}
875:(\Cref{thm:borel}) specialized to $m=2$ and $F=\Qbb(\sqrt{-3})$, this same number is (up to
883:\label{ex:pisq}
894:\label{subsec:square}
907:The top row is Suslin's identification (\Cref{thm:bwreg}); the right arrow is Rung~IV's
919:\label{sec:physics}
960:\label{sec:discussion}
963:\label{subsec:limits}
967:\item \textbf{Not every analogy is a theory.} \Cref{thm:mult,thm:borel,thm:bwreg} are
971:cases (Borel, Dirichlet, some elliptic and modular cases), \Cref{conj:beilinson} is
980:Bloch--Wigner regulator of \Cref{thm:bwreg} is the tame, weight-$2$, mixed-Tate case only.
989:\label{subsec:novel}
999:of \Cref{subsec:square} is a first step: it shows that on the weight-$2$ nose, the cut
1007:\label{subsec:open}
1012:\item Make precise the cut-versus-regulator adjunction of \Cref{subsec:novel}.
1014:\cite{KRS2026}, the exact weight-$3$ (and higher) analogues of the Bloch--Wigner regulator,
1019:\label{subsec:closure}
1023:\label{eq:composite}
1033:a loop. The synthesis rung recomposes \eqref{eq:composite} and tabulates the S/H/P
1035:$\per$ (\Cref{thm:mult}) and its worked, number-emitting instance $r$ (\Cref{thm:bwreg}).
1039:\label{sec:formal}
1046:\label{subsec:haskell}
1051:witnessing the additivity/multiplicativity of \Cref{thm:mult} (the product datum realizes
1055:five-term relation \eqref{eq:bwfive} and the identity $D(i)=G$ (Catalan) of
1056:\Cref{ex:catalan};
1059:combination lies in its kernel (\Cref{rem:blochcoalg});
1060:\item the Borel rank function $d_m$ of \Cref{def:borel}.
1064:\label{subsec:lean}
1070:(\Cref{thm:mult}), the Borel rank formula (\Cref{thm:borel}(i)), and well-definedness of the
1071:Bloch--Wigner regulator (\Cref{thm:bwreg}). Statements provable from the elementary
1078:\label{sec:conclusion}
1084:cycle to produce a number, and \Cref{thm:mult} shows this pairing is a ring homomorphism
1086:$K$-theoretically; Borel's theorem (\Cref{thm:borel}) ties its output lattice to Dedekind
1087:zeta values, and Beilinson's conjecture (\Cref{conj:beilinson}) is the general $L$-value
1088:template. The showcase is the Bloch--Wigner regulator (\Cref{thm:bwreg}): the dilogarithm
1099:\bibitem{KZ2001} M.~Kontsevich, D.~Zagier, ``Periods,'' in \emph{Mathematics Unlimited ---
1102:\bibitem{GonReg} A.~B.~Goncharov, ``Regulators,'' in \emph{Handbook of $K$-theory}, Vol.\
1105:\bibitem{Borel1977} A.~Borel, ``Cohomologie de $\mathrm{SL}_n$ et valeurs de fonctions
1109:\bibitem{Bloch2000} S.~Bloch, \emph{Higher Regulators, Algebraic $K$-Theory, and Zeta
1113:\bibitem{EV1988} H.~Esnault, E.~Viehweg, ``Deligne--Beilinson cohomology,'' in
1117:\bibitem{Nekovar1994} J.~Nekov\'a\v{r}, ``Beilinson's conjectures,'' in \emph{Motives}
1121:\bibitem{Beilinson1985} A.~A.~Beilinson, ``Higher regulators and values of $L$-functions,''
1124:\bibitem{ZagierK1991} D.~Zagier, ``Polylogarithms, Dedekind zeta functions, and the
1128:\bibitem{ZagierBW1990} D.~Zagier, ``The Bloch--Wigner--Ramakrishnan polylogarithm
1131:\bibitem{ZagierDilog2007} D.~Zagier, ``The Dilogarithm Function,'' in \emph{Frontiers in
1134:\bibitem{Suslin1990} A.~A.~Suslin, ``$K_3$ of a field, and the Bloch group,'' \emph{Proc.\
1137:\bibitem{DG2005} P.~Deligne, A.~B.~Goncharov, ``Groupes fondamentaux motiviques de Tate
1141:\bibitem{BlochKriz1994} S.~Bloch, I.~Kriz, ``Mixed Tate Motives,'' \emph{Ann.\ of Math.}
1144:\bibitem{GonMTM2001} A.~B.~Goncharov, ``Multiple polylogarithms and mixed Tate motives,''
1147:\bibitem{BrownCosmic2017} F.~Brown, ``Feynman amplitudes, coaction principle, and cosmic
1151:\bibitem{Besser2000} A.~Besser, ``Syntomic regulators and $p$-adic integration I:
1154:\bibitem{Neukirch1999} J.~Neukirch, \emph{Algebraic Number Theory}, Grundlehren der
1157:\bibitem{KRS2026} A.~Kupers, D.~Rudenko, I.~Sierra, ``The Goncharov Lie coalgebra of a

exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|Undefined control sequence|LaTeX Warning|Package .* Warning|Overfull|Underfull|undefined|Citation .* undefined|Reference .* undefined|Missing|Runaway|Emergency stop|multiply defined)" /tmp/regulators-latex-review/regulators-period-pairing.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
672:Package everypage Warning: Functionality similar to this package has recently
678:Package everypage Warning: You appear to be running a version of LaTeX
988:Overfull \hbox (1.59909pt too wide) in paragraph at lines 278--283
998:Overfull \hbox (0.23431pt too wide) in alignment at lines 926--930
1003:Overfull \hbox (0.23431pt too wide) in alignment at lines 930--934
1008:Overfull \hbox (0.23431pt too wide) in alignment at lines 934--948
1013:Underfull \hbox (badness 10000) in paragraph at lines 1144--1146
1019:Underfull \hbox (badness 1584) in paragraph at lines 1154--1156

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '660,690p;980,1025p' /tmp/regulators-latex-review/regulators-period-pairing.log" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
\Gm@odd@mp=\dimen286
\Gm@even@mp=\dimen287
\Gm@layoutwidth=\dimen288
\Gm@layoutheight=\dimen289
\Gm@layouthoffset=\dimen290
\Gm@layoutvoffset=\dimen291
\Gm@dimlist=\toks41
)
(/usr/local/texlive/2026/texmf-dist/tex/latex/everypage/everypage.sty
Package: everypage 2020/10/17 R2.0b Hooks to run on every page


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

) (/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty
Package: booktabs 2020/01/12 v1.61803398 Publication quality tables
\heavyrulewidth=\dimen292
\lightrulewidth=\dimen293
\cmidrulewidth=\dimen294
[3]
Package mdframed Info: mdframed detected package amsthm 
 changed the theorem header of amsthm
(mdframed)              on input line 241.
Package mdframed Info: mdframed detected package amsthm 
 changed the theorem header of amsthm
(mdframed)              on input line 260.
 [4]
Overfull \hbox (1.59909pt too wide) in paragraph at lines 278--283
\OT1/cmr/bx/n/12 The-o-rem [][]4.4[][] \OT1/cmr/m/n/12 (Borel's rank-and-covolu
me the-o-rem ty-ing the reg-u-la-tor lat-tice to Dedekind
 []


ignored: Infinite glue shrinkage found in box being split [5{/usr/local/texlive/2026/tex
mf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}]
ignored: Infinite glue shrinkage foun
d in box being split [6] [7] [8] [9] [10] [11] [12] [13] [14]
Overfull \hbox (0.23431pt too wide) in alignment at lines 926--930
 [] [] [] [] 
 []


Overfull \hbox (0.23431pt too wide) in alignment at lines 930--934
 [] [] [] [] 
 []


Overfull \hbox (0.23431pt too wide) in alignment at lines 934--948
 [] [] [] [] 
 []

[15] [16] [17] [18] [19]
Underfull \hbox (badness 10000) in paragraph at lines 1144--1146
[]\OT1/cmr/m/n/12 A. B. Gon-charov, ``Mul-ti-ple poly-log-a-rithms and mixed Ta
te mo-tives,''
 []


Underfull \hbox (badness 1584) in paragraph at lines 1154--1156
[]\OT1/cmr/m/n/12 J. Neukirch, \OT1/cmr/m/it/12 Al-ge-braic Num-ber The-ory\OT1
/cmr/m/n/12 , Grundlehren der math-e-ma-tis-chen Wis-
 []

[20] (/private/tmp/regulators-latex-review/regulators-period-pairing.aux)
 ***********

codex
The final log is clean on undefined commands, missing packages, refs, and cites. The remaining items are formatting warnings plus one notation inconsistency I’m checking in the regulator display.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/regulators-period-pairing.tex | sed -n '780,822p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   780	\end{equation}
   781	where the five-term relations are the elements
   782	$[x]-[y]+[\tfrac{y}{x}]-[\tfrac{1-x^{-1}}{1-y^{-1}}]+[\tfrac{1-x}{1-y}]$ (Suslin's
   783	normalization). Equivalently, $\Bl(F)=\Zbb[F^\flat]/\langle\text{five-term}\rangle$
   784	intersected with $\ker\cobr_2$.
   785	\end{definition}
   786	
   787	\begin{remark}[The Bloch group is the weight-2 piece of $\LG(F)$, status \Slab]
   788	\label{rem:blochcoalg}
   789	The map $\cobr_2$ of \Cref{def:blochgroup} is exactly the weight-$2$ cobracket of Rung~IV:
   790	for the motivic dilogarithm class $\Li_2^{\mathfrak m}(x)$ one has
   791	$\cobr\,\Li_2^{\mathfrak m}(x)=(1-x)\wedge x\in\Lambda^2\big(F^\times\otimes\Qbb\big)$, since
   792	the reduced coproduct is
   793	$\coA'\Li_2^{\mathfrak m}(x)=-\Li_1^{\mathfrak m}(x)\otimes\log^{\mathfrak m}(x)
   794	=\log^{\mathfrak m}(1-x)\otimes\log^{\mathfrak m}(x)$ (using $\Li_1(x)=-\log(1-x)$), whose
   795	antisymmetrization is $\log(1-x)\wedge\log(x)=(1-x)\wedge x$. Thus the kernel
   796	$\Bl_2(F)$ is the subgroup of $\Zbb[F^\flat]$ on which the weight-$2$ cobracket vanishes,
   797	and $\Bl(F)\otimes\Qbb$ is, up to identification, the weight-$2$ part $\LG(F)_2$ of the
   798	Goncharov Lie coalgebra. \emph{The five-term relation is not an accident of $\Li_2$; it is
   799	the defining relation of $\LG(F)_2$.}
   800	\end{remark}
   801	
   802	\subsection{The Bloch--Wigner regulator}
   803	\label{subsec:bwreg}
   804	
   805	\begin{theorem}[The Bloch--Wigner regulator on $\Kthy_3^{\mathrm{ind}}(F)$, status \Slab]
   806	\label{thm:bwreg}
   807	Let $F\subset\Cbb$ be a field. The Bloch--Wigner function induces a well-defined group
   808	homomorphism
   809	\begin{equation}
   810	D_*\colon \Bl(F)\longrightarrow\Rbb,\qquad \textstyle\sum_j n_j[x_j]\longmapsto \sum_j n_j\,D(x_j),
   811	\end{equation}
   812	and, composed with Suslin's isomorphism $\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb\cong
   813	\Bl(F)\otimes\Qbb$, yields the \emph{Bloch--Wigner regulator}
   814	\begin{equation}
   815	\label{eq:bwreg}
   816	r\colon \Kthy_3^{\mathrm{ind}}(F)\xrightarrow{\ \sim\ }\Bl(F)\otimes\Qbb
   817	\xrightarrow{\ D_*\ }\Rbb.
   818	\end{equation}
   819	Its well-definedness is equivalent to $D$ satisfying the five-term relation
   820	\eqref{eq:bwfive}; i.e.\ to the vanishing, in $\LG(F)_2$, of the cobracket combination
   821	$\sum(-1)^iD([\widehat{z_i}])$.
   822	\end{theorem}

exec
/usr/local/bin/zsh -lc "rg -n '\\\\Kthy_3\\"'^'"\\{\\\\mathrm\\{ind\\}\\}|Suslin|\\\\Bl\\(F\\)\\\\otimes|\\\\xrightarrow\\{\\\\ D_\\*' papers/latex/regulators-period-pairing.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "rg -n '\\\\mathbb A|\\\\mathcal P|\\\\operatorname\\{|\\\\mathrm\\{Spec\\}|\\\\mathrm\\{PGL\\}|\\\\text\\{observable\\}|observable =|\\\\per\\(' papers/latex/regulators-period-pairing.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
149:This is Part V, the final constructive rung, of the modular library \emph{Mathematics $\leftrightarrow$ Physical Representation}, whose governing thesis is that a Goncharov-style Lie coalgebra is a \emph{bookkeeping system} for how physical observables decompose into irreducible informational constituents, and that a physical number is the \emph{realization} of a pre-numerical motivic object along the pipeline $\text{observable}=\per(\text{motive})$. Rungs I--IV built, in turn, the disciplined domain of observable ratios ($F^\times$), the transcendental functions valued on it ($\Li_n$, iterated integrals), the pre-numerical object behind those functions (the motive), and the coalgebraic decomposition law that anatomizes it (the coproduct $\coA$ and cobracket $\cobr$ on the Goncharov Lie coalgebra $\LG(F)$). What has been missing is the arrow that actually \emph{evaluates} the structure: the map that turns a motivic object into the single real number an experimentalist could compare to data. This paper supplies it. We formalize the \emph{period datum} $\Pi=(X,D,\omega,\Gamma)$ and the \emph{period pairing} $\per(\Pi)=\int_\Gamma\omega$, and we introduce the \emph{regulator map} $r_\alpha\colon \Kthy_\bullet(X)\otimes\Qbb\to \HD^\bullet(X,\Qbb(n))$ from algebraic $K$-theory to Deligne--Beilinson cohomology. We prove (T1) multiplicativity and additivity of the period pairing, licensing $\Am=\per(\Amm)$ as a ring homomorphism compatible with amplitude factorization; (T2) Borel's rank-and-covolume theorem tying the regulator lattice to Dedekind $\zeta$-values; and we state (T3) Beilinson's conjecture as the general $L$-value template. The centrepiece is a fully worked derivation, carried the whole way from the dilogarithm five-term relation of Rung II, of the \emph{Bloch--Wigner regulator} $r\colon \Kthy_3^{\mathrm{ind}}(F)\to \Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$: we show its very well-definedness \emph{is} the vanishing, in $\LG(F)$, of the cobracket combination $\sum(-1)^i D([\cdots])$, and we exhibit the concrete number the machine outputs ($D(i)$ equals Catalan's constant; $D(e^{i\pi/3})$ is the volume of the regular ideal tetrahedron). Throughout we retain the S/H/P epistemic-status discipline of the series, name the emergent property added by this rung --- the passage from motive to measurable real number --- and show how the regulator's output re-enters Rung~I's domain $F^\times$, closing the ladder into a loop. A compiling Haskell formalization and a Lean sketch of the period/regulator/Bloch-group types accompany the theory.
188:\textbf{V} & \textbf{regulators, period pairing} $\per(\Pi)=\int_\Gamma\omega$ & \textbf{passage from motive to measurable number} \\
189:Synth.\ & recomposition $\text{observable}=\per(\text{motive})$ & measurement as closure of the ladder \\
209:\per(\Pi)=\int_\Gamma\omega,\qquad
277:the rigorous backbone licensing the master formula $\Am=\per(\Amm)$.
339:observable = realization(motivic information)\\
390:$\per(\Amm)=\Am$ its numerical realization. $\LG(F)=\bigoplus_{n\ge1}\LG(F)_n$ is the
395:\Am &= \per(\Amm), &
398:\per(\Pi) &= \int_\Gamma\omega, & \Pi&=(X,D,\omega,\Gamma), &
417:\per(\Pi)=\int_\Gamma\omega\in\Cbb.
421:periods forms a $\Qbb$-algebra $\mathcal P$, the \emph{Kontsevich--Zagier period ring},
427:The number $\per(\Pi)$ is exactly a matrix entry of the comparison isomorphism
442:\per(\Pi)=\int_1^x\frac{dt}{t}=\log x.
458:homomorphism --- i.e.\ that licenses the master formula $\Am=\per(\Amm)$ to interact
471:$\per(\Pi_1\sqcup\Pi_2)=\per(\Pi_1)+\per(\Pi_2)$.
479:\per(\Pi_1\otimes\Pi_2)=\per(\Pi_1)\cdot\per(\Pi_2).
482:Consequently the period ring $\mathcal P$ is closed under addition and multiplication,
509:it is that the period ring $\mathcal P$ --- the \emph{image} of $\per$ --- is closed under
513:side (the ring $\mathcal P$) to be compared as \emph{ring} objects.
521:$\Am=\per(\Amm)$ compatibly with the factorization:
523:\per(\Amm_1\otimes\Amm_2)=\per(\Amm_1)\per(\Amm_2)=\Am_1\Am_2=\Am.
536:$\Am=\per(\Amm)$ is consistent with amplitude factorization at any kinematic channel where
542:first. (a) $\pi=\int_{\{x^2+y^2\le1\}}dx\,dy$ is a period: $X=\mathbb A^2$, no poles, and
546:Both are elements of $\mathcal P$; both are (conjecturally) irrational realizations of
566:motivic cohomology $H^{2n-m}_{\mathcal M}(X,\Qbb(n))$. For $X=\operatorname{Spec}F$ with $F$
682:regulator (the case $X=\operatorname{Spec}F$).
701:(\Cref{thm:borel}) is the case $X=\operatorname{Spec}F$; Beilinson, Deligne, and others
760:$\mathrm{PGL}_2$-invariance of $D\circ(\text{cross-ratio})$. Wojtkowiak's theorem shows every
944:Period ring $\mathcal P$ & Reachable physical constants & The measurable output space & \Slab/\Hlab \\
1026:\per,\ \text{regulator}\ \xrightarrow{\text{V}}\ \text{observable},
1028:reproduces the master formula $\text{observable}=\per(\text{motive})$, with each rung
1083:crank. The period pairing $\per(\Pi)=\int_\Gamma\omega$ pairs de Rham form against Betti

 succeeded in 0ms:
149:This is Part V, the final constructive rung, of the modular library \emph{Mathematics $\leftrightarrow$ Physical Representation}, whose governing thesis is that a Goncharov-style Lie coalgebra is a \emph{bookkeeping system} for how physical observables decompose into irreducible informational constituents, and that a physical number is the \emph{realization} of a pre-numerical motivic object along the pipeline $\text{observable}=\per(\text{motive})$. Rungs I--IV built, in turn, the disciplined domain of observable ratios ($F^\times$), the transcendental functions valued on it ($\Li_n$, iterated integrals), the pre-numerical object behind those functions (the motive), and the coalgebraic decomposition law that anatomizes it (the coproduct $\coA$ and cobracket $\cobr$ on the Goncharov Lie coalgebra $\LG(F)$). What has been missing is the arrow that actually \emph{evaluates} the structure: the map that turns a motivic object into the single real number an experimentalist could compare to data. This paper supplies it. We formalize the \emph{period datum} $\Pi=(X,D,\omega,\Gamma)$ and the \emph{period pairing} $\per(\Pi)=\int_\Gamma\omega$, and we introduce the \emph{regulator map} $r_\alpha\colon \Kthy_\bullet(X)\otimes\Qbb\to \HD^\bullet(X,\Qbb(n))$ from algebraic $K$-theory to Deligne--Beilinson cohomology. We prove (T1) multiplicativity and additivity of the period pairing, licensing $\Am=\per(\Amm)$ as a ring homomorphism compatible with amplitude factorization; (T2) Borel's rank-and-covolume theorem tying the regulator lattice to Dedekind $\zeta$-values; and we state (T3) Beilinson's conjecture as the general $L$-value template. The centrepiece is a fully worked derivation, carried the whole way from the dilogarithm five-term relation of Rung II, of the \emph{Bloch--Wigner regulator} $r\colon \Kthy_3^{\mathrm{ind}}(F)\to \Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$: we show its very well-definedness \emph{is} the vanishing, in $\LG(F)$, of the cobracket combination $\sum(-1)^i D([\cdots])$, and we exhibit the concrete number the machine outputs ($D(i)$ equals Catalan's constant; $D(e^{i\pi/3})$ is the volume of the regular ideal tetrahedron). Throughout we retain the S/H/P epistemic-status discipline of the series, name the emergent property added by this rung --- the passage from motive to measurable real number --- and show how the regulator's output re-enters Rung~I's domain $F^\times$, closing the ladder into a loop. A compiling Haskell formalization and a Lean sketch of the period/regulator/Bloch-group types accompany the theory.
285:$r\colon \Kthy_3^{\mathrm{ind}}(F)\to\Bl(F)\otimes\Qbb\xrightarrow{D}\Rbb$
782:$[x]-[y]+[\tfrac{y}{x}]-[\tfrac{1-x^{-1}}{1-y^{-1}}]+[\tfrac{1-x}{1-y}]$ (Suslin's
797:and $\Bl(F)\otimes\Qbb$ is, up to identification, the weight-$2$ part $\LG(F)_2$ of the
805:\begin{theorem}[The Bloch--Wigner regulator on $\Kthy_3^{\mathrm{ind}}(F)$, status \Slab]
812:and, composed with Suslin's isomorphism $\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb\cong
813:\Bl(F)\otimes\Qbb$, yields the \emph{Bloch--Wigner regulator}
816:r\colon \Kthy_3^{\mathrm{ind}}(F)\xrightarrow{\ \sim\ }\Bl(F)\otimes\Qbb
817:\xrightarrow{\ D_*\ }\Rbb.
832:Suslin's theorem \cite{Suslin1990} provides the isomorphism
833:$\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb\cong\Bl(F)\otimes\Qbb$; composing gives $r$.
838:$\Kthy_3^{\mathrm{ind}}(F)$ (equivalently the weight-$2$ part of $\LG(F)$), is
889:(where $\Kthy_3^{\mathrm{ind}}(\Qbb)\otimes\Qbb=0$). They mark exactly where ``motive $\to$
901:\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb \arrow[r,"\sim"] \arrow[d,"r"'] &
907:The top row is Suslin's identification (\Cref{thm:bwreg}); the right arrow is Rung~IV's
1072:scaffolding are proved; the deep theorems (Suslin's isomorphism, Borel's covolume) are
1134:\bibitem{Suslin1990} A.~A.~Suslin, ``$K_3$ of a field, and the Bloch group,'' \emph{Proc.\

codex
There is also a nonstandard `mdframed`/`center` interaction in the log: it does not stop compilation, but it is the kind of arXiv hygiene warning worth cleaning because it comes from framed boxes being split.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "rg -n \"Infinite glue|mdframed Info|statusbox|begin\\{center\\}|end\\{center\\}\" /tmp/regulators-latex-review/regulators-period-pairing.log papers/latex/regulators-period-pairing.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 110ms:
codex
The framed-box warning is localized to the first status box near lines 240-252; the rest of the findings are small width problems. I’m checking whether any real unresolved citation/reference remains before giving the verdict.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/regulators-period-pairing.tex | sed -n '236,266p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   236	three epistemic-status labels, and we regard these labels as \emph{part of the
   237	formalism}, not as decoration. They are the series' core honesty device: a chain of
   238	translations is only as reliable as its weakest link.
   239	
   240	\begin{statusbox}
   241	\begin{center}
   242	\begin{tabular}{@{}c L{0.42\textwidth} L{0.40\textwidth}@{}}
   243	\toprule
   244	\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
   245	\midrule
   246	\Slab{} & standard use in mathematics or mathematical physics & the Borel regulator; the Bloch--Wigner function on $\Bl(F)$ \\
   247	\Hlab{} & strong heuristic representation-dictionary entry & regulator as ``measurement/numerical extraction'' \\
   248	\Plab{} & speculative philosophical ontology & physical reality as the realization layer of motivic information \\
   249	\bottomrule
   250	\end{tabular}
   251	\end{center}
   252	\end{statusbox}
   253	
   254	\noindent
   255	Composite labels \Slab/\Hlab{} and \Hlab/\Plab{} occur where an entry is standard as pure
   256	mathematics but heuristic or speculative in its \emph{physical} reading. We adopt the
   257	following rule verbatim.
   258	
   259	\begin{statusbox}
   260	\noindent\textbf{Rule of composition (status monotonicity).} If two representation
   261	entries or theorems compose, the status of the composite is the minimum under the order
   262	$\Slab<\Hlab<\Plab$. A \Plab-labelled step cannot be upgraded to \Slab{} merely by
   263	composing it with otherwise-rigorous results.
   264	\end{statusbox}
   265	
   266	\subsection{Summary of results}

exec
/usr/local/bin/zsh -lc 'tail -n 40 /tmp/regulators-latex-review/regulators-period-pairing.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
 26139 strings out of 467525
 503776 string characters out of 5418982
 917684 words of memory out of 5000000
 54470 multiletter control sequences out of 15000+600000
 648630 words of font info for 119 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 116i,17n,121p,2690b,1000s stack positions out of 10000i,1000n,20000p,200000b,200000s
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbx12.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmbxti10.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi12.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/lo
cal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/t
exlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmss10.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmss12.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmssbx10.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/20
26/texmf-dist/fonts/type1/public/amsfonts/cm/cmti10.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/amsfonts/cm/cmti12.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/amsfonts/cm/cmtt10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/cm/cmtt12.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb>
Output written on /private/tmp/regulators-latex-review/regulators-period-pairin
g.pdf (20 pages, 390632 bytes).
PDF statistics:
 569 PDF objects out of 1000 (max. 8388607)
 492 compressed objects within 5 object streams
 140 named destinations out of 1000 (max. 500000)
 285 words of extra memory for PDF output out of 10000 (max. 10000000)


exec
/usr/local/bin/zsh -lc "rg -n \"undefined references|Citation .*undefined|Reference .*undefined|Undefined control sequence|LaTeX Error|Package .* Error|Missing \\\\"'$ inserted|Label'"\\(s\\) may have changed|Rerun\" /tmp/regulators-latex-review/regulators-period-pairing.log" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
624:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)

codex
I built `papers/latex/regulators-period-pairing.tex` with `latexmk -pdf`; it produces a 20-page PDF. No undefined control sequences, missing packages, broken `\ref`/`\Cref`/`\cite`, or math-mode errors remain after reruns.

Findings:

- Lines 20 and 118: `everypage` emits legacy-package warnings on modern LaTeX. Prefer the kernel hook:
  ```tex
  % remove \usepackage{everypage}
  \AddToHook{shipout/background}{%
    \ifnum\value{page}=1
      ...
    \fi
  }
  ```
  Or use `everypage-1x` if you intentionally need old behavior.

- Lines 240-251: `center` inside `statusbox`/`mdframed` triggers `ignored: Infinite glue shrinkage found in box being split`. Replace `\begin{center}...\end{center}` with `\centering` inside the frame.

- Lines 278-283: overfull hbox `1.59909pt`. Shorten the Borel parenthetical, e.g. change “Borel's rank-and-covolume theorem tying...” to “Borel's rank/covolume theorem relating...”.

- Lines 926-948: the physical-interpretation `longtable` is slightly too wide, causing three `0.23431pt` overfull alignment warnings. Reduce widths, e.g. `L{0.26\textwidth} L{0.30\textwidth} L{0.26\textwidth} c`.

- Lines 812-817: notation inconsistency. Text says Suslin gives `\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb \cong \Bl(F)\otimes\Qbb`, but the displayed arrow omits `\otimes\Qbb` on the source. Change line 816 to:
  ```tex
  r\colon \Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb \xrightarrow{\ \sim\ } \Bl(F)\otimes\Qbb
  ```

- Lines 1144-1146 and 1154-1156: underfull bibliography paragraphs. Add `\raggedright` inside `thebibliography` or set a small `\emergencystretch`, e.g. before the bibliography:
  ```tex
  \emergencystretch=2em
  ```

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
150,658
I built `papers/latex/regulators-period-pairing.tex` with `latexmk -pdf`; it produces a 20-page PDF. No undefined control sequences, missing packages, broken `\ref`/`\Cref`/`\cite`, or math-mode errors remain after reruns.

Findings:

- Lines 20 and 118: `everypage` emits legacy-package warnings on modern LaTeX. Prefer the kernel hook:
  ```tex
  % remove \usepackage{everypage}
  \AddToHook{shipout/background}{%
    \ifnum\value{page}=1
      ...
    \fi
  }
  ```
  Or use `everypage-1x` if you intentionally need old behavior.

- Lines 240-251: `center` inside `statusbox`/`mdframed` triggers `ignored: Infinite glue shrinkage found in box being split`. Replace `\begin{center}...\end{center}` with `\centering` inside the frame.

- Lines 278-283: overfull hbox `1.59909pt`. Shorten the Borel parenthetical, e.g. change “Borel's rank-and-covolume theorem tying...” to “Borel's rank/covolume theorem relating...”.

- Lines 926-948: the physical-interpretation `longtable` is slightly too wide, causing three `0.23431pt` overfull alignment warnings. Reduce widths, e.g. `L{0.26\textwidth} L{0.30\textwidth} L{0.26\textwidth} c`.

- Lines 812-817: notation inconsistency. Text says Suslin gives `\Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb \cong \Bl(F)\otimes\Qbb`, but the displayed arrow omits `\otimes\Qbb` on the source. Change line 816 to:
  ```tex
  r\colon \Kthy_3^{\mathrm{ind}}(F)\otimes\Qbb \xrightarrow{\ \sim\ } \Bl(F)\otimes\Qbb
  ```

- Lines 1144-1146 and 1154-1156: underfull bibliography paragraphs. Add `\raggedright` inside `thebibliography` or set a small `\emergencystretch`, e.g. before the bibliography:
  ```tex
  \emergencystretch=2em
  ```

VERDICT: NEEDS_FIX
