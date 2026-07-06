---
reviewer: codex (gpt-5.5)
type: formatting
paper: synthesis
round: 2
date: 2026-07-06T01:45:31Z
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
session id: 019f351a-1d49-7cb1-9ea8-f5ad90bbdf15
--------
user
You are given a complete LaTeX paper on stdin. Review ONLY for LaTeX compile/formatting issues (undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, unbalanced braces/environments). Be concise, under ~40 lines. Do NOT read other files. End with exactly one line: VERDICT: PASS or VERDICT: NEEDS_FIX.

<stdin>
\documentclass[12pt]{article}

% ============================================================
%  Synthesis: Measurement as the Closure of the Ladder
%  Recomposing Parts I--V of the modular library
%  Mathematics <-> Physical Representation
%  arXiv category: math.NT
% ============================================================

% ---- Core math ----
\usepackage{amsmath,amssymb,amsthm}
\usepackage{mathtools}

% ---- Page layout ----
\usepackage[margin=1in]{geometry}
\emergencystretch=3em % absorb minor overfull boxes from long inline math
\hbadness=10000        % narrow table cells produce only cosmetic underfull boxes
\vbadness=10000

% ---- Diagrams ----
\usepackage{tikz}
\usepackage{tikz-cd}
\usetikzlibrary{arrows.meta,positioning,calc}

% ---- Graphics + colour ----
\usepackage{graphicx}
\usepackage{xcolor}

% ---- Tables ----
\usepackage{array}
\usepackage{longtable}
\usepackage{booktabs}
\usepackage{ragged2e}
\usepackage{enumitem}
\newcolumntype{L}[1]{>{\RaggedRight\arraybackslash}p{#1}}

% ---- References (hyperref then cleveref, cleveref last) ----
\usepackage{hyperref}
\hypersetup{
  colorlinks=true,
  linkcolor=blue!55!black,
  citecolor=green!45!black,
  urlcolor=blue!60!black,
  bookmarksnumbered=true,
  pdftitle={Measurement as the Closure of the Ladder},
  pdfauthor={Matthew Long}
}
\usepackage{cleveref}

% ---- Theorem environments ----
\newtheorem{theorem}{Theorem}[section]
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
\newtheorem{principle}[theorem]{Principle}

% ---- Operators ----
\DeclareMathOperator{\Real}{Real}
\DeclareMathOperator{\per}{per}
\DeclareMathOperator{\Mot}{Mot}
\DeclareMathOperator{\comp}{comp}
\DeclareMathOperator{\Ext}{Ext}
\DeclareMathOperator{\Homop}{Hom}
\DeclareMathOperator{\Autop}{Aut}
\DeclareMathOperator{\wt}{wt}
\DeclareMathOperator{\dep}{dep}
\DeclareMathOperator{\Disc}{Disc}
\DeclareMathOperator{\Prim}{Prim}
\DeclareMathOperator{\Conf}{Conf}
\DeclareMathOperator{\Li}{Li}
\DeclareMathOperator{\gr}{gr}
\DeclareMathOperator{\rank}{rank}
\DeclareMathOperator{\covol}{covol}
\DeclareMathOperator{\imag}{Im}
\DeclareMathOperator{\Kind}{K^{\mathrm{ind}}}

% ---- Shorthands ----
\newcommand{\F}{F}
\newcommand{\Q}{\mathbb{Q}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\R}{\mathbb{R}}
\newcommand{\C}{\mathbb{C}}
\newcommand{\PP}{\mathbb{P}}
\newcommand{\Gm}{\mathbb{G}_m}
\newcommand{\Fx}{F^{\times}}
\newcommand{\HH}{\mathcal{H}}
\newcommand{\Hbar}{\overline{\mathcal{H}}}
\newcommand{\LG}{\mathcal{L}_{G}}
\newcommand{\Lc}{\mathcal{L}}
\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
\newcommand{\Amp}{\mathcal{A}}
\newcommand{\Bl}{B}
\newcommand{\preBl}{B_{2}}
\newcommand{\Dbw}{D}
\newcommand{\MTM}{\mathrm{MTM}}
\newcommand{\cop}{\Delta}
\newcommand{\rcop}{\Delta'}
\newcommand{\cobr}{\delta}
\newcommand{\Mzn}{\mathcal{M}_{0,n}}
\newcommand{\Mzf}{\mathcal{M}_{0,4}}
\newcommand{\pimot}{\pi_1^{\mathrm{mot}}}
\newcommand{\Perring}{\mathcal{P}}
\newcommand{\Rog}{L}

% ---- S/H/P status tags (identical in text and math mode) ----
\newcommand{\Slab}{\ensuremath{\mathsf{S}}}
\newcommand{\Hlab}{\ensuremath{\mathsf{H}}}
\newcommand{\Plab}{\ensuremath{\mathsf{P}}}
\newcommand{\SHlab}{\ensuremath{\mathsf{S/H}}}
\newcommand{\HPlab}{\ensuremath{\mathsf{H/P}}}

% ---- GrokRxiv sidebar (page 1 only, native kernel hook) ----
\definecolor{grokgray}{RGB}{110,110,110}
\AddToHook{shipout/background}{%
  \ifnum\value{page}=1
    \begin{tikzpicture}[remember picture, overlay]
      \node[
        rotate=90,
        anchor=south,
        font=\Large\sffamily\bfseries\color{grokgray},
        inner sep=0pt
      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
      {GrokRxiv:2026.07.synthesis\quad
       [\,math.NT\,]\quad
       05 Jul 2026};
    \end{tikzpicture}
  \fi
}

\title{\bfseries Measurement as the Closure of the Ladder:\\
A Synthesis of the Modular Library\\
\emph{Mathematics $\leftrightarrow$ Physical Representation}}

\author{Matthew Long \\
\textit{The YonedaAI Collaboration} \\
\textit{YonedaAI Research Collective} \\
Chicago, IL \\
\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{05 July 2026}

\begin{document}
\maketitle

\begin{abstract}
This is the synthesis rung of a standalone modular library whose governing thesis is that
\emph{a Goncharov-style Lie coalgebra is a bookkeeping system for how physical observables
decompose into irreducible informational constituents}. The library is a ladder of five
standalone parts, each adding exactly one emergent structural property the level below cannot
express: Part~I disciplines a \emph{domain} of observable ratios (a field $\F$, its
multiplicative group $\Fx$, cross-ratios, the moduli spaces $\Mzn$); Part~II populates that
domain with weight-graded \emph{functions} (classical and multiple polylogarithms, iterated
integrals), yielding the slogan transcendental weight $=$ loop order; Part~III recognises the
transcendental constants of Part~II as \emph{periods} of a single pre-numerical
\emph{object}, the motive; Part~IV endows that object with a coproduct $\cop$ and cobracket
$\cobr$ --- the \emph{decomposition law} of observables, the Goncharov Lie coalgebra
$\LG(\F)$; and Part~V supplies the arrow that \emph{evaluates} the object to a measurable real
number, the period pairing $\per(\Pi)=\int_\Gamma\omega$ and the regulator. This paper
recomposes the five parts. We give a single unified framework in which all five rungs are
faces of one object --- the connected graded Hopf algebra $\HH(\F)$ of motivic periods, its
Lie coalgebra of indecomposables $\LG(\F)=\Hbar/\Hbar^2$, and its period realisation --- and
we prove a \emph{Closure Theorem}: every tame (mixed Tate) observable is the period pairing of
a motivic object whose coalgebraic anatomy terminates at primitives $P_1\cong\Fx\otimes\Q$
(Part~I's ratios) together with irreducible higher-weight constants, and the real number it
returns is \emph{itself} a new element of a Part~I domain, so the pipeline
$\mathrm{I}\to\mathrm{II}\to\mathrm{III}\to\mathrm{IV}\to\mathrm{V}\to\mathrm{I}$ closes into a
loop. The capstone emergent property, absent from every individual rung, is \textbf{measurement
as the closure of the ladder}: the regulator/period pairing of Part~V closes the loop opened by
the domain of observables of Part~I. We exhibit the five-term dilogarithm relation as the golden
thread that is simultaneously kinematic (I), functional (II), motivic (III), a cobracket kernel
(IV), and a regulator consistency condition (V); we harmonise and audit the library's three-tier
epistemic status system \Slab/\Hlab/\Plab; and we collect the library's limitations and open
problems. A compiling \textsc{Haskell} demonstration of the ladder composite and a self-contained
\textsc{Lean}~4 sketch accompany the paper.
\end{abstract}

\tableofcontents

% ==========================================================
\section{Introduction}
\label{sec:intro}

\subsection{The governing perspective}
\label{sec:perspective}

A physical observable --- a scattering amplitude, a Feynman period, an entropy, a special value
of an $L$-function --- is treated throughout this library as the \emph{numerical realisation} of
a deeper, pre-numerical, structured object. The question ``what is this observable made of?'' is
answered not by further computation but by a \emph{decomposition law}: a coproduct or cobracket
that exposes the observable's primitive, irreducible constituents (its cuts, discontinuities,
and factorisation channels). The organising sentence of the whole library, reproduced verbatim
in each of its parts, is:
\begin{quote}
A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a
\emph{bookkeeping system} for how physical quantities break apart into irreducible informational
constituents.
\end{quote}
The compressed slogans that recur across every part are
\[
\text{observable}=\Real(\text{motivic information}),\quad
\text{coalgebra}=\text{grammar of decomposition},
\]
``physics observes numerical shadows of deeper motivic structures,'' and its strongest
(and most speculative) form, ``physical reality is the realisation layer of structured
mathematical information.''

\subsection{A modular, not unified, framework}
\label{sec:modular}

The library is deliberately \textbf{modular}. It is not a single grand unified construction but a
\emph{ladder} of five standalone, individually defensible parts, each of which composes with its
neighbour to add exactly one emergent structural property that the level below cannot express on
its own. \Cref{tab:ladder} records the ladder and the present synthesis that recomposes it.

\begin{table}[t]
\centering
\small
\renewcommand{\arraystretch}{1.3}
\begin{tabular}{@{}c L{0.30\linewidth} L{0.46\linewidth}@{}}
\toprule
\textbf{Part} & \textbf{New structure} & \textbf{Emergent property} \\
\midrule
I & Field $\F$, group $\Fx$, cross-ratios, moduli $\Conf_n(\PP^1)=\Mzn$
  & A disciplined domain of observable values \\
II & $\Li_n$, iterated integrals, weight/depth grading, the symbol
  & Transcendental depth $=$ loop order \\
III & Motives $\Mot(X)$, realisations, comparison isomorphism, mixed Tate motives
  & The pre-numerical object behind measurement \\
IV & Hopf algebra $\HH$, coproduct $\cop$, cobracket $\cobr$, $\LG(\F)$, primitives
  & The decomposition law of observables \\
V & Regulators, Deligne--Beilinson cohomology, period pairing $\int_\Gamma\omega$
  & Passage from motive to measurable number \\
\midrule
\textbf{Synth.} & \textbf{Recomposition into $\text{observable}=\per(\text{motive})$}
  & \textbf{Measurement as the closure of the ladder} \\
\bottomrule
\end{tabular}
\caption{The modular ladder. Each part is standalone; composition creates the emergent property
in the right-hand column. This paper is the synthesis rung.}
\label{tab:ladder}
\end{table}

We stress the word \emph{modular}. There is no single universal functor
$\mathsf{Math}\to\mathsf{Phys}$; each rung is a local, domain-indexed construction, and the value
of the library lies precisely in keeping the rungs separable yet composable. The synthesis does
not collapse the five parts into one; it exhibits the \emph{composite} and the \emph{emergent
properties} that only the composite possesses.

\subsection{What this paper does}
\label{sec:whatdo}

This synthesis has five tasks, executed in \Cref{sec:recompose,sec:unified,sec:closure,sec:emergent,sec:audit}.
\begin{enumerate}
\item \textbf{Recompose the ladder explicitly} (\Cref{sec:recompose}): rung by rung, we recall
each part's new structure, name the gap it closes in the level below, and prove or argue that the
hand-off $\mathrm{I}\!\to\!\mathrm{II}\!\to\!\mathrm{III}\!\to\!\mathrm{IV}\!\to\!\mathrm{V}$ is a
concrete mathematical fact, not a metaphor.
\item \textbf{Give a unified mathematical framework} (\Cref{sec:unified}): a single object ---
the connected graded Hopf algebra $\HH(\F)$ of motivic periods --- of which all five rungs are
faces. We prove a \emph{Five Faces} theorem locating each part inside $\HH(\F)$.
\item \textbf{Prove the closure/capstone result} (\Cref{sec:closure}): the \emph{Closure Theorem}
that the composite reproduces $\text{observable}=\per(\text{motive})$ and that the output re-enters
Part~I's domain, so the ladder closes into a loop. Measurement is the arrow that closes it.
\item \textbf{Demonstrate emergent properties from composition} (\Cref{sec:emergent}): properties
no single rung exhibits --- the five-term relation read five ways, a single integer (weight) read
three ways, and the cut/regulator complementarity.
\item \textbf{Audit the epistemic status} (\Cref{sec:audit}): harmonise the \Slab/\Hlab/\Plab\
discipline across the five parts and tabulate its statistics, then collect limitations
(\Cref{sec:limitations}) and open problems (\Cref{sec:open}).
\end{enumerate}

\subsection{Standalone-library discipline}
\label{sec:standalone}

This project is self-contained. All citations are to the external mathematical and physical
literature listed in the references; no sibling project is cited, linked, or relied upon. The
reader is assumed to have read, or to have to hand, Parts~I--V of the library; we recall from each
exactly what the synthesis needs and cite the part rather than reprove its internal results.
References to the five parts are by roman numeral (\emph{Part~I}, \dots, \emph{Part~V}); references
to the external literature are numeric.

% ==========================================================
\section{The Dictionary, the Status System, and the Master Formulas}
\label{sec:dict}

Every part of the library opens with the same translation table, the same three-valued status
system, and the same master formulas. We reproduce them here because the synthesis's job is to
show that a \emph{single} dictionary, applied consistently, threads all five rungs.

\subsection{The mathematics $\leftrightarrow$ physics dictionary}
\label{sec:dictionary}

\begin{center}
\small
\renewcommand{\arraystretch}{1.2}
\begin{longtable}{@{}L{0.44\textwidth} L{0.48\textwidth}@{}}
\toprule
\textbf{Mathematics} & \textbf{Physical representation} \\
\midrule
\endfirsthead
\toprule
\textbf{Mathematics} & \textbf{Physical representation} \\
\midrule
\endhead
Field $\F$ & Kinematic/coordinate domain of possible values \\
Element of $\Fx$ & Ratio, cross-ratio, scale, observable parameter \\
Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
Period & Measurable physical number obtained from geometry \\
Motive & Pre-numerical informational object behind the measurement \\
Lie algebra & Infinitesimal symmetry / generator structure \\
Lie coalgebra & Decomposition law of observables \\
Cobracket $\cobr$ & Factorisation channel, cut, boundary, or information split \\
Weight grading & Complexity depth / loop order / transcendental depth \\
Primitive element & Irreducible informational unit \\
Coproduct & Full hierarchical decomposition \\
Regulator map & Passage from motivic object to physical real number \\
Hodge/de Rham realisation & Analytic form seen by calculation \\
Betti realisation & Topological/path/integration-cycle form \\
Period pairing & Physical observable as pairing of form and cycle \\
\bottomrule
\end{longtable}
\end{center}

\subsection{The epistemic status system, harmonised}
\label{sec:shp}

The dictionary mixes rigorous mathematics with interpretive proposals of varying boldness. Every
entry and every claim is tagged with one of three labels, following \Cref{tab:shp}.

\begin{table}[t]
\centering
\small
\renewcommand{\arraystretch}{1.25}
\begin{tabular}{@{}c L{0.34\linewidth} L{0.42\linewidth}@{}}
\toprule
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
\midrule
\Slab & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\
\Hlab & Strong heuristic representation-dictionary entry & Cobracket as ``factorisation channel''; motive as ``functional essence'' \\
\Plab & Speculative philosophical ontology & A universal cosmic Galois group acting on all QFT amplitudes; physical reality as motivic realisation \\
\bottomrule
\end{tabular}
\caption{The three-valued epistemic status system. Composite labels \SHlab\ and \HPlab\ occur
where an entry is standard as pure mathematics but heuristic or speculative in its physical
reading.}
\label{tab:shp}
\end{table}

The five parts state the \emph{composition rule} for these labels in two superficially different
ways: Parts~I, III, V phrase it as ``the minimum under $\Slab<\Hlab<\Plab$,'' while Parts~II, IV
phrase it as ``the maximum.'' Both are glosses on the same intended content --- \emph{a chain of
translations is only as reliable as its weakest link} --- and it is a small but genuine task of
the synthesis to state the rule unambiguously.

\begin{principle}[Status monotonicity, harmonised; status \Slab]
\label{prin:monotone}
Order the three labels by \emph{increasing speculativeness / decreasing reliability},
$\Slab<\Hlab<\Plab$. If two dictionary entries or two claims compose, the status of the composite
is the \emph{least reliable} of the two --- equivalently, the \emph{maximum} under the order
$\Slab<\Hlab<\Plab$. In particular a \Plab-labelled step cannot be upgraded to \Slab\ merely by
composing it with otherwise-rigorous results, and no chain of compositions can raise the status of
its weakest link. (The ``minimum'' phrasing of Parts~I, III, V refers to the minimum
\emph{reliability}; the ``maximum'' phrasing of Parts~II, IV to the maximum
\emph{speculativeness}. The two agree, and we adopt the reliability reading throughout.)
\end{principle}

\Cref{prin:monotone} is used silently below and explicitly in the epistemic audit of
\Cref{sec:audit}. Its force in the synthesis is sharp: the whole library's strongest structural
results are \Slab\ as mathematics, but the moment they are composed with the \Hlab\ physical
reading ``this motive is a physical observable,'' the composite inherits status \Hlab. The
synthesis never presents a composite as more reliable than its weakest link.

\subsection{Master formulas}
\label{sec:master}

The following notation is fixed for the whole library. Each line is the responsibility of one
rung, and the synthesis is the assertion that they compose.
\begin{align}
\text{observable} &= \Real(\text{abstract structure}) &&\text{(master slogan)}\label{eq:master1}\\
\Amp &= \per(\Am) &&\text{(amplitude $=$ period of motive)}\label{eq:master2}\\
\cop(\Am) &= \sum\nolimits_i \Am_{i,1}\otimes\Am_{i,2} &&\text{(coproduct / decomposition)}\label{eq:master3}\\
\cobr &: \LG(\F) \to {\textstyle\bigwedge^2}\LG(\F) &&\text{(cobracket / primitive split)}\label{eq:master4}\\
\wt(x) &= n\ \ (x\in\LG(\F)_n),\ \ \dep(x)=\text{depth} &&\text{(weight / depth gradings)}\label{eq:master5}\\
\per(\Pi) &= \int_\Gamma\omega,\ \ \Pi=(X,D,\omega,\Gamma) &&\text{(period pairing)}\label{eq:master6}
\end{align}
Here $\F$ is a field (a number field, or a field of kinematic invariants); $\Fx$ its
multiplicative group; $\Am$ is a \emph{motivic amplitude object}, a pre-numerical element of a
connected graded Hopf algebra $\HH=\bigoplus_{n\ge0}\HH_n$ of motivic periods, with
$\per(\Am)=\Amp$ its numerical realisation; and $\LG(\F)=\bigoplus_{n\ge1}\LG(\F)_n=\Hbar/\Hbar^2$
is the Goncharov Lie coalgebra of primitives, graded by weight $n$, with $\cobr$ the
antisymmetrisation of the reduced coproduct $\rcop(x):=\cop(x)-x\otimes1-1\otimes x$. Part~I owns
$\F,\Fx$ in \eqref{eq:master2} and the weight-one piece of \eqref{eq:master4}; Part~II owns the
grading \eqref{eq:master5} and the functions realised by $\per$; Part~III owns the object $\Am$;
Part~IV owns \eqref{eq:master3}--\eqref{eq:master4}; Part~V owns \eqref{eq:master6}. The synthesis
owns the assertion that \eqref{eq:master1} is their composite.

% ==========================================================
\section{The Five Rungs Recomposed}
\label{sec:recompose}

We recall each rung's contribution and, crucially, the concrete hand-off to the next. The reader
should keep \Cref{fig:ladder} in view: it is the backbone of the whole synthesis.

\begin{figure}[t]
\centering
\begin{tikzcd}[column sep=1.9em, row sep=large]
\Fx
  \arrow[r, "\lambda"]
  \arrow[rrrrr, bend left=18, "\text{closure: }\per\text{ re-enters }\Fx"{swap}]
&
\Li_n(x)
  \arrow[r, "\Mot"]
&
\Am\in\HH(\F)
  \arrow[r, "{\rcop,\,\cobr}"]
&
\LG(\F)
  \arrow[r, "\per"]
&
\Amp\in\Perring
  \arrow[r, "\subset\,\R"]
&
F'^{\times}
\\
\mathrm{(I)} & \mathrm{(II)} & \mathrm{(III)} & \mathrm{(IV)} & \mathrm{(V)} & \mathrm{(I)}'
\end{tikzcd}
\caption{The ladder as a composite that closes into a loop. Part~I supplies the domain $\Fx$;
Part~II the functions $\Li_n$; Part~III the motivic object $\Am$; Part~IV its decomposition
$\rcop,\cobr$ into the Lie coalgebra $\LG(\F)$; Part~V the period map $\per$ producing a real
number $\Amp$; and the curved arrow is the closure of \Cref{sec:closure}: that number is itself an
element of a new Part~I domain $F'^\times$.}
\label{fig:ladder}
\end{figure}

\subsection{Part I: the disciplined domain of observable values}
\label{sec:partI}

Part~I builds the ground floor. A physical process with $n$ particles has a \emph{kinematic
domain}: the field $\F$ generated by its Lorentz invariants, whose multiplicative group $\Fx$ is
the group of nonzero scales and dimensionless ratios (status \SHlab). The \emph{cross-ratio}
\begin{equation}
r(x_1,x_2,x_3,x_4)=\frac{(x_1-x_3)(x_2-x_4)}{(x_1-x_4)(x_2-x_3)}\in\Fx
\label{eq:crossratio}
\end{equation}
is the universal $\mathrm{PGL}_2$-invariant of four marked points on $\PP^1(\F)$ (status \Slab),
and Part~I's central theorem is that the cross-ratio identifies the four-point moduli space with
the thrice-punctured line,
\begin{equation}
\Mzf=\Conf_4(\PP^1)\ \xrightarrow{\ \sim\ }\ \PP^1\setminus\{0,1,\infty\}.
\label{eq:m04}
\end{equation}
The gap in ``the level below'' that Part~I closes is the \emph{absence of a disciplined arena}: an
amplitude is a function of \emph{something}, and Part~I says precisely of what --- gauge-reduced,
cross-ratio-coordinatised, boundary-compactified configurations. Its emergent property is
\emph{a disciplined domain of observable values}.

\begin{remark}[The first hand-off, $\mathrm{I}\to\mathrm{II}$; status \SHlab]
\label{rem:handoff12}
The right-hand side of \eqref{eq:m04} is \emph{exactly} the domain on which the classical
polylogarithm $\Li_n(z)$ of Part~II is single-valued and holomorphic away from its branch points
at $0,1,\infty$. Part~I therefore does not merely supply ``some field''; it supplies the specific
punctured domain that Part~II's functions live on. The three punctures are the three ways two of
the four points collide --- geometrically the three boundary components of $\overline{\Mzf}$,
physically the three degeneration channels. This is the map $\lambda$ of \Cref{fig:ladder}.
\end{remark}

\subsection{Part II: transcendental weight as loop order}
\label{sec:partII}

Part~II populates the domain \eqref{eq:m04} with a weight-graded family of transcendental
functions: the classical polylogarithm $\Li_n(x)=\sum_{k\ge1}x^k/k^n$, the multiple
polylogarithms $\Li_{n_1,\dots,n_d}$, the multiple zeta values, and their common analytic
incarnation as Chen iterated path integrals
\begin{equation}
\Li_n(x)=-\,I(0;1,\underbrace{0,\dots,0}_{n-1};x),\qquad
I(a_0;a_1,\dots,a_N;a_{N+1})=\int_{0<t_1<\cdots<t_N<1}\prod_{i=1}^N\frac{\mathrm dt_i}{t_i-a_i}.
\label{eq:chen}
\end{equation}
Two gradings appear: the \emph{weight} $n=n_1+\cdots+n_d$ (transcendental complexity) and the
\emph{depth} $d$ (nesting). The emergent property is the slogan
\begin{equation}
\boxed{\ \text{transcendental weight}=\text{loop order}\ }\qquad(\text{status }\SHlab).
\label{eq:weightloop}
\end{equation}
The gap Part~II closes is the \emph{absence of functions}: Part~I gives a domain but says nothing
about which functions live on it or how their complexity is measured. Part~II's mathematical core
--- which makes \eqref{eq:weightloop} bounded and precise --- is the termination of the reduced
coproduct: for a weight-$n$ polylogarithm the iterated $\rcop$ strictly lowers weight in each
factor and terminates after at most $n-1$ steps at weight-one logarithmic leaves. Chen's theorem
(iterated integrals of closed logarithmic forms are homotopy-functionals of the path) makes
$\Li_n$ a well-defined multivalued function on $\PP^1\setminus\{0,1,\infty\}$, whose monodromy is
exactly the analytic-continuation data the later cobracket organises.

\begin{remark}[The hand-off $\mathrm{II}\to\mathrm{III}$; status \Slab]
\label{rem:handoff23}
The specific transcendental numbers Part~II produces are not independent facts: the multiple
polylogarithms are periods of the motivic fundamental group
$\pimot(\PP^1\setminus\{0,1,\infty\})$, and the multiple zeta values are their regularised values
at $x=1$. This is the map $\Mot$ of \Cref{fig:ladder}: ``functions on a domain'' become ``periods
of an object.''
\end{remark}

\subsection{Part III: the pre-numerical object behind measurement}
\label{sec:partIII}

Part~III answers the recurrence puzzle --- why the \emph{same} constants ($\pi$, $\zeta(3)$,
$\log$'s, polylogarithm values) recur across physically unrelated computations --- with the theory
of \emph{motives}. The motive $\Mot(X)$ is the universal object through which every Weil cohomology
theory of a variety $X$ factors; its \emph{realisations} (Betti, de Rham, Hodge, \'etale) are the
shadows it casts, and a \emph{period} is a matrix entry of the comparison isomorphism
\begin{equation}
\comp:\ H^k_{\mathrm{dR}}(X\setminus D/\F)\otimes_\F\C\ \xrightarrow{\ \sim\ }\
H^k_{\mathrm B}(X\setminus D,\C),\qquad
\per(\Pi)=\langle\comp(\omega),\Gamma\rangle=\int_\Gamma\omega.
\label{eq:comparison}
\end{equation}
The gap Part~III closes is the \emph{brute-fact status} of Part~II's constants: after Part~III,
``$\zeta(3)$ appears again'' is the visible trace of a shared pre-numerical object, and the right
question becomes ``\emph{which} motive is common?'' Two anchors make the object real rather than
conjectural: the Tannakian category of mixed realisations (after Huber), and the
\emph{unconditional} construction of the category $\MTM(\F)$ of mixed Tate motives over a number
field (Bloch--Kriz, Deligne--Goncharov, Levine; Brown over $\Z$). Its emergent property is exactly
its title: the motive is the pre-numerical object behind measurement, and
$\Amp=\per(\Am)$ of \eqref{eq:master2} first acquires content --- the amplitude \emph{is} the
period of a genuine object $\Am$.

\begin{remark}[The hand-off $\mathrm{III}\to\mathrm{IV}$; status \Slab]
\label{rem:handoff34}
The unconditional $\MTM(\F)$ supplies the actually-constructed connected graded Hopf algebra
$\HH(\F)$ of motivic periods on which Part~IV's coproduct and cobracket act. Without Part~III,
Part~IV's $\cop$ would be a formal operation on an unconstructed object; with it, $\cop$ acts on a
theorem. The weight-one classifying datum
$\Ext^1_{\MTM(\F)}(\Q(0),\Q(1))\cong\Fx\otimes\Q$ (period $\log x$) is the bridge that identifies
Part~I's ratios with the weight-one primitives of Part~IV.
\end{remark}

\subsection{Part IV: the decomposition law of observables (the core)}
\label{sec:partIV}

Part~IV is the core. On the connected graded commutative Hopf algebra $\HH=\HH(\F)$ it constructs
the space of indecomposables $\LG(\F)=\Hbar/\Hbar^2$ (with $\Hbar=\ker\varepsilon$ the augmentation
ideal) and equips it with the \emph{cobracket}
\begin{equation}
\cobr:\ \LG(\F)\xleftarrow{\ q\ }\Hbar\xrightarrow{\ \rcop\ }\Hbar\otimes\Hbar
\xrightarrow{\ q\otimes q\ }\LG(\F)\otimes\LG(\F)\xrightarrow{\ \pi\ }\textstyle\bigwedge^2\LG(\F),
\label{eq:cobracket}
\end{equation}
the antisymmetrisation of the reduced coproduct. Part~IV's technical heart is the
\emph{well-definedness theorem}: $\cobr$ descends to indecomposables (the symmetric residue of
$\rcop(xy)$ is killed by the antisymmetriser $\pi$), lands in $\bigwedge^2$, and satisfies the
co-Jacobi identity, so $(\LG(\F),\cobr)$ is a graded Lie coalgebra (status \Slab). Its structural
anchor is the \emph{cogeneration theorem}: the primitives $P=\bigoplus_n P_n$ (with
$P_n=\ker\cobr|_{\LG(\F)_n}$) cogenerate $\LG(\F)$, with a canonical weight-one isomorphism
\begin{equation}
P_1=\LG(\F)_1\ \cong\ \Fx\otimes\Q,\qquad x\longmapsto\{\text{Kummer class, period }\log x\},
\label{eq:P1}
\end{equation}
and higher-weight primitives (the odd zeta values $\zeta^{\mathfrak m}(2k+1)$, etc.) that no
iterated cobracket of logarithms can reach. The gap Part~IV closes is the \emph{absence of an
operation}: Parts~I--III supply a domain, functions, and an object, but not the arrow that
\emph{breaks the object apart}. Part~IV's emergent property is that arrow --- the
\emph{decomposition law of observables}: an observable is not an atom but a word in a graded Lie
coalgebra, spelled from irreducible primitives, and the cobracket is the grammar of its cuts. Two
worked examples anchor it --- the dilogarithm (\Cref{sec:thread}) and the one-loop cut computed as
the first coaction slot.

\begin{remark}[The hand-off $\mathrm{IV}\to\mathrm{V}$; status \Slab]
\label{rem:handoff45}
Part~IV's Conditional Amplitude Decomposition transports the coaction through \emph{any} Tannakian
realisation homomorphism $r_\alpha$. Part~V selects the single realisation $\alpha=\per$ that
produces honest numbers: every other $r_\alpha$ (Betti, de Rham, \'etale) rearranges structure;
only the period/regulator realisation measures. The numerical period map is not a Hopf
homomorphism (it lands in $\C$, which carries no weight grading) but a \emph{comodule coaction}
$\rho:\Perring\to\HH\otimes\Perring$ whose first slot computes the discontinuity.
\end{remark}

\subsection{Part V: passage from motive to measurable number}
\label{sec:partV}

Part~V supplies the arrow the ladder was missing: the \emph{period pairing}
$\per(\Pi)=\int_\Gamma\omega$ for a period datum $\Pi=(X,D,\omega,\Gamma)$, and the
\emph{regulator} $r_\alpha:K_\bullet(X)\otimes\Q\to H^\bullet_{\mathcal D}(X,\Q(n))$ from algebraic
$K$-theory (motivic cohomology) to Deligne--Beilinson cohomology. Its rigorous backbone is the
multiplicativity/additivity of $\per$ (making $\per$ a ring homomorphism compatible with amplitude
factorisation, so \eqref{eq:master2} interacts correctly with cuts), and its arithmetic depth is
Borel's rank-and-covolume theorem tying the regulator lattice to Dedekind zeta values, generalised
by Beilinson's conjecture. Its showcase is the \emph{Bloch--Wigner regulator}
\begin{equation}
r:\ \Kind_3(\F)\otimes\Q\ \xrightarrow{\ \sim\ }\ \Bl(\F)\otimes\Q\ \xrightarrow{\ \Dbw\ }\ \R,
\label{eq:bwreg}
\end{equation}
where $\Bl(\F)=\ker\bigl(\cobr_2:\preBl(\F)\to\bigwedge^2\Fx\bigr)$ is the \emph{Bloch group}, the
kernel of the cobracket on the \emph{pre-Bloch group}
$\preBl(\F)=\Z[\F\setminus\{0,1\}]/(\text{five-term})$; by Suslin's theorem
$\Kind_3(\F)\otimes\Q\cong\Bl(\F)\otimes\Q$. The regulator's very well-definedness is that $\Dbw$
satisfies the five-term relation: $\Dbw_*$ then descends from the free group to the pre-Bloch group
$\preBl(\F)$, and its restriction to $\Bl(\F)\subseteq\preBl(\F)$ is the regulator. (The parallel
algebraic fact --- the vanishing, in $\bigwedge^2\Fx$, of the cobracket of the five-term
combination $\sum(-1)^i\{\,[\widehat{z_i}]\,\}$ --- is what lets $\cobr$ itself descend to
$\preBl(\F)$.) The gap Part~V closes is the
\emph{absence of a number}: Part~IV anatomises an observable but produces no measurement; Part~V
evaluates. Its emergent property is the passage from motive to measurable real number --- and,
crucially, that real number re-enters Part~I's domain, which is the subject of \Cref{sec:closure}.

% ==========================================================
\section{A Unified Mathematical Framework: The Five Faces of One Object}
\label{sec:unified}

The recomposition of \Cref{sec:recompose} is a \emph{chain} of hand-offs. We now give the
\emph{static} unification: a single object of which the five rungs are five faces. This is the
synthesis's mathematical core.

\subsection{The central object}
\label{sec:central}

\begin{definition}[The library object; status \Slab]
\label{def:object}
Let $\F$ be a number field (or a field of kinematic invariants of characteristic $0$). The
\emph{library object} is the triple
\begin{equation}
\Bigl(\HH(\F),\ \LG(\F)=\Hbar/\Hbar^2,\ \per:\HH(\F)\to\C\Bigr),
\label{eq:library-object}
\end{equation}
where $\HH(\F)=\bigoplus_{n\ge0}\HH_n(\F)$ is the connected graded commutative Hopf algebra of
framed mixed Tate motives over $\F$ (equivalently, of motivic iterated integrals on
$\PP^1\setminus\{0,1,\infty\}$ and its cyclotomic variants), $\LG(\F)$ its Lie coalgebra of
indecomposables with cobracket $\cobr$ of \eqref{eq:cobracket}, and $\per$ the period realisation
of \eqref{eq:comparison}. The object is graded by weight and connected ($\HH_0=\Q\cdot1$).
\end{definition}

The library object exists unconditionally over a number field (Part~III; Bloch--Kriz,
Deligne--Goncharov, Levine, Brown), so nothing below is vacuous. We now read each rung off it.

\begin{theorem}[Five Faces of one object; status \Slab\ as mathematics, \Hlab\ in physical reading]
\label{thm:fivefaces}
Let $\bigl(\HH(\F),\LG(\F),\per\bigr)$ be the library object of \Cref{def:object}. Then the five
rungs of the ladder are five faces of this single object:
\begin{enumerate}
\item[\textup{(I)}] \emph{Domain.} The weight-one part is Part~I's domain:
$\HH_1(\F)=\LG(\F)_1=P_1\cong\Fx\otimes\Q$, the ratios of Part~I, with period $\log x$.
\item[\textup{(II)}] \emph{Functions.} The distinguished elements
$\Li^{\mathfrak m}_{n_1,\dots,n_d}(x_1,\dots,x_d)\in\HH_n(\F)$, $n=\sum n_i$, are the motivic
lifts of Part~II's polylogarithms; the weight grading of \eqref{eq:master5} is the internal
grading of $\HH(\F)$, and the symbol is the maximal iteration of $\rcop$ into $\HH_1^{\otimes n}$.
\item[\textup{(III)}] \emph{Object.} $\HH(\F)$ \emph{is} the coordinate ring of the pro-unipotent
radical of the Tannakian fundamental group of $\MTM(\F)$; a motivic amplitude object $\Am$ is an
element of $\HH(\F)$, and its four realisations are the four fibre functors --- Part~III's motive
made into an algebra of functions on its own motivic Galois group.
\item[\textup{(IV)}] \emph{Decomposition.} $\LG(\F)=\Hbar/\Hbar^2$ with the cobracket $\cobr$ of
\eqref{eq:cobracket} is Part~IV's Goncharov Lie coalgebra; the graded dual $\LG(\F)^\vee$ is the
free graded Lie algebra of the motivic Galois group, cogenerated by the primitives $P$.
\item[\textup{(V)}] \emph{Measurement.} $\per:\HH(\F)\to\C$ is Part~V's period pairing; its
induced comodule coaction $\rho:\Perring\to\HH(\F)\otimes\Perring$ is Brown's coaction, whose first
slot is the discontinuity. The period map $\per$ itself, restricted to the weight-two primitives
$P_2=\ker\cobr\cong\Kind_3(\F)\otimes\Q$, is the Bloch--Wigner regulator \eqref{eq:bwreg}.
\end{enumerate}
\end{theorem}

\begin{proof}
Each clause is a citation to the corresponding rung, assembled here. (I) is the weight-one Kummer
computation of Parts~I and III, $\Ext^1_{\MTM(\F)}(\Q(0),\Q(1))\cong\Fx\otimes\Q$, together with
Part~IV's identity $P_1=\LG(\F)_1$ (weight one cannot split as $p+q$ with $p,q\ge1$, so
$\cobr|_{\LG(\F)_1}=0$). (II) is Part~III's identification of multiple polylogarithms as periods of
$\pimot(\PP^1\setminus\{0,1,\infty\})$ and Part~IV's symbol as maximal iteration of $\rcop$
(\Cref{sec:partII,sec:partIV}). (III) is the Tannakian formalism of Part~III: $\MTM(\F)$ is neutral
Tannakian, its fundamental group $G_{\MTM(\F)}$ is an extension $1\to U\to G\to\mathbb G_m\to1$ with
$U$ pro-unipotent, and $\HH(\F)$ is the graded coordinate ring of $U$. (IV) is Part~IV's
well-definedness and cogeneration theorems, with freeness of $\LG(\F)^\vee$ following from Borel's
computation of $\dim_\Q\Ext^1_{\MTM(\F)}(\Q(0),\Q(n))$. (V) is Part~V's period map together with
Part~IV's comodule remark identifying $\rho$ with Brown's coaction. The physical reading of each
clause (``domain of observables,'' ``loop order,'' ``pre-numerical object,'' ``decomposition
law,'' ``measurement'') is the \Hlab\ overlay of the respective rung; by \Cref{prin:monotone} the
conjunction is \Hlab\ as physics and \Slab\ as mathematics.
\end{proof}

\Cref{thm:fivefaces} is the precise sense in which the library is not five separate theories but
five readings of one object. The modular presentation is pedagogical and epistemic --- it lets each
rung be judged on its own --- but the underlying mathematics is unified: \emph{$\HH(\F)$ carries the
domain in weight one, the functions as elements, the object as its own coordinate ring, the
decomposition as its indecomposables, and the measurement as its period map.}

\subsection{The graded anatomy in one display}
\label{sec:anatomy}

\Cref{tab:faces} tabulates the five faces against the weight grading, making visible that the
grading is the common spine.

\begin{table}[t]
\centering
\small
\renewcommand{\arraystretch}{1.3}
\begin{tabular}{@{}c L{0.24\linewidth} L{0.24\linewidth} L{0.30\linewidth}@{}}
\toprule
\textbf{Weight} & \textbf{$\HH(\F)$ / $\LG(\F)$} & \textbf{Part II function} & \textbf{Part V measurement} \\
\midrule
$0$ & $\HH_0=\Q\cdot1$ & constants & rational numbers \\
$1$ & $\LG(\F)_1\cong\Fx\otimes\Q$ (all primitive) & $\log x$ & $\per=\log x$ (Kummer; $\log|x|\in\R$ up to branch) \\
$2$ & $\LG(\F)_2\cong\preBl(\F)\otimes\Q$ (pre-Bloch); $P_2=\ker\cobr\cong\Bl(\F)\otimes\Q$ & $\Li_2(x)$ & Bloch--Wigner $\Dbw$ on $\Kind_3(\F)\cong\Bl(\F)$ \\
$3$ & $\LG(\F)_3$; $P_3\ni\zeta^{\mathfrak m}(3)$ & $\Li_3,\Li_{2,1}$ & $\Kind_5(\F)$ regulator (higher) \\
$n$ & $\LG(\F)_n$; $\cobr:\LG(\F)_n\to\bigoplus_{p+q=n}\LG(\F)_p\wedge\LG(\F)_q$ & weight-$n$ MPLs & Beilinson regulator on $K_{2n-1}(\F)$ \\
\bottomrule
\end{tabular}
\caption{The weight grading is the common spine of all five rungs. Reading a column downward is a
single rung; reading a row across is the synthesis: at each weight the same integer is a
transcendentality (II), a coalgebra grading (IV), and the argument of a regulator (V).}
\label{tab:faces}
\end{table}

% ==========================================================
\section{The Closure Theorem: Measurement as the Closure of the Ladder}
\label{sec:closure}

We now prove the capstone. The five rungs compose to the master formula
$\text{observable}=\per(\text{motive})$, and the output re-enters Part~I's domain, so the ladder
closes into a loop. Measurement is the arrow that closes it.

\subsection{The composite pipeline}
\label{sec:pipeline}

\begin{definition}[The realisation pipeline; status \Slab\ as mathematics, \Hlab\ as physics]
\label{def:pipeline}
For a tame (mixed Tate) $n$-point kinematic configuration, the \emph{realisation pipeline} is the
composite of the five hand-offs of \Cref{sec:recompose}:
\begin{equation}
\underbrace{\Fx}_{\mathrm I}\ \xrightarrow{\ \lambda\ }\
\underbrace{\Li_n(x)}_{\mathrm{II}}\ \xrightarrow{\ \Mot\ }\
\underbrace{\Am\in\HH(\F)}_{\mathrm{III}}\ \xrightarrow{\ \rcop,\cobr\ }\
\underbrace{\LG(\F)}_{\mathrm{IV}}\ \xrightarrow{\ \per\ }\
\underbrace{\Amp\in\Perring}_{\mathrm V},
\label{eq:pipeline}
\end{equation}
where $\lambda$ assigns to a cross-ratio the polylogarithm evaluated there, $\Mot$ realises the
polylogarithm's value as a period of a motivic object, $\rcop,\cobr$ are the decomposition
operations, and $\per$ evaluates. The composite $\Real:=\per\circ(\text{lift})$ realises the master
slogan \eqref{eq:master1}.
\end{definition}

The pipeline is not a single functor $\mathsf{Math}\to\mathsf{Phys}$; it is a composite of
domain-specific arrows, each defensible on its own rung. This is the modular discipline made
mathematical.

\subsection{The closure statement}
\label{sec:closurestatement}

\begin{theorem}[Closure Theorem; status \Slab\ as mathematics, \Hlab\ as physical reading]
\label{thm:closure}
Let $\F$ be a number field and let $\Am\in\HH(\F)_n$ be a tame (mixed Tate) motivic amplitude
object of weight $n$, with numerical realisation $\Amp=\per(\Am)$. Then:
\begin{enumerate}
\item[\textup{(1)}] \emph{(Decomposition, Part~IV.)} The coalgebraic anatomy of $\Am$ under
iterated $\rcop$ is a finite rooted tree of depth $\le n$, whose leaves are irreducible primitives:
the weight-one logarithms $\log x$, $x\in\Fx$ (that is, $P_1\cong\Fx\otimes\Q$, Part~I's ratios),
together with the irreducible higher-weight constants of $\bigoplus_{k\ge2}P_k$ (such as the odd
zeta values), each with vanishing cobracket.
\item[\textup{(2)}] \emph{(Realisation, Parts~III, V.)} $\Amp=\per(\Am)=\int_\Gamma\omega$ is the
period pairing of a period datum $\Pi=(X,D,\omega,\Gamma)$ representing $\Am$; and $\per$ is a ring
homomorphism (multiplicative and additive), so the realisation is compatible with the
factorisation predicted by the cobracket of \textup{(1)}.
\item[\textup{(3)}] \emph{(Compatibility, Part~IV/V.)} The numerical realisation intertwines
decomposition and measurement: the comodule coaction $\rho(\Amp)=\sum_i\Am_{i,1}\otimes\per(\Am_{i,2})$
holds, and its first slot computes the physical discontinuity,
$\Disc_s\Amp=2\pi i\sum_{i:\Am_{i,2}=\log^{\mathfrak m}s}\per(\Am_{i,1})$.
\item[\textup{(4)}] \emph{(Closure, Part~V $\to$ Part~I.)} The real (or complex) number
$\Amp\in\Perring$ is itself an element of a Part~I domain: it generates a field $F':=\F(\Amp)$
whose multiplicative group $F'^\times$ is a new disciplined domain of observable ratios, into
which $\Amp$ may be fed as a measured scale of a fresh kinematic configuration.
\end{enumerate}
Consequently the composite \eqref{eq:pipeline} reproduces
$\text{observable}=\per(\text{motive})$ \eqref{eq:master2}, and the extended pipeline
$\mathrm{I}\to\mathrm{II}\to\mathrm{III}\to\mathrm{IV}\to\mathrm{V}\to\mathrm{I}$ closes into a
loop. The arrow $\mathrm{V}\to\mathrm{I}$ that closes it is precisely \emph{measurement}.
\end{theorem}

\begin{proof}
Each clause is a component theorem of the ladder, assembled under \Cref{prin:monotone}.

\emph{(1)} is Part~IV's termination and cogeneration theorems. By \Cref{sec:partIV}, the reduced
coproduct on a connected graded Hopf algebra strictly lowers weight in each tensor factor (both
factors of $\rcop(x)$ have weight $\ge1$ summing to $n$, hence each $\le n-1$); so iterating $\rcop$
on a weight-$n$ element terminates after at most $n$ steps, and each branch stops at a
\emph{primitive} (an element with $\cobr=0$). The weight-one primitives are $P_1\cong\Fx\otimes\Q$
by \eqref{eq:P1}; higher-weight primitives exist (e.g.\ $\zeta^{\mathfrak m}(3)\in P_3$) and are
irreducible informational units no iterated cobracket of logarithms reaches. Finiteness follows
from finite-dimensionality of each weight-graded piece and depth bound $n$.

\emph{(2)} is Part~III's period interpretation \eqref{eq:comparison} together with Part~V's
multiplicativity theorem: $\per$ is $\Q$-bilinear in $(\omega,\Gamma)$ and multiplicative on the
product period datum $\Pi_1\otimes\Pi_2$ (Fubini for products of chains, i.e.\ the K\"unneth
decomposition at the level of the comparison isomorphism), so the period ring $\Perring$ is closed
under $+$ and $\times$ and $\per$ is a ring homomorphism. Hence a factorised amplitude
$\Amp=\Amp_1\Amp_2$ with $\Am=\Am_1\otimes\Am_2$ realises as
$\per(\Am_1\otimes\Am_2)=\per(\Am_1)\per(\Am_2)=\Amp_1\Amp_2$.

\emph{(3)} is Part~IV's comodule identity: the period map is not a Hopf homomorphism but the
$\HH$-comodule coaction $\rho:\Perring\to\HH\otimes\Perring$ (Brown's coaction), which intertwines
analytic continuation with the coproduct. The monodromy around $s=0$ acts on the Betti realisation
by Picard--Lefschetz, whose logarithm is the weight-one nilpotent attached to $\log^{\mathfrak m}s$;
dually this picks out exactly the coaction terms whose second slot is $\log^{\mathfrak m}s$, with
coefficient $2\pi i=\per(\Q(1))$, giving the discontinuity formula.

\emph{(4)} is elementary and is the closure. $\Amp\in\C$ is a period; if $\Amp$ is real (as for the
Bloch--Wigner regulator, a Borel covolume, or a $\log$ of a positive ratio) it lies in $\R$, and in
all cases $F':=\F(\Amp)$ is a field extension of $\F$ inside $\C$. By Part~I's Definition of a
kinematic domain, any such field is a legitimate domain of observable values, and its
multiplicative group $F'^\times$ houses $\Amp$ as a nonzero scale/ratio (assuming $\Amp\neq0$; the
degenerate case $\Amp=0$ is the vanishing of an observable, itself a datum). Thus the output of
Part~V is an input to a fresh instance of Part~I.

Assembling (1)--(4): the composite \eqref{eq:pipeline} sends a Part~I ratio through functions
(II), object (III), decomposition (IV), and evaluation (V) to a number $\Amp=\per(\Am)$, which is
\eqref{eq:master2}; and by (4) that number re-enters Part~I. The mathematics of each step is
\Slab; the reading of the composite as ``physical measurement of an observable'' is \Hlab, and by
\Cref{prin:monotone} the composite is \Hlab\ as physics and \Slab\ as mathematics. The tame
hypothesis (that $\Am$ lies in the mixed Tate $\HH(\F)$) is essential; \Cref{sec:limitations}
records where it fails.
\end{proof}

\begin{remark}[What ``closure'' does and does not claim; status \Hlab]
\label{rem:closure-meaning}
The closure is not the trivial observation that ``a measured number is a number.'' It is the
structural statement that the \emph{same} algebraic object --- $\Fx\otimes\Q$ in weight one --- sits
at both ends of the pipeline: it is Part~I's domain (\Cref{sec:partI}) \emph{and} Part~IV's
weight-one primitives (\eqref{eq:P1}) \emph{and} the image of the weight-one period map
$\log:\Fx\to\R$ (\Cref{tab:faces}). Measurement does not leave the category of the library; it
returns to the category's ground floor. The loop is a loop \emph{in the same object}, not a vague
analogy between input and output. This is why \Cref{thm:closure}(4) is a genuine synthesis
statement rather than a tautology: it is the composition of \Cref{thm:fivefaces}(I) with
\Cref{thm:fivefaces}(V) closing on the identical group $\Fx\otimes\Q$.
\end{remark}

\subsection{Measurement as the evaluation of surviving primitives}
\label{sec:surviving}

The closure has a sharp reading through the cobracket--regulator square of Part~V. Display, for
weight two,
\begin{equation}
\begin{tikzcd}[column sep=huge, row sep=large]
\Kind_3(\F)\otimes\Q\ \cong\ P_2=\ker\cobr \arrow[r, hook] \arrow[d, "r\,=\,\Dbw_*"{swap}] &
\LG(\F)_2 \arrow[d, "\cobr"] \\
\R & \Lambda^2(\Fx\otimes\Q) \arrow[l, dashed, "\text{(no map)}"{swap}]
\end{tikzcd}
\label{eq:square}
\end{equation}
The right arrow is Part~IV's weight-two cobracket $\cobr\{x\}=(1-x)\wedge x$ on the whole of
$\LG(\F)_2\cong\preBl(\F)\otimes\Q$; the top arrow is the inclusion of the primitives
$P_2=\ker\cobr\cong\Bl(\F)\otimes\Q\cong\Kind_3(\F)\otimes\Q$; the left arrow is Part~V's regulator
$r=\Dbw_*$. The bottom is dashed because \emph{no} map completes the square: the regulator is
defined precisely on the \emph{kernel} of the cobracket (the Bloch group $\Bl(\F)=\ker\cobr$), the
classes whose cobracket vanishes, whereas $\cobr$ itself is nontrivial on the complementary part of
$\LG(\F)_2$. This is the exact content of ``measurement is the evaluation of the primitives that
survive the decomposition law'': the cobracket detects the information split of an observable, and
the regulator measures precisely the part that does not split further.

\begin{corollary}[Measurement measures primitives; status \Slab, physical reading \Hlab]
\label{cor:measure-primitives}
In weight two, the Bloch--Wigner regulator \eqref{eq:bwreg} is well-defined on the Bloch group
$\Bl(\F)=P_2=\ker\bigl(\cobr:\LG(\F)_2\to\bigwedge^2\Fx\bigr)$ if and only if $\Dbw$ respects the
five-term relation. This condition is the analytic twin of the vanishing, in $\bigwedge^2\Fx$, of
the cobracket of the five-term combination $\sum(-1)^i\{[\widehat{z_i}]\}$: the same relation makes
$\cobr$ descend to $\LG(\F)_2$ and makes $\Dbw_*$ descend to it. Measurement is then the evaluation
of $\Dbw_*$ on the primitives $P_2=\ker\cobr$ --- the weight-two classes that are cut-free.
\end{corollary}

\begin{proof}
By Part~II's five-term relation \eqref{eq:fiveterm}, the extended-linearly function
$\Dbw_*:\Z[\F\setminus\{0,1\}]\to\R$, $\sum n_j[x_j]\mapsto\sum n_j\Dbw(x_j)$, annihilates the
five-term relations, so it descends to the pre-Bloch group $\preBl(\F)=\LG(\F)_2$ (this descent
\emph{is} the well-definedness). Restricting the descended $\Dbw_*$ to the Bloch group
$\Bl(\F)=\ker(\cobr:\LG(\F)_2\to\bigwedge^2\Fx)=P_2$ and composing with Suslin's isomorphism
$\Kind_3(\F)\otimes\Q\cong\Bl(\F)\otimes\Q$ gives the regulator on $K$-theory. The five-term
combination's cobracket vanishes in $\bigwedge^2\Fx$ --- which is what allows $\cobr$ to descend to
$\LG(\F)_2$ in the first place --- so the whole square \eqref{eq:square} is consistent.
\end{proof}

% ==========================================================
\section{Emergent Properties from Composition}
\label{sec:emergent}

The synthesis's payoff is that composition creates properties no single rung possesses. We give
three, in increasing order of scope, then the capstone.

\subsection{The golden thread: the five-term relation read five ways}
\label{sec:thread}

The single richest worked example in the library is the five-term relation for the dilogarithm.
Fix the Rogers dilogarithm $\Rog(x)=\Li_2(x)+\tfrac12\log(x)\log(1-x)$ and the single-valued
Bloch--Wigner function $\Dbw(z)=\imag\Li_2(z)+\arg(1-z)\log|z|$. The relation
\begin{equation}
\Dbw(u)+\Dbw(v)+\Dbw\!\Big(\tfrac{1-u}{1-uv}\Big)+\Dbw(1-uv)+\Dbw\!\Big(\tfrac{1-v}{1-uv}\Big)=0
\label{eq:fiveterm}
\end{equation}
is one identity that is read differently on every rung.

\begin{principle}[The five-term relation is a single object read five ways; status as marked]
\label{prin:thread}
The relation \eqref{eq:fiveterm} is simultaneously:
\begin{enumerate}
\item[\textup{(I)}] \emph{Kinematic (\Slab).} Its arguments are the five cross-ratios of five
points $z_0,\dots,z_4\in\PP^1$; in cross-ratio form $\sum_{i=0}^4(-1)^i\Dbw([\widehat{z_i}])=0$ it
lives on $\Conf_5(\PP^1)$ and is invariant under the anharmonic group. It is a statement about
Part~I's domain.
\item[\textup{(II)}] \emph{Functional (\Slab).} It is the fundamental functional equation of the
weight-two polylogarithm --- the relation that all one-variable dilogarithm identities reduce to
(Wojtkowiak). It is a statement about Part~II's functions.
\item[\textup{(III)}] \emph{Motivic (\Slab).} It is a relation among the periods of the
weight-two framed mixed Tate motives $\Li_2^{\mathfrak m}(x)$; the five terms are five
realisations of subquotients of one motivic configuration. It is a statement about Part~III's
object.
\item[\textup{(IV)}] \emph{Coalgebraic (\Slab, physical reading \Hlab).} It is the defining
relation of the \emph{pre-Bloch group} $\preBl(\F)=\Z[\F\setminus\{0,1\}]/(\text{five-term})$,
which satisfies $\preBl(\F)\otimes\Q\cong\LG(\F)_2$: the five-term combination in the free group
$\Z[\F\setminus\{0,1\}]$ has \emph{vanishing cobracket} in $\bigwedge^2\Fx$
($\cobr\{x\}=(1-x)\wedge x$ and the signed sum cancels), which is exactly what lets $\cobr$ descend
to the quotient $\LG(\F)_2$. It is a statement about Part~IV's decomposition law.
\item[\textup{(V)}] \emph{Regulator-theoretic (\Slab).} It is exactly the well-definedness
condition of the Bloch--Wigner regulator \eqref{eq:bwreg} on $\Kind_3(\F)\cong\Bl(\F)$: because
$\Dbw$ vanishes on the five-term combination, the map $\Dbw_*$ descends to
$\preBl(\F)=\LG(\F)_2$, and its restriction to the Bloch group $\Bl(\F)=\ker\cobr=P_2$ is the
regulator. (Distinctly, the cobracket $\cobr$ descends to $\preBl(\F)$ because the same
combination's \emph{cobracket} vanishes in $\bigwedge^2\Fx$.) It is a statement about Part~V's
measurement.
\end{enumerate}
No single rung sees more than its own reading; the emergent fact --- that these are one identity
--- is visible only in the synthesis.
\end{principle}

\begin{proof}
(I) is the $\mathrm{PGL}_2$-normalisation of five points and the anharmonic invariance of
$\Dbw\circ r$ (Part~I, Part~II). (II) is the equivalence of the Rogers, Bloch--Wigner, and
cross-ratio forms by substitution of five-point cross-ratios (Part~II). (III) is the motivic lift
$\Li_2^{\mathfrak m}$ of Part~III. (IV) is Part~IV's computation
$\cobr\Li_2^{\mathfrak m}(x)=\log^{\mathfrak m}(1-x)\wedge\log^{\mathfrak m}(x)=(1-x)\wedge x$ and
the verification, by bilinearity and antisymmetry of $\wedge$, that the signed five-term sum has
vanishing cobracket in $\bigwedge^2\Fx$; Zagier--Bloch--Suslin show this is exactly the relation
defining $\preBl(\F)\otimes\Q\cong\LG(\F)_2$ and that $\ker\cobr\cong\Bl(\F)\otimes\Q$. (V) is
Part~V's regulator theorem (\Cref{cor:measure-primitives}). The statuses are those the individual
parts assign.
\end{proof}

This is the tightest illustration of the library's thesis: \emph{the rungs are not analogies
stacked side by side; they are readings of one object.} The five-term relation is the coalgebra's
grammar (IV) made visible simultaneously as geometry (I), analysis (II), arithmetic (III), and
measurement (V).

\subsection{One integer read three ways: the weight grading}
\label{sec:weightemergent}

A second emergent property concerns the weight grading. On Part~II it is transcendental complexity
(and, heuristically, loop order); on Part~III it is (up to sign and doubling) the motivic/Hodge
weight of the framed mixed Tate motive; on Part~IV it is the internal grading of $\LG(\F)$ that the
cobracket strictly lowers. These are \emph{a priori} three different integers attached to a
weight-$n$ object; the emergent fact is that they coincide.

\begin{proposition}[Weight coherence; status \Slab, physical reading \SHlab]
\label{prop:weightcohere}
For a framed mixed Tate motive underlying a weight-$n$ multiple polylogarithm, the following three
gradings agree (after the standard normalisation identifying the motivic weight of $\Q(k)$,
namely $-2k$, with the transcendental weight $k$): the transcendental weight of Part~II, the
(normalised) motivic weight of Part~III, and the Lie-coalgebra grading of Part~IV. Consequently the
single slogan ``weight $=$ loop order'' (\Slab/\Hlab) and the single fact ``$\cobr$ lowers weight''
(\Slab) refer to one integer.
\end{proposition}

\begin{proof}
The motivic dilogarithm $\Li_2^{\mathfrak m}(x)$ has period matrix a unipotent lower-triangular
$3\times3$ matrix with diagonal $1,2\pi i,(2\pi i)^2$ recording the Tate twists
$\Q(0),\Q(1),\Q(2)$ of motivic weights $0,-2,-4$; the transcendental weights $0,1,2$ are the
negatives-halved. In general $\Li^{\mathfrak m}_{n_1,\dots,n_d}$ is an iterated extension involving
$\Q(0),\dots,\Q(n)$, so its transcendental weight $n=\sum n_i$ equals the top Tate twist index,
which is the (normalised) motivic weight. The Lie-coalgebra grading is by definition the weight
grading of $\HH(\F)$ restricted to indecomposables, and $\rcop$ (hence $\cobr$) is graded of degree
$0$ while strictly lowering the weight of each tensor factor. All three gradings are therefore the
same $\Z_{\ge0}$-grading of $\HH(\F)$. The physical reading (that this integer is loop order) is
the \Hlab\ overlay of Part~II, established case-by-case, not by a universal theorem.
\end{proof}

\subsection{Cut and regulator: complementary operations on one coaction}
\label{sec:cutreg}

A third emergent property, flagged in Parts~IV and V as a novel and open direction, is the
relationship between the \emph{cut} (an operation that lowers weight by extracting a coaction slot)
and the \emph{regulator} (an operation that evaluates a class to a number). Part~IV's discontinuity
formula and Part~V's regulator are two operations on the \emph{same} comodule coaction $\rho$: the
cut reads the first tensor slot (\Cref{thm:closure}(3)), while the regulator evaluates the primitive
that survives all cuts (\Cref{cor:measure-primitives}). The synthesis observes that they are defined
on complementary parts of one group --- the cobracket on all of $\Z[\F\setminus\{0,1\}]$, the
regulator on its kernel --- and conjectures their precise relationship.

\begin{remark}[Cut/regulator complementarity; status \Hlab]
\label{rem:cutreg}
On the weight-two nose, \eqref{eq:square} shows the cobracket $\cobr$ and the regulator $r$ act on
complementary parts of one group: $\cobr$ is nonzero on classes that split, $r$ is defined on
classes that do not. Heuristically, ``taking a discontinuity'' lowers weight one step (peels a
coaction slot) while ``measuring'' evaluates the cut-free residue; a precise general statement ---
that discontinuity and regulator are adjoint operations on the motivic coaction --- is, to this
library's knowledge, open (\Cref{sec:open}). We flag it as a genuinely emergent, physically
motivated problem that only the composed ladder makes visible.
\end{remark}

\subsection{The capstone: measurement as an emergent property}
\label{sec:capstone}

The three properties above culminate in the capstone. Each individual rung lacks the concept of
\emph{measurement}: Part~I has a domain but no functions to measure; Part~II has functions but no
notion that their values are periods; Part~III has periods but no decomposition; Part~IV has a
decomposition but produces no number; Part~V produces numbers but, in isolation, is a chapter of
arithmetic geometry with no observable to measure. Measurement --- the assertion that a physical
observable \emph{is} the period pairing of the motivic decomposition of a kinematic configuration
--- exists only in the composite.

\begin{principle}[Measurement is the emergent capstone; status \Slab\ (spine), \Hlab\ (reading)]
\label{prin:capstone}
Let the library object be as in \Cref{def:object}. Then \emph{measurement}, understood as the map
sending a kinematic configuration to the real number an experiment reports, is not a property of
any single rung but the emergent property of the closed composite
$\mathrm{I}\to\mathrm{II}\to\mathrm{III}\to\mathrm{IV}\to\mathrm{V}\to\mathrm{I}$ of
\Cref{thm:closure}. It is the closure of the loop: the regulator/period pairing of Part~V
(\Cref{thm:fivefaces}(V)) closes the loop opened by the domain of observables of Part~I
(\Cref{thm:fivefaces}(I)) on the identical object $\Fx\otimes\Q$. Symbolically,
\begin{equation}
\text{measurement}\ =\ \bigl[\,\mathrm{V}\to\mathrm{I}\,\bigr]\ =\
\bigl(\per:\HH(\F)\to\C\bigr)\big|_{\text{amplitude }\Am}\ \longrightarrow\ \R\hookrightarrow F'^\times .
\label{eq:capstone}
\end{equation}
Here $\per$ evaluates the \emph{whole} motivic amplitude object $\Am\in\HH(\F)$ (decomposable
products included); the regulator of \Cref{cor:measure-primitives} is the restriction of this
evaluation that isolates the \emph{surviving primitives} $P=\ker\cobr$, the cut-free constituents
whose measurement carries the irreducible arithmetic content.
\end{principle}

\begin{proof}
By \Cref{thm:closure} the composite reproduces $\Amp=\per(\Am)$ and re-enters $\Fx$; by
\Cref{cor:measure-primitives} the evaluation is defined on the primitives surviving the
decomposition; and by \Cref{thm:fivefaces} the two ends of the loop are the same weight-one object
$\Fx\otimes\Q$. No sub-composite omitting a rung yields a map from a kinematic configuration to a
measured number: dropping I removes the domain and the closure target; dropping II removes the
functions realised by $\per$; dropping III removes the object $\Am$ that $\per$ acts on; dropping
IV removes the decomposition whose surviving primitives are measured; dropping V removes $\per$
itself. Hence measurement is emergent in the composite and in no proper sub-composite. The spine is
\Slab; the identification of the composite with \emph{physical} measurement is \Hlab.
\end{proof}

\begin{figure}[t]
\centering
\begin{tikzcd}[column sep=2.0em, row sep=1.7em]
& \HH(\F)\ (\text{Part III object}) \arrow[dl, "\rcop\ (\text{IV})"{swap}] \arrow[dr, "\per\ (\text{V})"] & \\
\LG(\F),\ \cobr\ (\text{Part IV}) \arrow[dr, "\text{primitives }P"{swap}] & &
\Amp=\int_\Gamma\omega\ (\text{Part V}) \arrow[dl, "\in\R\hookrightarrow F'^\times"] \\
& \Fx\otimes\Q\ (\text{Part I domain} = P_1) &
\end{tikzcd}
\caption{The closure triangle. The Part~III object decomposes (IV) into primitives whose weight-one
part is Part~I's domain $\Fx\otimes\Q=P_1$, and realises (V) to a number that re-enters a Part~I
domain $F'^\times$. Measurement is the descent of both legs onto the ground floor $\Fx\otimes\Q$.}
\label{fig:closuretriangle}
\end{figure}

% ==========================================================
\section{The Epistemic Audit}
\label{sec:audit}

Following \Cref{prin:monotone}, we tabulate the status labels of the library's principal claims.
The audit is a quantitative honesty device: it shows at a glance that the structural spine is
\Slab, the physical readings are quarantined as \Hlab, and only the cosmic Galois group and the
general Beilinson conjecture reach \HPlab/\Hlab.

\begin{table}[t]
\centering
\small
\renewcommand{\arraystretch}{1.25}
\begin{tabular}{@{}c L{0.50\linewidth} c@{}}
\toprule
\textbf{Part} & \textbf{Principal claim} & \textbf{Status} \\
\midrule
I & Möbius invariance of the cross-ratio & \Slab \\
I & $\Mzf\cong\PP^1\setminus\{0,1,\infty\}$ & \Slab \\
I & $\Fx\otimes\Q\cong\Ext^1_{\MTM(\F)}(\Q(0),\Q(1))$ & \Slab \\
I & Domain reading of $\F$, $\Fx$ & \SHlab \\
II & Chen path-independence & \Slab \\
II & Termination of the reduced coproduct & \Slab \\
II & Five-term relation (three forms) & \Slab \\
II & Weight $=$ loop order & \SHlab \\
III & Existence of mixed realisations (Huber) & \Slab \\
III & Unconditional $\MTM(\F)$ over number fields & \Slab \\
III & Recurrence via shared motives & \SHlab \\
III & Motive as ``functional essence'' & \Hlab \\
IV & Cobracket well-definedness \& co-Jacobi & \Slab \\
IV & Cogeneration; $P_1\cong\Fx\otimes\Q$ & \Slab \\
IV & Conditional Amplitude Decomposition & \Slab \\
IV & Decomposition law of observables & \SHlab \\
IV & Cobracket $=$ physical cut & \Hlab \\
IV & Cosmic Galois compatibility & \HPlab \\
V & Multiplicativity of the period pairing & \Slab \\
V & Borel rank \& covolume theorem & \Slab \\
V & Bloch--Wigner regulator on $\Kind_3(\F)$ & \Slab \\
V & Beilinson conjecture (general) & \Hlab \\
V & Regulator $=$ measurement (universal) & \SHlab \\
\midrule
Synth. & Five Faces (\Cref{thm:fivefaces}) & \Slab / \Hlab \\
Synth. & Closure Theorem (\Cref{thm:closure}) & \Slab / \Hlab \\
Synth. & Measurement as capstone (\Cref{prin:capstone}) & \Slab / \Hlab \\
\bottomrule
\end{tabular}
\caption{Epistemic audit of the library's principal claims. The mathematical spine is uniformly
\Slab; the physical readings are \Hlab; the two most speculative components (cosmic Galois group,
general Beilinson conjecture) are \HPlab\ and \Hlab. No composite is advertised above the
reliability of its weakest link (\Cref{prin:monotone}).}
\label{tab:audit}
\end{table}

\begin{remark}[Reading the audit; status \Slab]
\label{rem:audit}
Of the roughly two dozen principal claims (\Cref{tab:audit}), the large majority are \Slab\ as
mathematics. Every physical reading that names a rung's emergent property (``domain of
observables,'' ``weight $=$ loop order,'' ``decomposition law,'' ``measurement'') is \SHlab\ or
\Hlab, never silently upgraded. Exactly one claim is \HPlab\ --- the cosmic Galois group of
Part~IV --- and it is never composed into a load-bearing position. This distribution is the
quantitative form of the library's central discipline: \emph{the mathematics is standard; the
physics is an honestly flagged interpretive overlay.}
\end{remark}

% ==========================================================
\section{Limitations}
\label{sec:limitations}

We reproduce and address the library's limitations under the same discipline as each part.

\begin{enumerate}[leftmargin=1.6em]
\item \textbf{Not every analogy is a theory.} The strongest results of every rung ---
\Cref{thm:fivefaces,thm:closure} included --- are \Slab\ as mathematics; their universal
\emph{physical} reading (that any observable is the period of a motive, that measurement is the
composite) is \Hlab. By \Cref{prin:monotone} the physical composite inherits \Hlab. The S/H/P
labels are part of the formalism.
\item \textbf{Motives are not ``the functions of'' an object.} The functional-essence reading of
Part~III (motive as ``functional essence'') is a proposed semantic layer, status \Hlab, and is
never presented as Grothendieck's definition. A motive is the universal cohomological invariant,
not the ring of functions $\mathcal O(X)$.
\item \textbf{No universal $\mathsf{Math}\to\mathsf{Phys}$ functor.} The pipeline
\eqref{eq:pipeline} is a composite of local, domain-indexed arrows, not a single global functor.
The modularity is not a stylistic choice but a mathematical necessity: each realisation channel is
local.
\item \textbf{The Non-Tate boundary.} The tame, weight-graded polylogarithmic anatomy of
\Cref{thm:closure} is not universal. When a motivic amplitude object's lift has, as a subquotient,
the motive $H^1(E)$ of an elliptic curve $E/\F$ with $\mathrm{End}(E)=\Z$ (or another non-Tate
simple motive), the comodule structure over the mixed Tate Hopf algebra fails: the period matrix
contains the elliptic periods $\omega_1,\omega_2$ and quasi-periods $\eta_1,\eta_2$ (Legendre
relation $\omega_1\eta_2-\omega_2\eta_1=2\pi i$), not $\Q$-combinations of multiple zeta values.
The Closure Theorem then holds only relative to the enlarged elliptic-polylogarithm coalgebra
(Levin--Racinet, Broedel--Duhr--Dulat--Tancredi). This is a precise, citable limitation, not a
vague caveat: the named obstruction is $H^1(E)$ as subquotient, the named remedy is the elliptic
coalgebra, and it is where the plain weight count of \Cref{prop:weightcohere} must be refined.
\item \textbf{Open conjectures at the top.} The cosmic Galois group (Part~IV, \HPlab) and the
general Beilinson conjecture (Part~V, \Hlab) are the two most speculative/open components. They
retain their labels in the synthesis and are not upgraded. In particular the closure does not
depend on either: \Cref{thm:closure} uses only the unconditional $\MTM(\F)$, the multiplicativity
of $\per$, and Borel's theorem (via its weight-two Bloch--Wigner case), all \Slab.
\item \textbf{The residue-tree/coaction-tree identification is conjectural.} The most attractive
structural bridge the library surfaces --- that the positive-geometry boundary/residue tree of
Part~I equals the motivic coaction tree of Part~IV --- is open (\Cref{sec:open}). The synthesis
neither assumes nor proves it.
\end{enumerate}

% ==========================================================
\section{Open Problems}
\label{sec:open}

The composed ladder makes several problems visible that no single rung poses. We collect them as
the library's forward-looking research program.

\begin{enumerate}[leftmargin=1.6em]
\item \textbf{Residue tree $=$ coaction tree.} Prove or disprove that the boundary/residue tree of a
positive geometry (Part~I: the Deligne--Mumford boundary of $\overline{\Mzn}$, cluster-coordinate
combinatorics) is isomorphic to the iterated-coaction tree of Part~IV. This is arguably the single
most interesting open problem the library raises; the five-term relation is the smallest case where
both sides are fully explicit (the pentagon $\overline{\mathcal M}_{0,5}$ versus $\ker\cobr$ in
$\LG(\F)_2$).
\item \textbf{Cut/regulator adjunction.} Make precise the complementarity of \Cref{rem:cutreg}:
is ``take a discontinuity'' (Part~IV) adjoint, in a suitable sense, to ``apply a regulator''
(Part~V) on the motivic coaction? A theorem here would unify the amplitudes community's
cut/discontinuity calculus with the arithmetic geometers' regulator machinery.
\item \textbf{Beilinson beyond the tame regime.} Extend the regulator/Beilinson formalism to the
elliptic and modular non-Tate regime obstructed in \Cref{sec:limitations}: what is the correct
``regulator'' on the elliptic-polylogarithm coalgebra, and does an elliptic analogue of the
Bloch--Wigner five-term consistency (\Cref{cor:measure-primitives}) hold?
\item \textbf{Higher-weight measurement maps.} Using the recent $K$-theoretic reconstructions of the
Goncharov Lie coalgebra (Kupers--Rudenko--Sierra; Greenberg--Kaufman--Li--Zickert), determine the
weight-three and higher analogues of the Bloch--Wigner regulator --- the measurement maps out of
$K_5^{(3)}(\F)$ and beyond --- and their five-term-type consistency conditions.
\item \textbf{The cosmic Galois group for a general QFT.} Give a precise definition of the cosmic
Galois group $G_c$ acting on the periods of an arbitrary quantum field theory (Brown's conjecture),
and determine whether the recent reformulations of $\LG(\F)$ bear on it. This is the \HPlab\ apex of
the ladder.
\end{enumerate}

% ==========================================================
\section{Formalisation}
\label{sec:formal}

In the spirit of the library's commitment to formal transparency, the synthesis is accompanied by
machine-checkable artifacts that exhibit the \emph{composite} of the ladder.

\paragraph{\textsc{Haskell}.}
The module \texttt{Ladder} (in the topic's \texttt{src/} directory) provides a weight-graded model
of the five rungs and their composition: a \texttt{Rung} enumeration and a \texttt{Weight}-indexed
representation; the weight-one identification $P_1\cong\Fx\otimes\Q$ realised as the Kummer period
$\log$; the weight-two cobracket $\{x\}\mapsto(1-x)\wedge x$ into $\Lambda^2\Fx$; a numerical
Bloch--Wigner function with a check of the five-term relation \eqref{eq:fiveterm} and of
$\Dbw(i)=G$ (Catalan) and $\Dbw(e^{i\pi/3})=1.01494\ldots$ (the regular ideal tetrahedron volume);
and a \texttt{closure} routine witnessing \Cref{thm:closure}(4) --- that the period output of a
weight-one class re-enters the domain as a new ratio. A \texttt{main} routine prints a labelled
PASS/FAIL verification report and compiles under GHC with no dependency beyond \texttt{base}.

\paragraph{\textsc{Lean}~4.}
The file \texttt{Synthesis.lean} (in the topic's \texttt{lean/} directory) is self-contained (it
does not import \textsf{Mathlib}) and declares, inside \texttt{namespace Synthesis}: the
\texttt{Rung} inductive type; a \texttt{ladderStep} successor function and the composite
\texttt{pipeline}; the weight grading; the statement that the cobracket lowers weight; and the
\emph{closure} statement that the realisation of a weight-one primitive is a new domain element.
Statements provable from the elementary scaffolding are proved; the deep theorems (cogeneration,
Suslin's isomorphism, Borel's covolume) are recorded as \texttt{theorem} with \texttt{sorry} and a
comment naming the corresponding synthesis result, in the honest spirit of the \Slab/\Hlab/\Plab\
discipline.

% ==========================================================
\section{Conclusion}
\label{sec:conclusion}

We set out to recompose a modular library of five standalone parts into a coherent whole, and to
extract the emergent property that only the whole possesses. The recomposition
(\Cref{sec:recompose}) showed each hand-off
$\mathrm{I}\!\to\!\mathrm{II}\!\to\!\mathrm{III}\!\to\!\mathrm{IV}\!\to\!\mathrm{V}$ to be a
concrete mathematical fact: Part~I's cross-ratio domain $\PP^1\setminus\{0,1,\infty\}$ is precisely
where Part~II's polylogarithms live; those functions' values are periods of Part~III's motivic
fundamental group; that motive's Hopf algebra $\HH(\F)$ is decomposed by Part~IV's coproduct and
cobracket into a Lie coalgebra whose weight-one primitives are Part~I's ratios; and Part~V's period
pairing evaluates the surviving primitives to a real number. The unified framework
(\Cref{sec:unified}) collapsed the chain into a single object: $\HH(\F)$ carries the domain in
weight one, the functions as elements, the object as its own coordinate ring, the decomposition as
its indecomposables, and the measurement as its period map --- the \emph{Five Faces} of
\Cref{thm:fivefaces}. The \emph{Closure Theorem} (\Cref{thm:closure}) proved that the composite
reproduces $\text{observable}=\per(\text{motive})$ and that its numerical output re-enters Part~I's
domain on the identical group $\Fx\otimes\Q$, so the ladder closes into a loop rather than
terminating.

The capstone emergent property (\Cref{prin:capstone}) is \textbf{measurement as the closure of the
ladder}. Measurement belongs to no single rung: Part~I has a domain but nothing to measure,
Part~V has a regulator but no observable. It is the arrow $\mathrm{V}\to\mathrm{I}$ that closes the
loop --- the evaluation of the primitives that survive the decomposition law, landing back in the
ground floor of ratios from which the whole apparatus was built. The five-term dilogarithm relation
(\Cref{prin:thread}) is the golden thread that makes this concrete: one identity that is
simultaneously kinematic, functional, motivic, a cobracket kernel, and a regulator consistency
condition --- the coalgebra's grammar read five ways.

The library's governing thesis is thereby made precise across all six rungs: \emph{a
Goncharov-style Lie coalgebra is the bookkeeping system for how physical observables decompose into
irreducible informational constituents}, and measurement is the closure of that bookkeeping ---
the moment the pre-numerical anatomy is paired against a cycle to yield a number, which is itself a
new observable ratio. Physics observes numerical shadows of deeper motivic structures; the
synthesis shows those shadows form a loop, and that the loop's closure is measurement itself.

% ==========================================================
\section*{Acknowledgements}
\addcontentsline{toc}{section}{Acknowledgements}
This work is the synthesis rung of a standalone modular library on the representation of physical
observables by motivic and coalgebraic structures. The author thanks the YonedaAI Research
Collective.

% ==========================================================
\begin{thebibliography}{99}
\RaggedRight

\bibitem{KontsevichZagier} M.~Kontsevich, D.~Zagier, ``Periods,'' in \emph{Mathematics Unlimited
--- 2001 and Beyond}, Springer, 2001, pp.\ 771--808.

\bibitem{GoncharovMPL} A.~B.~Goncharov, ``Multiple polylogarithms and mixed Tate motives,''
arXiv:math/0103059 (2001).

\bibitem{GoncharovGalois} A.~B.~Goncharov, ``Galois symmetries of fundamental groupoids and
noncommutative geometry,'' \emph{Duke Math.\ J.} \textbf{128} (2005), 209--284; arXiv:math/0208144.

\bibitem{GSVV} A.~B.~Goncharov, M.~Spradlin, C.~Vergu, A.~Volovich, ``Classical Polylogarithms for
Amplitudes and Wilson Loops,'' \emph{Phys.\ Rev.\ Lett.} \textbf{105} (2010) 151605;
arXiv:1006.5703.

\bibitem{GGSVV} J.~Golden, A.~B.~Goncharov, M.~Spradlin, C.~Vergu, A.~Volovich, ``Motivic
Amplitudes and Cluster Coordinates,'' \emph{JHEP} \textbf{01} (2014) 091; arXiv:1305.1617.

\bibitem{ABL} N.~Arkani-Hamed, Y.~Bai, T.~Lam, ``Positive geometries and canonical forms,''
\emph{JHEP} \textbf{11} (2017) 039; arXiv:1703.04541.

\bibitem{CHY} F.~Cachazo, S.~He, E.~Y.~Yuan, ``Scattering of Massless Particles: Scalars, Gluons
and Gravitons,'' \emph{JHEP} \textbf{07} (2014) 033; arXiv:1309.0885.

\bibitem{Chen} K.-T.~Chen, ``Iterated path integrals,'' \emph{Bull.\ Amer.\ Math.\ Soc.}
\textbf{83} (1977), 831--879.

\bibitem{DuhrGanglRhodes} C.~Duhr, H.~Gangl, J.~Rhodes, ``From polygons and symbols to
polylogarithmic functions,'' \emph{JHEP} \textbf{10} (2012) 075; arXiv:1110.0458.

\bibitem{DuhrTASI} C.~Duhr, ``Mathematical aspects of scattering amplitudes,'' in \emph{Journeys
Through the Precision Frontier: Amplitudes for Colliders} (TASI 2014), World Scientific, 2016,
pp.\ 419--476; arXiv:1411.7538.

\bibitem{ZagierDilog} D.~Zagier, ``The Dilogarithm Function,'' in \emph{Frontiers in Number Theory,
Physics, and Geometry II}, Springer, 2007, pp.\ 3--65.

\bibitem{ZagierBW} D.~Zagier, ``The Bloch--Wigner--Ramakrishnan polylogarithm function,''
\emph{Math.\ Ann.} \textbf{286} (1990), 613--624.

\bibitem{ZagierK} D.~Zagier, ``Polylogarithms, Dedekind zeta functions and the algebraic
$K$-theory of fields,'' in \emph{Arithmetic Algebraic Geometry}, Progress in Mathematics
\textbf{89}, Birkh\"auser, 1991, pp.\ 391--430.

\bibitem{BrownMTZ} F.~Brown, ``Mixed Tate motives over $\mathbb Z$,'' \emph{Ann.\ of Math.}
\textbf{175} (2012), 949--976; arXiv:1102.1312.

\bibitem{BrownCosmic} F.~Brown, ``Feynman amplitudes, coaction principle, and cosmic Galois
group,'' \emph{Commun.\ Number Theory Phys.} \textbf{11} (2017), 453--556; arXiv:1512.06409.

\bibitem{BrownSVMZV} F.~Brown, ``Single-valued periods and multiple zeta values,'' \emph{Forum
Math.\ Sigma} \textbf{2} (2014), e25; arXiv:1309.5309.

\bibitem{PanzerSchnetz} E.~Panzer, O.~Schnetz, ``The Galois coaction on $\phi^4$ periods,''
\emph{Commun.\ Number Theory Phys.} \textbf{11} (2017), 657--705; arXiv:1603.04289.

\bibitem{ConnesKreimer} A.~Connes, D.~Kreimer, ``Renormalization in quantum field theory and the
Riemann--Hilbert problem I,'' \emph{Comm.\ Math.\ Phys.} \textbf{210} (2000), 249--273;
arXiv:hep-th/9912092.

\bibitem{DeligneGoncharov} P.~Deligne, A.~B.~Goncharov, ``Groupes fondamentaux motiviques de Tate
mixte,'' \emph{Ann.\ Sci.\ \'Ecole Norm.\ Sup.} \textbf{38} (2005), 1--56; arXiv:math/0302267.

\bibitem{BlochKriz} S.~Bloch, I.~Kriz, ``Mixed Tate Motives,'' \emph{Ann.\ of Math.} \textbf{140}
(1994), 557--605.

\bibitem{Andre} Y.~Andr\'e, \emph{Une introduction aux motifs (motifs purs, motifs mixtes,
p\'eriodes)}, Panoramas et Synth\`eses \textbf{17}, SMF, 2004.

\bibitem{Huber} A.~Huber, ``Realization of Voevodsky's motives,'' \emph{J.\ Algebraic Geom.}
\textbf{9} (2000), 755--799 (with corrigendum).

\bibitem{Hain} R.~Hain, ``The geometry of the mixed Hodge structure on the fundamental group,''
\emph{Proc.\ Sympos.\ Pure Math.} \textbf{46} (1987), 247--282.

\bibitem{Michaelis} W.~Michaelis, ``Lie coalgebras,'' \emph{Adv.\ Math.} \textbf{38} (1980),
1--54.

\bibitem{Borel} A.~Borel, ``Cohomologie de $\mathrm{SL}_n$ et valeurs de fonctions z\^eta aux
points entiers,'' \emph{Ann.\ Sc.\ Norm.\ Super.\ Pisa Cl.\ Sci.} (4) \textbf{4} (1977),
613--636.

\bibitem{Suslin} A.~A.~Suslin, ``$K_3$ of a field, and the Bloch group,'' \emph{Proc.\ Steklov
Inst.\ Math.} \textbf{183} (1991), 217--239.

\bibitem{Beilinson} A.~A.~Beilinson, ``Higher regulators and values of $L$-functions,'' \emph{J.\
Soviet Math.} \textbf{30} (1985), 2036--2070.

\bibitem{EsnaultViehweg} H.~Esnault, E.~Viehweg, ``Deligne--Beilinson cohomology,'' in
\emph{Beilinson's Conjectures on Special Values of $L$-Functions}, Perspectives in Mathematics
\textbf{4}, Academic Press, 1988, pp.\ 43--91.

\bibitem{Nekovar} J.~Nekov\'a\v{r}, ``Beilinson's conjectures,'' in \emph{Motives} (Seattle, WA,
1991), Proc.\ Sympos.\ Pure Math.\ \textbf{55}, Part 1, AMS, 1994, pp.\ 537--570.

\bibitem{GoncharovReg} A.~B.~Goncharov, ``Regulators,'' in \emph{Handbook of $K$-theory}, Vol.\
1--2, Springer, 2005, pp.\ 295--349; arXiv:math/0407308.

\bibitem{BlochBook} S.~Bloch, \emph{Higher Regulators, Algebraic $K$-Theory, and Zeta Functions of
Elliptic Curves}, CRM Monograph Series \textbf{11}, AMS, 2000.

\bibitem{BDDT} J.~Broedel, C.~Duhr, F.~Dulat, L.~Tancredi, ``Elliptic polylogarithms and iterated
integrals on elliptic curves,'' \emph{JHEP} \textbf{05} (2018) 093; arXiv:1712.07089.

\bibitem{LevinRacinet} A.~Levin, G.~Racinet, ``Towards multiple elliptic polylogarithms,''
arXiv:math/0703237.

\bibitem{KRS} A.~Kupers, D.~Rudenko, I.~Sierra, ``The Goncharov Lie coalgebra of a field,''
arXiv:2606.23863 (2026).

\bibitem{GKLZ} Z.~Greenberg, D.~Kaufman, H.~Li, C.~K.~Zickert, ``The Lie coalgebra of multiple
polylogarithms,'' \emph{J.\ Algebra} \textbf{645} (2024), 164--182; arXiv:2203.11588.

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
Found likely LaTeX compile issues:

- `tikz-cd` is loaded, but its arrow labels use `"{swap}"` as plain label text in several places. This is not valid `tikz-cd` option placement:
  - `\arrow[rrrrr, bend left=18, "\text{closure: }\per\text{ re-enters }\Fx"{swap}]`
  - `\arrow[dl, "\rcop\ (\text{IV})"{swap}]`
  - `\arrow[dl, "r\,=\,\Dbw_*"{swap}]`
  - `\arrow[l, dashed, "\text{(no map)}"{swap}]`
  Use `swap` as a comma option, e.g. `"\text{...}", swap`.

- Potential portability issue: `\AddToHook{shipout/background}` requires a reasonably recent LaTeX kernel. On older TeX installs this will be an undefined control sequence.

- No obvious unbalanced braces/environments found by inspection.

- No obviously undefined labels/citations found by inspection; forward references should resolve after rerun.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
42,263
Found likely LaTeX compile issues:

- `tikz-cd` is loaded, but its arrow labels use `"{swap}"` as plain label text in several places. This is not valid `tikz-cd` option placement:
  - `\arrow[rrrrr, bend left=18, "\text{closure: }\per\text{ re-enters }\Fx"{swap}]`
  - `\arrow[dl, "\rcop\ (\text{IV})"{swap}]`
  - `\arrow[dl, "r\,=\,\Dbw_*"{swap}]`
  - `\arrow[l, dashed, "\text{(no map)}"{swap}]`
  Use `swap` as a comma option, e.g. `"\text{...}", swap`.

- Potential portability issue: `\AddToHook{shipout/background}` requires a reasonably recent LaTeX kernel. On older TeX installs this will be an undefined control sequence.

- No obvious unbalanced braces/environments found by inspection.

- No obviously undefined labels/citations found by inspection; forward references should resolve after rerun.

VERDICT: NEEDS_FIX
