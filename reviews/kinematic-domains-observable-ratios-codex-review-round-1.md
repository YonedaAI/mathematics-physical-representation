---
reviewer: codex (gpt-5.5)
type: formatting
paper: kinematic-domains-observable-ratios
round: 1
date: 2026-07-06T01:16:32Z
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
session id: 019f34ff-928d-7f22-91b8-df07abcd07c5
--------
user
You are given a complete arXiv-style LaTeX paper on stdin. Review it for LaTeX formatting and compile issues only: undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, unbalanced braces/environments, overfull boxes. Be concise — at most ~40 lines total. Do NOT try to read other files. End with exactly one line: VERDICT: PASS or VERDICT: NEEDS_FIX.

<stdin>
\documentclass[12pt]{article}

% ---- Core math ----
\usepackage{amsmath,amssymb,amsthm}
\usepackage{mathtools}

% ---- Page layout ----
\usepackage[margin=1in]{geometry}

% ---- Diagrams ----
\usepackage{tikz}
\usepackage{tikz-cd}

% ---- Graphics + color ----
\usepackage{graphicx}
\usepackage{xcolor}

% ---- References (hyperref then cleveref) ----
\usepackage{hyperref}
\hypersetup{
  colorlinks=true,
  linkcolor=blue!55!black,
  citecolor=blue!55!black,
  urlcolor=blue!55!black,
  pdftitle={Kinematic Domains and Observable Ratios},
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

% ---- Macros ----
\newcommand{\F}{\mathbb{F}}
\newcommand{\Q}{\mathbb{Q}}
\newcommand{\R}{\mathbb{R}}
\newcommand{\C}{\mathbb{C}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\PP}{\mathbb{P}}
\newcommand{\Fx}{\F^{\times}}
\newcommand{\PGL}{\mathrm{PGL}}
\newcommand{\GL}{\mathrm{GL}}
\newcommand{\Gm}{\mathbb{G}_m}
\newcommand{\Conf}{\mathrm{Conf}}
\newcommand{\Mzn}{\mathcal{M}_{0,n}}
\newcommand{\Ext}{\mathrm{Ext}}
\newcommand{\MTM}{\mathrm{MTM}}
\newcommand{\Real}{\mathrm{Real}}
\newcommand{\per}{\mathrm{per}}
\newcommand{\Li}{\operatorname{Li}}
\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
\newcommand{\Hopf}{\mathcal{H}}
\newcommand{\Lg}{\mathcal{L}_G}
\newcommand{\wt}{\mathrm{wt}}
\newcommand{\dep}{\mathrm{dep}}
\newcommand{\Mot}{\mathrm{Mot}}
\newcommand{\cross}[1]{r(#1)}
\DeclareMathOperator{\Aut}{Aut}

% ---- GrokRxiv sidebar (page 1 only) ----
% Uses the native LaTeX kernel shipout hook (the everypage package is
% obsolete since the 2020-10-01 kernel integrated this functionality).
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
      {GrokRxiv:2026.07.kinematic-domains-observable-ratios\quad
       [\,hep-th\,]\quad
       05 Jul 2026};
    \end{tikzpicture}
  \fi
}

\title{\textbf{Kinematic Domains and Observable Ratios:\\
Cross-Ratios and the Field of Physical Values}}

\author{Matthew Long \\
\textit{The YonedaAI Collaboration} \\
\textit{YonedaAI Research Collective} \\
Chicago, IL \\
\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{05 July 2026}

\begin{document}
\maketitle

\begin{abstract}
We open a modular research library whose governing thesis is that \emph{a Goncharov-style
Lie coalgebra is a bookkeeping system for how physical observables decompose into
irreducible informational constituents}. This paper is Rung~I of the ladder
$\mathrm{I}\to\mathrm{II}\to\mathrm{III}\to\mathrm{IV}\to\mathrm{V}\to\text{Synthesis}$;
it constructs the ground floor on which the entire apparatus rests. We treat a field $\F$
as the \emph{kinematic (coordinate) domain} of a physical process, its multiplicative group
$\Fx$ as the group of nonzero scales, ratios, and dimensionless observable parameters, and
the cross-ratio of four points on $\PP^1(\F)$ as the paradigm of a
$\PGL_2$-invariant --- and hence frame-independent --- observable. We prove that the
cross-ratio is a complete invariant of an ordered four-tuple of distinct points
(Möbius invariance, \Cref{prop:mobius}) and that it identifies the four-point kinematic
moduli space $\mathcal{M}_{0,4}$ with the thrice-punctured projective line
$\PP^1\setminus\{0,1,\infty\}$ (\Cref{thm:m04}). This last fact is the first concrete hand-off
of the ladder: the ``domain of observable values'' for four-point kinematics is
\emph{exactly} the analytic domain on which the classical polylogarithm $\Li_n$ of
Rung~II is single-valued away from its branch points. We record, as a forward pointer,
the motivic fact that $\Fx\otimes\Q$ is canonically the group of weight-one primitives
$\Ext^1_{\MTM(\F)}(\Q(0),\Q(1))$ of the coalgebra built in Rung~IV, so that Rung~I's raw
ratios are literally the irreducible weight-one building blocks of the whole hierarchy.
Throughout, we apply a math\,$\leftrightarrow$\,physics dictionary and a three-valued
epistemic status system (S: standard mathematics; H: strong heuristic representation;
P: speculative ontology) verbatim to every translation entry, so that the reader can see
at a glance which claims are theorems and which are interpretive scaffolding. The emergent
property established at this rung is \textbf{a disciplined domain of observable values}: a
gauge-reduced arena of ratios, scales, and dimensionless invariants on which every later
construction of the library is built.
\end{abstract}

\tableofcontents

\section{Introduction}
\label{sec:intro}

\subsection{The governing perspective}
\label{sec:perspective}

A physical observable --- a scattering amplitude, a Feynman integral, a period, an entropy
--- is here treated as the \emph{numerical realization} of a deeper, pre-numerical,
structured object. The question ``what is this observable made of?'' is answered not by
further computation but by a decomposition law: a coproduct or cobracket that exposes the
observable's primitive, irreducible constituents (its cuts, discontinuities, and
factorization channels). The organizing slogans of the library, which recur in every paper
of the series, are:
\begin{quote}
\begin{tabular}{l}
$\text{observable} = \Real(\text{motivic information})$\\[2pt]
$\text{coalgebra} = \text{grammar of physical decomposition}$\\[2pt]
Physics observes numerical shadows of deeper motivic structures.\\[2pt]
Physical reality is the realization layer of structured mathematical information.
\end{tabular}
\end{quote}
The thesis in one sentence: \emph{a Goncharov-style Lie coalgebra is not merely a formal
algebraic object; it is a bookkeeping system for how physical quantities break apart into
irreducible informational constituents.} Making that sentence precise, and proving pieces
of it, is the work of the whole library. The present paper builds the arena in which the
observables to be decomposed actually live.

\subsection{A modular, not unified, framework}
\label{sec:modular}

This library is deliberately \textbf{modular}. It is not a single grand unified construction
but a ladder of standalone, individually defensible papers, each of which composes with its
neighbour to add exactly one emergent structural property that the level below cannot express
on its own. \Cref{tab:ladder} records the five rungs and the synthesis that recomposes them.

\begin{table}[t]
\centering
\small
\begin{tabular}{@{}p{0.055\linewidth}p{0.30\linewidth}p{0.55\linewidth}@{}}
\hline
\textbf{Rung} & \textbf{New structure} & \textbf{Emergent property} \\
\hline
I & Field $\F$, group $\Fx$, cross-ratios, moduli $\Conf_n(\PP^1)=\Mzn$ & \emph{A disciplined domain of observable values} --- the raw arena of ratios, scales, and dimensionless invariants \\[4pt]
II & $\Li_n(x)$, iterated integrals, weight/depth grading, the symbol & \emph{Transcendental depth $=$ loop order} --- special functions whose complexity tracks physical complexity \\[4pt]
III & Motives $\Mot(X)$, realizations, comparison isomorphism, mixed Tate motives & \emph{The pre-numerical object behind measurement} --- the transcendental numbers of Rung~II are periods \\[4pt]
IV & Hopf algebra of motivic periods, coproduct $\Delta$, cobracket $\delta$, $\Lg(\F)$ & \emph{The decomposition law of observables} --- coalgebraic anatomy terminating at weight-one primitives \\[4pt]
V & Regulator maps, Deligne--Beilinson cohomology, period pairing $\int_\Gamma\omega$ & \emph{Passage from motive to measurable real number} \\[4pt]
Synth. & Recomposition into $\text{observable}=\per(\text{motive})$ & \emph{Measurement as the closure of the ladder} \\
\hline
\end{tabular}
\caption{The modular ladder. Each rung is standalone; composition creates the emergent
property in the right-hand column. This paper is Rung~I.}
\label{tab:ladder}
\end{table}

\subsection{This paper's place in the ladder}
\label{sec:place}

Rung~I is the ground floor. Before one can ask how an amplitude decomposes, one must say
precisely \emph{what an amplitude is a function of}: what values its arguments may take, what
redundancies (frame or gauge choices) those arguments carry, and which combinations of them
are honest, frame-independent observables. We answer this by identifying:
\begin{itemize}
\item the \emph{field} $\F$ as the domain of allowed values of a physical parameter;
\item the \emph{multiplicative group} $\Fx=\F\setminus\{0\}$ as the group of nonzero scales
      and ratios;
\item the \emph{cross-ratio} as the universal $\PGL_2$-invariant of four marked points, and
      hence the model of a dimensionless, scale-free observable;
\item the \emph{moduli space} $\Conf_n(\PP^1)=\Mzn$ as the space of physically distinct
      $n$-particle kinematic configurations.
\end{itemize}
The emergent property we establish is \textbf{a disciplined domain of observable values}:
``domain'' because it is where the arguments of every later function live; ``disciplined''
because the $\PGL_2$-quotient removes the labelling redundancy and leaves exactly the
invariant ratios, and because --- as \Cref{thm:m04} shows --- the resulting arena is
\emph{precisely} the analytic domain the next rung requires.

\subsection{Standalone-library discipline}
\label{sec:standalone}

This project is self-contained. All citations are to the external mathematical and physical
literature listed in the references; no sibling project is cited, linked, or relied upon.
The reader needs only the standard background in field theory, projective geometry, and
scattering amplitudes recalled in \Cref{sec:framework}.

\subsection{Outline}
\Cref{sec:dictionary} fixes the math\,$\leftrightarrow$\,physics dictionary, the S/H/P
epistemic status system, and the master formulas that recur across the library.
\Cref{sec:framework} recalls fields, multiplicative groups, the projective line, and the
Möbius action. \Cref{sec:crossratio} proves Möbius invariance of the cross-ratio and the
trivialization of $\mathcal{M}_{0,4}$. \Cref{sec:moduli} treats configuration spaces and their
boundary structure. \Cref{sec:weightone} records the motivic role of $\Fx$ as weight-one
classifying data. \Cref{sec:dict-table} gives the topic-specific dictionary.
\Cref{sec:worked} works the four-point cross-ratio as an amplitude's domain, and
\Cref{sec:higher} treats higher-point domains via cluster coordinates, the positive
Grassmannian, and the scattering equations. \Cref{sec:results,sec:discussion,sec:conclusion}
collect results, discuss limitations and open problems, and conclude.

\section{The Dictionary, the Status System, and the Master Formulas}
\label{sec:dictionary}

\subsection{The math\,$\leftrightarrow$\,physics dictionary}
\label{sec:the-dictionary}

Every paper in this library reproduces, verbatim, the seed translation table of
\Cref{tab:dictionary}. It is the interface between the mathematical objects (left column) and
their proposed physical readings (right column). Later sections refine it with topic-specific
entries; those refinements never replace the seed table.

\begin{table}[t]
\centering
\small
\begin{tabular}{@{}ll@{}}
\hline
\textbf{Mathematics} & \textbf{Physical representation} \\
\hline
Field $\F$ & Kinematic/coordinate domain of possible values \\
Element of $\Fx$ & Ratio, cross-ratio, scale, observable parameter \\
Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
Period & Measurable physical number obtained from geometry \\
Motive & Pre-numerical informational object behind the measurement \\
Lie algebra & Infinitesimal symmetry / generator structure \\
Lie coalgebra & Decomposition law of observables \\
Cobracket $\delta$ & Factorization channel, cut, boundary, or information split \\
Weight grading & Complexity depth / loop order / transcendental depth \\
Primitive element & Irreducible informational unit \\
Coproduct & Full hierarchical decomposition \\
Regulator map & Passage from motivic object to physical real number \\
Hodge/de Rham realization & Analytic form seen by calculation \\
Betti realization & Topological/path/integration-cycle form \\
Period pairing & Physical observable as pairing of form and cycle \\
\hline
\end{tabular}
\caption{The seed math\,$\leftrightarrow$\,physics dictionary, reproduced verbatim in every
paper of the library.}
\label{tab:dictionary}
\end{table}

\subsection{The epistemic status system (S/H/P)}
\label{sec:shp}

The dictionary mixes rigorous mathematics with interpretive proposals of varying boldness.
To keep the two apart we tag \emph{every} dictionary entry and \emph{every} claim with one of
three status labels, following \Cref{tab:shp}.

\begin{table}[t]
\centering
\small
\begin{tabular}{@{}c p{0.30\linewidth} p{0.46\linewidth}@{}}
\hline
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
\hline
\textbf{S} & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\
\textbf{H} & Strong heuristic representation-dictionary entry & Motive as ``functional essence''; cobracket as ``factorization channel'' \\
\textbf{P} & Speculative philosophical ontology & Physical reality as motivic-categorical realization; a universal cosmic Galois group acting on all amplitudes \\
\hline
\end{tabular}
\caption{The three-valued epistemic status system. Composite labels S/H and H/P occur where an
entry is standard as pure mathematics but heuristic or speculative in its physical reading.}
\label{tab:shp}
\end{table}

Composite labels \textbf{S/H} and \textbf{H/P} occur where an entry is standard as pure
mathematics but heuristic or speculative in its physical reading. We preserve composite labels
wherever they occur.

\begin{remark}[Status monotonicity]
\label{rem:monotone}
If two representation entries or theorems compose, the status of the composite is the minimum
under the order $\mathrm{S}<\mathrm{H}<\mathrm{P}$: a chain of translations is only as reliable
as its weakest link. A \textbf{P}-labelled step cannot be upgraded to \textbf{S} merely by
composing it with otherwise-rigorous results. This rule is used silently throughout the
library and explicitly in the synthesis paper's epistemic audit.
\end{remark}

\subsection{Master formulas}
\label{sec:master}

The following notation is fixed for the whole library; only the first two lines are used
substantively in this paper, but all are recorded so the reader can see where Rung~I feeds:
\begin{align}
\text{observable} &= \Real(\text{abstract structure}) &&\text{(compressed master slogan)}\label{eq:master1}\\
\mathcal{A} &= \per(\Am) &&\text{(amplitude $=$ period of motivic amplitude)}\label{eq:master2}\\
\Delta(\Am) &= \textstyle\sum_i \Am_{i,1}\otimes \Am_{i,2} &&\text{(coproduct / full decomposition)}\label{eq:master3}\\
\delta &: \Lg(\F) \to \textstyle\bigwedge^2 \Lg(\F) &&\text{(cobracket / primitive split)}\label{eq:master4}\\
\per(\Pi) &= \textstyle\int_\Gamma \omega,\quad \Pi=(X,D,\omega,\Gamma) &&\text{(period pairing)}\label{eq:master5}
\end{align}
Here $\F$ is a field (typically a number field, or a field of kinematic invariants),
$\Fx$ its multiplicative group; $\Am$ is a pre-numerical element of a Hopf algebra $\Hopf$
of motivic periods; and $\Lg(\F)=\bigoplus_{n\ge1}\Lg(\F)_n$ is the Goncharov Lie coalgebra
of primitives, graded by weight $n$. Rung~I is responsible for the objects $\F$ and $\Fx$
appearing in \eqref{eq:master2} and, as \Cref{sec:weightone} explains, for the weight-one
piece $\Lg(\F)_1$ of \eqref{eq:master4}.

\section{Mathematical Framework: Fields, Ratios, and the Projective Line}
\label{sec:framework}

\subsection{Fields as kinematic domains}

\begin{definition}[Kinematic domain, status \textbf{S/H}]
\label{def:kinematic}
For a physical process with $n$ particles, the \emph{kinematic domain} is the field (or
function field) $\F$ generated by the independent Lorentz-invariant combinations of the
momenta --- masses, Mandelstam invariants $s_{ij}=(p_i+p_j)^2$, momentum-twistor brackets ---
subject to momentum conservation and the on-shell constraints. The translation ``physical
parameter $\mapsto$ element of $\F$'' is status \textbf{S/H}: the algebra of invariants is a
standard object (\textbf{S}); its reading as ``the domain of everything the process could be a
function of'' is a heuristic framing (\textbf{H}).
\end{definition}

Concretely, $\F$ ranges over $\Q$, a number field, $\R$, $\C$, or a field of rational functions
of kinematic invariants, depending on the arithmetic or analytic question at hand. The choice
of $\F$ is itself physical data: working over $\Q$ isolates the arithmetic content (which
periods and multiple zeta values can appear), while working over a function field isolates the
analytic dependence on kinematics.

\subsection{The multiplicative group as observable ratios}

\begin{definition}[The scale group $\Fx$, status \textbf{S/H}]
\label{def:fx}
The multiplicative group $\Fx=\F\setminus\{0\}$ is the group of nonzero scales, ratios, and
dimensionless observable parameters. An element $x\in\Fx$ is read as an energy ratio, a mass
ratio, a coupling ratio, or --- most importantly for this paper --- a cross-ratio.
\end{definition}

The distinction between $\F$ and $\Fx$ is not pedantry. Physics is largely a science of
\emph{ratios}: a bare scale carries units and depends on a choice of reference, but a ratio of
two like quantities is a pure number, comparable across experiments. The passage from $\F$ to
$\Fx$ is the first act of the ``discipline'' promised in the title. In \Cref{sec:weightone}
we shall see that $\Fx\otimes\Q$ is not merely a convenient group but is \emph{exactly} the
space of irreducible weight-one informational units of the entire library.

\subsection{The projective line and the Möbius group}

Let $\PP^1(\F)=\F\cup\{\infty\}$ be the projective line over $\F$, i.e.\ the set of
$\F$-points of $\PP^1$, with homogeneous coordinates $[x_0:x_1]$ and affine chart
$x=x_1/x_0$. The group $\GL_2(\F)$ acts on $\PP^1(\F)$ through its quotient
$\PGL_2(\F)=\GL_2(\F)/\F^{\times}$ by \emph{Möbius (fractional linear) transformations}
\begin{equation}
g\cdot x = \frac{ax+b}{cx+d},\qquad
g=\begin{pmatrix} a & b \\ c & d\end{pmatrix},\quad ad-bc\neq 0,
\label{eq:mobius}
\end{equation}
with the usual conventions $g\cdot\infty = a/c$ and $g\cdot(-d/c)=\infty$.

\begin{lemma}[Simple transitivity on triples, status \textbf{S}]
\label{lem:triples}
$\PGL_2(\F)$ acts simply transitively on ordered triples of distinct points of $\PP^1(\F)$.
Equivalently: given two ordered triples of distinct points there is a \emph{unique}
Möbius transformation carrying the first to the second.
\end{lemma}

\begin{proof}
It suffices to show that for any ordered triple $(a,b,c)$ of distinct points there is a unique
$g\in\PGL_2(\F)$ with $g(a)=0$, $g(b)=1$, $g(c)=\infty$; composing one such map with the
inverse of another then carries any triple to any other, uniquely. Existence: the map
\begin{equation}
h(x) = \frac{(x-a)(b-c)}{(x-c)(b-a)}
\label{eq:standard-mobius}
\end{equation}
is Möbius (its matrix has nonzero determinant because $a,b,c$ are distinct) and satisfies
$h(a)=0$, $h(b)=1$, $h(c)=\infty$ by direct substitution. Uniqueness: if $g_1,g_2$ both
carry $(a,b,c)$ to $(0,1,\infty)$, then $g_2 g_1^{-1}$ fixes $0,1,\infty$; a Möbius
transformation fixing three distinct points is the identity, because
$g\cdot x=x$ becomes $cx^2+(d-a)x-b=0$, a nonzero polynomial of degree $\le 2$ unless
$b=c=0$ and $a=d$, i.e.\ unless $g$ is the identity in $\PGL_2$. Hence $g_1=g_2$.
\end{proof}

\Cref{lem:triples} is the algebraic engine behind every statement of this paper: three points
can always be sent to the canonical triple $(0,1,\infty)$, and the fourth point's image is then
a complete invariant. That invariant is the cross-ratio.

\section{Cross-Ratios and Möbius Invariance}
\label{sec:crossratio}

\subsection{The cross-ratio}

\begin{definition}[Cross-ratio, status \textbf{S}]
\label{def:crossratio}
The \emph{cross-ratio} of an ordered four-tuple $(x_1,x_2,x_3,x_4)$ of points of $\PP^1(\F)$,
with $x_1,x_2,x_3,x_4$ pairwise distinct, is
\begin{equation}
\cross{x_1,x_2,x_3,x_4} \;=\; \frac{(x_1-x_3)(x_2-x_4)}{(x_1-x_4)(x_2-x_3)} \;\in\; \Fx,
\label{eq:crossratio}
\end{equation}
with the standard conventions for the value at $\infty$ obtained by cancelling the two factors
containing $\infty$.
\end{definition}

The cross-ratio lands in $\Fx$ precisely because the four points are distinct: numerator and
denominator are then both nonzero. It is the physical archetype of a \emph{dimensionless}
observable --- it is unchanged under a common rescaling $x_i\mapsto \lambda x_i$ and, more
strongly, under the full Möbius group.

\subsection{Möbius invariance}

\begin{proposition}[Möbius invariance of the cross-ratio, status \textbf{S}]
\label{prop:mobius}
For every $g\in\PGL_2(\F)$ and every four-tuple of distinct points,
\[
\cross{g x_1, g x_2, g x_3, g x_4} = \cross{x_1,x_2,x_3,x_4}.
\]
\end{proposition}

\begin{proof}
Write $g\cdot x=(ax+b)/(cx+d)$ with $ad-bc\neq 0$. A direct computation gives, for all $i,j$,
\begin{equation}
g x_i - g x_j
= \frac{ax_i+b}{cx_i+d}-\frac{ax_j+b}{cx_j+d}
= \frac{(ad-bc)\,(x_i-x_j)}{(cx_i+d)(cx_j+d)} .
\label{eq:diff}
\end{equation}
Substitute \eqref{eq:diff} into the four differences of the cross-ratio
\eqref{eq:crossratio}. Each factor $(cx_i+d)$ appears once in a numerator difference (through
$gx_i-gx_j$) and once in a denominator difference (through $gx_i-gx_k$), because each index
$i\in\{1,2,3,4\}$ occurs exactly once in the two numerator factors and exactly once in the two
denominator factors of \eqref{eq:crossratio}. Hence all four factors $(cx_i+d)$ cancel. The
factor $(ad-bc)$ appears twice in the numerator and twice in the denominator, so the two copies
cancel as well. What remains is exactly $\cross{x_1,x_2,x_3,x_4}$.
\end{proof}

\begin{remark}[Physical reading, status \textbf{S/H}]
\label{rem:dual-conformal}
In the amplitudes literature, Möbius (more precisely, dual-conformal) invariance is the
statement that a physical observable does not depend on the redundant labelling of an on-shell
kinematic configuration. \Cref{prop:mobius} is the exact mathematical content of that physical
principle for four marked points: the cross-ratio is the honest, frame-independent datum, while
the individual coordinates $x_i$ carry gauge redundancy. Status \textbf{S} as mathematics;
the identification ``$\PGL_2$ redundancy $=$ physical frame choice'' is the \textbf{H} overlay.
\end{remark}

\subsection{The anharmonic group}
\label{sec:anharmonic}

The cross-ratio depends on the \emph{ordering} of the four points. Permuting the four
arguments produces at most six distinct values, generated by $r\mapsto 1/r$ and
$r\mapsto 1-r$:
\begin{equation}
\Bigl\{\, r,\ \tfrac{1}{r},\ 1-r,\ \tfrac{1}{1-r},\ \tfrac{r}{r-1},\ \tfrac{r-1}{r}\,\Bigr\}.
\label{eq:anharmonic}
\end{equation}

\begin{lemma}[The anharmonic action, status \textbf{S}]
\label{lem:anharmonic}
The symmetric group $S_4$ acts on the cross-ratio of an ordered four-tuple through its quotient
$S_4/V_4\cong S_3$, where $V_4$ is the Klein four-group; the resulting $S_3$-action on
$\PP^1\setminus\{0,1,\infty\}$ is generated by the involutions $r\mapsto 1/r$ and
$r\mapsto 1-r$ and has orbit \eqref{eq:anharmonic}.
\end{lemma}

\begin{proof}
The Klein four-group $V_4\subset S_4$ of double transpositions fixes the cross-ratio: e.g.\
the swap $(x_1 x_2)(x_3 x_4)$ replaces \eqref{eq:crossratio} by
$\frac{(x_2-x_4)(x_1-x_3)}{(x_2-x_3)(x_1-x_4)}=r$, and similarly for the other two nontrivial
elements. Hence the action factors through $S_4/V_4\cong S_3$. The transposition
$(x_3 x_4)$ sends $r\mapsto 1/r$ and $(x_2 x_3)$ sends $r\mapsto 1-r$; these two involutions
generate a dihedral group of order six acting as \eqref{eq:anharmonic}, and one checks the six
values are distinct for generic $r$.
\end{proof}

The two exceptional orbits are physically and arithmetically meaningful. The
\emph{harmonic} values $r\in\{-1,2,\tfrac12\}$ form an orbit of size three (each fixed by one
of the three transpositions), and the \emph{equianharmonic} values --- the two primitive sixth
roots of unity $r=e^{\pm i\pi/3}$, i.e.\ the roots of $r^2-r+1=0$, each fixed by the order-three
element $r\mapsto 1/(1-r)$ --- form an orbit of size two. These are the fixed configurations of
the anharmonic symmetry and are exactly the points where the associated elliptic curve
$y^2=x(x-1)(x-r)$ acquires extra automorphisms --- a foreshadowing of the non-Tate boundary
that the library encounters at Rung~III/IV.

\subsection{The cross-ratio generates the field of invariants}
\label{sec:generates}

Möbius invariance (\Cref{prop:mobius}) shows the cross-ratio is \emph{an} invariant; the
following shows it is essentially the \emph{only} one, so that ``dimensionless four-point
observable'' and ``function of the cross-ratio'' are synonymous.

\begin{proposition}[Completeness of the cross-ratio, status \textbf{S}]
\label{prop:generates}
Let $\F$ be infinite. The field of $\PGL_2(\F)$-invariant rational functions of four ordered
distinct points of $\PP^1$ is the rational function field $\F\bigl(r(x_1,x_2,x_3,x_4)\bigr)$
generated by the single cross-ratio. Equivalently, a rational function
$\varphi(x_1,x_2,x_3,x_4)$ is Möbius-invariant if and only if $\varphi=\psi\circ r$ for a
rational function $\psi$ of one variable.
\end{proposition}

\begin{proof}
The ``if'' direction is \Cref{prop:mobius}. Conversely, the configuration space
$\Conf_4(\PP^1)$ has dimension $4-3=1$ and, by \Cref{thm:m04}, is isomorphic to
$\PP^1\setminus\{0,1,\infty\}$ with coordinate $r$. A $\PGL_2$-invariant rational function
descends to a rational function on this one-dimensional quotient, i.e.\ to a rational function
of $r$; and every rational function of $r$ pulls back to an invariant. Hence the invariant field
is $\F(r)$. (Concretely: use \Cref{lem:triples} to fix $(x_2,x_3,x_4)=(1,0,\infty)$, so that an
invariant $\varphi$ is determined by its restriction to the slice, a rational function of the
single remaining coordinate $x_1=r$.)
\end{proof}

\begin{example}[A numerical cross-ratio and its anharmonic orbit, status \textbf{S}]
\label{ex:numeric}
Take $\F=\Q$ and the four points $(x_1,x_2,x_3,x_4)=(3,1,0,\infty)\in\PP^1(\Q)$. Cancelling the
two factors containing $\infty$ in \eqref{eq:crossratio} gives
\[
r(3,1,0,\infty)=\frac{(3-0)}{(1-0)}=3 .
\]
Its anharmonic orbit \eqref{eq:anharmonic} is
\[
\Bigl\{\,3,\ \tfrac13,\ -2,\ -\tfrac12,\ \tfrac32,\ \tfrac23\,\Bigr\},
\]
the six values obtained by reordering the four points; all lie in $\Q^{\times}\setminus\{1\}$, as
\Cref{thm:m04} requires. Each is the image of one of the six orderings under a single
Möbius normalization, and any $\PGL_2(\Q)$-invariant rational function of the four points is,
by \Cref{prop:generates}, a rational function of the single value $3$.
\end{example}

\subsection{The four-point moduli space}
\label{sec:m04}

\begin{definition}[Configuration space, status \textbf{S}]
\label{def:conf}
For $n\ge 3$ let
\[
\Conf_n(\PP^1) \;:=\; \bigl\{(x_1,\dots,x_n)\in(\PP^1)^n : x_i\neq x_j \text{ for } i\neq j\bigr\}\big/\PGL_2 ,
\]
the moduli space of $n$ ordered distinct marked points on the projective line modulo the
diagonal Möbius action. It is smooth of dimension $n-3$ and coincides with the moduli space
$\Mzn$ of genus-zero curves with $n$ marked points.
\end{definition}

\begin{theorem}[The cross-ratio trivializes $\mathcal{M}_{0,4}$, status \textbf{S}]
\label{thm:m04}
The map
\[
z:\ \Conf_4(\PP^1)\longrightarrow \PP^1\setminus\{0,1,\infty\},\qquad
(x_1,x_2,x_3,x_4)\longmapsto \cross{x_1,x_2,x_3,x_4},
\]
is an isomorphism. Equivalently, every ordered four-tuple of distinct points is
$\PGL_2$-equivalent to $(\lambda,1,0,\infty)$ for a unique $\lambda\in\F\setminus\{0,1\}$, and
$\lambda=\cross{x_1,x_2,x_3,x_4}$.
\end{theorem}

\begin{proof}
By \Cref{lem:triples} there is a unique $g\in\PGL_2(\F)$ with $g(x_2)=1$, $g(x_3)=0$,
$g(x_4)=\infty$; explicitly $g$ is the map \eqref{eq:standard-mobius} with $(a,b,c)=(x_3,x_2,x_4)$
in the roles of $(a,b,c)$ there, i.e.
\[
g(x)=\frac{(x-x_3)(x_2-x_4)}{(x-x_4)(x_2-x_3)} .
\]
Direct substitution gives $g(x_2)=1$, $g(x_3)=0$, $g(x_4)=\infty$ and
\[
g(x_1)=\frac{(x_1-x_3)(x_2-x_4)}{(x_1-x_4)(x_2-x_3)}=\cross{x_1,x_2,x_3,x_4}=:\lambda .
\]
Thus $(x_1,x_2,x_3,x_4)\sim(\lambda,1,0,\infty)$. By \Cref{prop:mobius} the value $\lambda$ is a
$\PGL_2$-invariant, hence descends to $\Conf_4(\PP^1)$; and it determines the configuration
uniquely, since the normalized representative $(\lambda,1,0,\infty)$ is recovered from
$\lambda$. Finally $\lambda\neq 0,1,\infty$ exactly when the four points remain distinct: one
computes directly from \eqref{eq:crossratio} that $\lambda=\infty\iff x_1=x_4$ or $x_2=x_3$;
$\lambda=0\iff x_1=x_3$ or $x_2=x_4$; and $\lambda=1\iff x_1=x_2$ or $x_3=x_4$ (the last from
$(x_1-x_3)(x_2-x_4)=(x_1-x_4)(x_2-x_3)$, which simplifies to $(x_1-x_2)(x_3-x_4)=0$). Therefore
$z$ is a bijection onto $\PP^1\setminus\{0,1,\infty\}$, and it is an isomorphism of varieties
because it and its inverse (normalize, read off $\lambda$) are given by rational maps.
\end{proof}

\begin{remark}[The first hand-off of the ladder, status \textbf{S/H}]
\label{rem:handoff}
\Cref{thm:m04} says the ``domain of observable values'' for a four-point kinematic
configuration is \emph{exactly} $\PP^1\setminus\{0,1,\infty\}$. This is precisely the domain on
which the classical polylogarithm $\Li_n(z)$ and its relatives are single-valued and
holomorphic away from branch points at $0,1,\infty$. Rung~I therefore does not merely supply
``some field''; it supplies the \emph{specific punctured domain} that Rung~II's special
functions are functions of. The three punctures are not arbitrary: they are the three ways two
of the four marked points can collide, i.e.\ the three boundary components of the compactified
moduli space, and --- physically --- the three degeneration channels of the configuration.
Status \textbf{S} as the geometric statement; the reading of the punctures as physical
thresholds is \textbf{S/H}.
\end{remark}

\begin{figure}[t]
\centering
\begin{tikzcd}[column sep=large, row sep=large]
\Conf_4(\PP^1)=\mathcal{M}_{0,4}
  \arrow[r, "z\,=\,\text{cross-ratio}", "\sim"'] &
\PP^1\setminus\{0,1,\infty\}
  \arrow[d, "\text{domain of }\Li_n"] \\
\text{4-point kinematics}
  \arrow[u, "\text{gauge-fix }\PGL_2"] &
\text{Rung II: }\Li_n(z),\ \text{iterated integrals}
\end{tikzcd}
\caption{The cross-ratio identifies the gauge-reduced four-point kinematic moduli space with
the thrice-punctured line, which is exactly the domain handed to Rung~II.}
\label{fig:handoff}
\end{figure}

\section{Configuration Spaces and the Geometry of Marked Points}
\label{sec:moduli}

\subsection{Coordinates on $\mathcal{M}_{0,n}$}

For $n>4$ the moduli space $\Mzn$ has dimension $n-3>1$, and a single cross-ratio no longer
coordinatizes it. Instead its coordinate ring is generated by cross-ratios of four-element
subsets of the $n$ marked points. Fixing three of the points to $(0,1,\infty)$ via
\Cref{lem:triples} leaves $n-3$ free points, and the $n-3$ cross-ratios
\begin{equation}
u_i \;=\; \cross{x_i, x_1, x_2, x_3},\qquad i=4,\dots,n,
\label{eq:simplicial}
\end{equation}
give a system of coordinates realizing $\Mzn$ as an open subvariety of $(\PP^1\setminus\{0,1,\infty\})^{\,n-3}$
cut out by the conditions that the free points remain distinct from one another. These are the
\emph{dihedral} or \emph{simplicial} coordinates familiar from the moduli-space description of
tree-level string and field-theory amplitudes.

\subsection{Compactification and boundary divisors}

The Deligne--Mumford compactification $\overline{\mathcal{M}}_{0,n}$ adds a normal-crossings
boundary divisor whose components are indexed by the ways the marked points can collide into
stable nodal configurations. Each boundary component corresponds to a partition of the marked
points into two clusters of size $\ge 2$ --- geometrically, a bubbling-off of a component of the
curve.

\begin{remark}[Boundaries as factorization channels, status \textbf{S/H}]
\label{rem:boundaries}
Physically, a boundary divisor of $\overline{\mathcal{M}}_{0,n}$ is a \emph{factorization
channel}: the degeneration in which a subset of external legs becomes collinear/on-shell, so
that the amplitude factorizes into a product of lower-point amplitudes glued along an internal
line. This is the geometric origin of the dictionary entry ``cobracket $\delta$ $\leftrightarrow$
factorization channel, cut, boundary, or information split.'' At Rung~I this correspondence is
purely geometric (\textbf{S}); its promotion to a statement about the coalgebra's cobracket is
Rung~IV's task, and its universality across all amplitudes is heuristic (\textbf{H}). We flag
here, as a forward pointer, the conjecture that the tree of boundary/residue degenerations of a
positive geometry matches the tree of iterated coactions of Rung~IV --- one of the sharpest
open problems the library raises.
\end{remark}

\begin{example}[The pentagon $\mathcal{M}_{0,5}$, status \textbf{S}]
\label{ex:m05}
The space $\mathcal{M}_{0,5}$ is two-dimensional. Fixing $(x_1,x_2,x_3)=(0,1,\infty)$ leaves two
free points $x_4,x_5$, coordinatized by the pair of cross-ratios $(u,v)$ from
\eqref{eq:simplicial}. Its compactification $\overline{\mathcal{M}}_{0,5}$ is a del Pezzo surface
of degree five, and one must keep two different objects distinct.
\begin{itemize}
\item \emph{The complex algebraic boundary.} The boundary divisor of the complex surface
$\overline{\mathcal{M}}_{0,5}$ consists of exactly \emph{ten} irreducible components, one for
each of the ten ways to split five marked points into a pair and a triple. Every one of these ten
components is a $(-1)$-curve (each isomorphic to $\overline{\mathcal{M}}_{0,4}\cong\PP^1$), hence
one-dimensional; they meet pairwise in fifteen points, the maximally degenerate (doubly nodal)
configurations. There are no ``vertices'' in the algebraic boundary --- only curves and their
$15$ intersection points.
\item \emph{The real positive geometry.} The totally-positive part
$\overline{\mathcal{M}}_{0,5}(\R)_{\ge 0}$ is a distinct, and combinatorially smaller, object: the
Stasheff associahedron $K_4$, i.e.\ a pentagon. Its boundary has \emph{five} edges (dimension one),
one for each cyclically adjacent pair-partition, and \emph{five} vertices (dimension zero), one for
each maximal degeneration where two adjacent partitions coincide. The pentagon is the real
positive shadow of the ten-curve complex boundary; a one-dimensional boundary curve of the complex
surface is not the same thing as a zero-dimensional vertex of the real pentagon.
\end{itemize}
Either way, the boundary combinatorics carry exactly the five-term relation for the dilogarithm,
which reappears at Rung~II as the fundamental functional equation of $\Li_2$ and at Rung~IV as the
defining relation of the Bloch group. Thus even the ground-floor geometry of Rung~I already
encodes the connective tissue of the whole library.
\end{example}

\section{$\Fx$ as Weight-One Motivic Classifying Data}
\label{sec:weightone}

We now record the precise sense in which Rung~I's raw ratios $\Fx$ are not merely inputs but are
the irreducible weight-one building blocks of the entire coalgebraic edifice erected at Rung~IV.
The following statement is proved in full at Rung~III/IV; we quote it here as a forward pointer
because it is the arithmetic justification for calling $\Fx$ the ``ground floor.''

\begin{proposition}[$\Fx$ as weight-one classifying data, status \textbf{S} as mathematics]
\label{prop:weightone}
There is a canonical isomorphism
\begin{equation}
\Ext^1_{\MTM(\F)}\bigl(\Q(0),\Q(1)\bigr)\;\cong\;\Fx\otimes\Q ,
\label{eq:ext1}
\end{equation}
under which the extension class attached to $x\in\Fx$ has period $\log x$. Consequently the
weight-one part of the Goncharov Lie coalgebra satisfies $\Lg(\F)_1\cong\Fx\otimes\Q$, and every
weight-one primitive is the class of a Kummer motive $H^1(\Gm,\{1,x\})$.
\end{proposition}

We do not reprove \eqref{eq:ext1} here --- it belongs to the mixed-Tate machinery of Rung~III
--- but we stress its meaning for the present rung. The multiplicative group $\Fx$ that
\Cref{def:fx} introduced as ``observable ratios'' turns out to be, after tensoring with $\Q$,
\emph{literally} the space $\Lg(\F)_1$ of irreducible weight-one informational units. Every
higher-weight element of the coalgebra is cogenerated, via iterated cobrackets, from these
weight-one primitives (this is the structural anchor theorem of Rung~IV). In the language of the
dictionary:

\begin{remark}[Status of the ``ground floor'' reading]
\label{rem:groundfloor}
The isomorphism \eqref{eq:ext1} is status \textbf{S} as pure mathematics. The physical reading
--- ``the domain of observable ratios is the ground floor of the whole informational hierarchy,
and all amplitude complexity is generated by iterating single cuts of logarithmic building
blocks'' --- is status \textbf{H}. By \Cref{rem:monotone} (status monotonicity), any downstream
claim that composes this heuristic with the rigorous \eqref{eq:ext1} inherits status \textbf{H}.
\end{remark}

\begin{figure}[t]
\centering
\begin{tikzcd}[column sep=huge, row sep=small]
x\in\Fx \arrow[r, mapsto] & {[H^1(\Gm,\{1,x\})]}\in\Ext^1(\Q(0),\Q(1)) \arrow[r, "\per"] & \log x\in\C
\end{tikzcd}
\caption{The weight-one hand-off: a ratio $x\in\Fx$ is the period datum of a Kummer motive, whose
period is $\log x$. This is the base case of the entire realization pipeline
$\mathcal{A}=\per(\Am)$.}
\label{fig:kummer}
\end{figure}

\section{The Topic-Specific Dictionary}
\label{sec:dict-table}

\Cref{tab:topic-dict} refines the seed dictionary of \Cref{tab:dictionary} for the objects of
Rung~I, with the semantic meaning and epistemic status of each entry made explicit. It is the
translation table a reader should keep in view for the rest of the paper.

\begin{table}[t]
\centering
\small
\begin{tabular}{@{}p{0.24\linewidth}p{0.24\linewidth}p{0.34\linewidth}c@{}}
\hline
\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Semantic meaning} & \textbf{Status} \\
\hline
Field $\F$ & Kinematic or coordinate domain & Allowed values of physical parameters & S/H \\
$\Fx$ & Nonzero scales or ratios & Energies, masses, cross-ratios, coupling ratios & S/H \\
Cross-ratio & Conformal invariant & Dimensionless observable independent of scale & S \\
$\PGL_2(\F)$-action & Frame/gauge choice on 4 marked points & Redundancy in labelling identical kinematics & S \\
$\Conf_n(\PP^1)=\Mzn$ & Moduli of $n$-particle kinematic configurations & Physically distinct on-shell configurations & S \\
Cluster $\mathcal{X}$-coordinate & Natural amplitude variable & Symbol letter or physical cross-ratio & S \\
Positive Grassmannian & Positive cell geometry & On-shell amplitude combinatorics & S \\
Scattering equations (CHY) & Map from punctured-sphere moduli to kinematics & Realizes $\Mzn$ as the home of massless kinematics & S \\
\hline
\end{tabular}
\caption{Topic-specific dictionary for Rung~I, with semantic gloss and S/H/P status.}
\label{tab:topic-dict}
\end{table}

\section{Worked Example: The Four-Point Cross-Ratio as the Amplitude's Domain}
\label{sec:worked}

We now make the abstract construction concrete on the paradigmatic case of a four-point massless
amplitude, and then indicate the six-point (hexagon) generalization that produces genuine
dual-conformal cross-ratios.

\subsection{Massless four-point kinematics}

Consider four massless momenta $p_1,p_2,p_3,p_4$ with $\sum_i p_i=0$ and $p_i^2=0$. The
Mandelstam invariants
\[
s=(p_1+p_2)^2,\qquad t=(p_2+p_3)^2,\qquad u=(p_1+p_3)^2
\]
satisfy $s+t+u=\sum_i p_i^2=0$, so only two are independent, and the single dimensionless ratio
\begin{equation}
x \;=\; -\,\frac{t}{s}\;\in\;\Fx
\label{eq:mandelstam-ratio}
\end{equation}
captures all scale-free content of the configuration ($u/s=-1-t/s$ is then determined). This
$x\in\Fx$ is the four-point instance of \Cref{def:fx}'s ``observable ratio.'' It is a genuine
element of the multiplicative group of the kinematic field, and it is what any dimensionless
four-point observable can depend on.

\subsection{Dual-conformal cross-ratios at six points}

At four points there is no nontrivial dual-conformal cross-ratio built from the dual (region)
coordinates; the first appear at six points. For a six-point configuration in momentum-twistor
space, dual conformal symmetry (the $\PGL$-type redundancy of \Cref{prop:mobius}, now acting on
the dual configuration) leaves three independent cross-ratios
\begin{equation}
u_1=\frac{x_{13}^2 x_{46}^2}{x_{14}^2 x_{36}^2},\qquad
u_2=\frac{x_{24}^2 x_{15}^2}{x_{25}^2 x_{14}^2},\qquad
u_3=\frac{x_{35}^2 x_{26}^2}{x_{36}^2 x_{25}^2},
\label{eq:hexagon}
\end{equation}
the hexagon cross-ratios of Goncharov--Spradlin--Vergu--Volovich. Each $u_i\in\Fx$ is a
cross-ratio in the exact sense of \Cref{def:crossratio}: it is invariant under the dual-conformal
group, and the triple $(u_1,u_2,u_3)$ coordinatizes the reduced six-point kinematic
configuration up to residual redundancy. The six-point remainder function of planar
$\mathcal{N}=4$ super-Yang--Mills is a transcendental function on exactly this three-dimensional
domain of cross-ratios --- a Rung~II object living on a Rung~I domain.

\begin{remark}[Domain before function, status \textbf{S/H}]
\label{rem:domain-before}
The point of this example is a separation of concerns that structures the whole library.
Rung~I fixes the \emph{domain}: the amplitude is a function of the cross-ratios
\eqref{eq:mandelstam-ratio}, \eqref{eq:hexagon}, each an element of $\Fx$, on the moduli space
$\Mzn$. Which \emph{function} of that domain the amplitude equals --- a polylogarithm, an
iterated integral, an elliptic generalization --- is Rung~II's question, and how that function
\emph{decomposes} is Rung~IV's. Confusing domain with function is the standard source of
confusion in the amplitudes literature; the modular ladder keeps them apart by design.
\end{remark}

\subsection{The cross-ratio in conformal field theory}
\label{sec:cft}

The same discipline governs correlation functions in conformal field theory, and the parallel
is worth drawing because it is the oldest and cleanest instance of ``domain before function.''
Conformal invariance fixes the two- and three-point functions of primary operators completely;
the first place dynamical information can hide is the four-point function. For four scalar
primaries $\mathcal{O}_i$ of dimensions $\Delta_i$ at positions $z_i$, conformal (special
conformal $+$ translation $+$ rotation $+$ dilatation) invariance forces
\begin{equation}
\langle \mathcal{O}_1(z_1)\cdots\mathcal{O}_4(z_4)\rangle
= \frac{\mathcal{G}(u,v)}{\displaystyle\prod_{i<j} z_{ij}^{\,\Delta_i+\Delta_j-\tfrac{1}{3}\Delta}} ,
\qquad \Delta=\sum_i\Delta_i,
\label{eq:cft4pt}
\end{equation}
where the entire nontrivial content is packaged in a function $\mathcal{G}$ of the two
independent conformal cross-ratios
\begin{equation}
u=\frac{z_{12}^2 z_{34}^2}{z_{13}^2 z_{24}^2},\qquad
v=\frac{z_{14}^2 z_{23}^2}{z_{13}^2 z_{24}^2},\qquad z_{ij}=z_i-z_j .
\label{eq:cft-cross}
\end{equation}
Each of $u,v$ is a cross-ratio in the sense of \Cref{def:crossratio}, up to the anharmonic
reordering of \Cref{lem:anharmonic} and (in $d>1$ dimensions) an overall squaring: in a single
holomorphic variable $u$ is the square of the anharmonic partner $z_{12}z_{34}/(z_{13}z_{24})$
of $r(z_1,z_2,z_3,z_4)$. The pair
$(u,v)$ coordinatizes the reduced configuration exactly as the simplicial coordinates
\eqref{eq:simplicial} coordinatize $\mathcal{M}_{0,4}$ in each chiral sector. The conformal
bootstrap is then the study of which \emph{functions} $\mathcal{G}(u,v)$ are consistent ---
precisely a Rung~II-and-beyond question posed on the Rung~I domain of cross-ratios. That the
crossing equation of the bootstrap is a relation among the values of $\mathcal{G}$ at the
anharmonically-related arguments $(u,v)$, $(v,u)$, $(1/u, v/u)$ is the CFT avatar of the
anharmonic group of \Cref{lem:anharmonic}.

\begin{remark}[Status of the CFT parallel, status \textbf{S/H}]
The reduction \eqref{eq:cft4pt}--\eqref{eq:cft-cross} is textbook conformal field theory
(\textbf{S}). Its reading as ``the same modular hand-off, domain (Rung~I) before function
(Rung~II), appearing in a second corner of physics'' is the \textbf{H} overlay --- evidence that
the disciplined-domain construction is not an artefact of the amplitudes application but a
recurring pattern.
\end{remark}

\section{Higher-Point Domains: Cluster Coordinates, Positivity, and Scattering Equations}
\label{sec:higher}

\subsection{Cluster $\mathcal{X}$-coordinates}

For $n$-point amplitudes with $n>4$ the natural variables are the cluster
$\mathcal{X}$-coordinates of the relevant configuration space --- for planar
$\mathcal{N}=4$ super-Yang--Mills, of $\Conf_n(\PP^3)$ in momentum-twistor space, equivalently
of the Grassmannian $\mathrm{Gr}(4,n)$. Cluster $\mathcal{X}$-coordinates are ratios of Plücker
brackets and are precisely the higher-rank generalization of the cross-ratio: they are the
$\PGL$-invariant, positive coordinates on the configuration space, and empirically they are the
``symbol letters'' out of which the amplitude's transcendental function is spelled. For $n\le 7$
the relevant Grassmannian cluster algebras are of finite type and produce a finite symbol
alphabet; for $n=8$ the cluster algebra is of infinite type, yet a finite symbol alphabet is
still selected by the amplitude, a phenomenon that remains under active investigation.

\subsection{The positive Grassmannian}

The positive Grassmannian $\mathrm{Gr}_{\ge 0}(k,n)$ --- the locus where all Plücker
coordinates are non-negative --- is the combinatorial home of on-shell amplitude data. Its cell
decomposition (by plabic graphs / the positroid stratification) organizes the residues and
factorization channels of amplitudes, and the amplituhedron is the positive geometry whose
canonical form is the integrand of $\mathcal{N}=4$ amplitudes. For the purposes of Rung~I we
note only the structural fact: positivity is an extra piece of \emph{discipline} on the domain
of observable values --- not every point of the complex configuration space is physical, and the
positive part carves out the physical region.

\subsection{The scattering equations}

The Cachazo--He--Yuan scattering equations realize the moduli space $\Mzn$ of $n$ punctured
spheres as \emph{literally} the geometric home of massless $n$-point kinematics. The scattering
equations
\begin{equation}
E_a \;=\; \sum_{b\neq a}\frac{k_a\cdot k_b}{\sigma_a-\sigma_b} \;=\; 0,\qquad a=1,\dots,n,
\label{eq:cachazo}
\end{equation}
fix the puncture positions $\sigma_a\in\PP^1$ in terms of the on-shell momenta $k_a$, defining a
map from $\Mzn$ to kinematic space. Under this map, factorization channels of the amplitude are
in one-to-one correspondence with boundary divisors of $\overline{\mathcal{M}}_{0,n}$
(\Cref{rem:boundaries}), and the scattering-equation map restricts to a diffeomorphism between
the worldsheet associahedron in moduli space and the kinematic (ABHY) associahedron in kinematic
space. This is the sharpest realization of the Rung~I thesis: the moduli space of marked points
on $\PP^1$ is not an analogy for the kinematic domain --- through the scattering equations, it
\emph{is} the kinematic domain.

\begin{remark}[A forward pointer to Rung~IV, status \textbf{H}]
\label{rem:forward-iv}
The boundary/residue tree of $\overline{\mathcal{M}}_{0,n}$ (\Cref{rem:boundaries}) and the
iterated-coaction tree of Rung~IV are conjecturally the same combinatorial object. Proving (or
disproving) this identification in general is, to our knowledge, open, and we return to it in the
discussion. It is precisely the kind of statement whose \emph{domain} side lives at Rung~I and
whose \emph{decomposition} side lives at Rung~IV --- a concrete reason the two rungs must be kept
modular yet composable.
\end{remark}

\section{Results}
\label{sec:results}

We collect the rung's contributions.

\begin{enumerate}
\item \textbf{The observable arena is a field.} The kinematic domain of a physical process is a
field $\F$ (\Cref{def:kinematic}); dimensionless observables live in its multiplicative group
$\Fx$ (\Cref{def:fx}).
\item \textbf{Cross-ratios are the frame-independent observables.} The cross-ratio is a
$\PGL_2$-invariant (\Cref{prop:mobius}) and, via the anharmonic group (\Cref{lem:anharmonic}),
its ordered ambiguity is exactly the six-element orbit \eqref{eq:anharmonic}.
\item \textbf{The four-point domain is the thrice-punctured line.} The cross-ratio identifies
$\mathcal{M}_{0,4}$ with $\PP^1\setminus\{0,1,\infty\}$ (\Cref{thm:m04}), which is exactly the
analytic domain of the polylogarithms of Rung~II (\Cref{rem:handoff}).
\item \textbf{Higher domains have boundary structure.} The moduli spaces $\Mzn$ carry simplicial
coordinates \eqref{eq:simplicial} and Deligne--Mumford boundary divisors identified with
factorization channels (\Cref{rem:boundaries}, \Cref{ex:m05}).
\item \textbf{Ratios are weight-one primitives.} $\Fx\otimes\Q$ is canonically the weight-one
part $\Lg(\F)_1$ of the Goncharov Lie coalgebra (\Cref{prop:weightone}), so Rung~I's ratios are
the irreducible informational units of the entire library.
\item \textbf{Kinematics is genuinely moduli of marked points.} Through the scattering equations
\eqref{eq:cachazo}, $\Mzn$ is the geometric home of massless kinematics, with boundaries matching
factorization channels (\Cref{sec:higher}).
\end{enumerate}

The \emph{emergent property} of this rung is the conjunction of these facts: a
\textbf{disciplined domain of observable values} --- gauge-reduced by $\PGL_2$, organized by
cross-ratios, compactified with physically meaningful boundaries, and identified (at four
points) with precisely the punctured line the next rung needs.

\section{Discussion}
\label{sec:discussion}

\subsection{Why ``disciplined''}

The word ``disciplined'' in the emergent-property name is doing real work. A naive ``domain of
observable values'' would be the full tuple space $(\PP^1)^n$, or the space of all Mandelstam
invariants --- but these are riddled with redundancy (frame/gauge choices) and with
unphysical regions. Rung~I imposes three disciplines: (i) the $\PGL_2$-quotient removes the
labelling redundancy, leaving cross-ratios as the honest coordinates (\Cref{prop:mobius},
\Cref{thm:m04}); (ii) positivity (the positive Grassmannian) carves out the physical region;
and (iii) compactification organizes the degenerations into a clean boundary combinatorics
(\Cref{rem:boundaries}). The result is not merely a set of numbers but a \emph{structured
arena} --- and it is structure, not raw values, that the later rungs act on.

\subsection{Composition to Rung~II}

The modular composition $\mathrm{I}\to\mathrm{II}$ is concrete and provable, not metaphorical.
\Cref{thm:m04} hands Rung~II the domain $\PP^1\setminus\{0,1,\infty\}$; Rung~II populates that
domain with the functions $\Li_n$ and their multiple generalizations, defined by iterated
integration against the logarithmic forms $\tfrac{dt}{t}$ and $\tfrac{dt}{t-1}$ with
singularities exactly at the three punctures. The punctures of Rung~I become the branch points
of Rung~II; the boundary divisors of $\overline{\mathcal{M}}_{0,n}$ become the entries of the
symbol; the anharmonic group of \Cref{lem:anharmonic} becomes the functional-equation group of
the polylogarithm. Nothing in this composition is arbitrary: each Rung~II structure is forced by
a Rung~I structure.

\subsection{Limitations}
\label{sec:limitations}

We are explicit about what is \emph{not} claimed, in keeping with the S/H/P discipline.
\begin{itemize}
\item \textbf{The strongest results are status S as mathematics, H as universal physics.}
\Cref{prop:mobius,thm:m04,prop:weightone} are theorems of geometry and arithmetic. Their reading
as statements about \emph{all} physical observables is heuristic (\textbf{H}); by
\Cref{rem:monotone} that heuristic status propagates to any composite claim.
\item \textbf{There is no single universal functor $\mathrm{Math}\to\mathrm{Phys}$.} Each rung is
a local, domain-indexed construction. Rung~I disciplines the values of one process at a time; it
does not assert a global correspondence.
\item \textbf{The higher-rank dictionary is only case-by-case.} A fully general correspondence
between the cluster varieties $\Conf_n(\PP^k)$ for $k>1$ and physical kinematic domains for
higher-multiplicity amplitudes is established only in cases (hexagon, heptagon); the general
statement is open.
\item \textbf{The residue-tree/coaction-tree identification is conjectural.}
\Cref{rem:forward-iv} flags this as an open problem, not a theorem.
\end{itemize}

\subsection{Open problems}
\label{sec:open}

\begin{enumerate}
\item A general dictionary between $\Conf_n(\PP^k)$ cluster varieties ($k>1$) and physical
kinematic domains for $n$-point higher-multiplicity amplitudes, beyond the hexagon/heptagon
cases.
\item A dedicated worked comparison of the scattering-equation map \eqref{eq:cachazo} with the
cross-ratio/cluster-coordinate description of $\Mzn$, making explicit how the associahedron
boundary combinatorics matches the simplicial coordinates \eqref{eq:simplicial}.
\item The conjectural isomorphism between the boundary/residue tree of a positive geometry
(Rung~I) and the iterated-coaction tree of Rung~IV --- arguably the single most interesting open
problem the library surfaces.
\end{enumerate}

\section{Conclusion}
\label{sec:conclusion}

We have built the ground floor of a modular library whose thesis is that a Goncharov-style Lie
coalgebra is a bookkeeping system for how observables decompose into irreducible informational
constituents. At this rung the observable's \emph{domain} is constructed: a field $\F$ of
kinematic values, its multiplicative group $\Fx$ of dimensionless ratios, the cross-ratio as the
universal $\PGL_2$-invariant, and the moduli spaces $\Mzn$ as the arena of physically distinct
configurations. The two load-bearing theorems --- Möbius invariance (\Cref{prop:mobius}) and the
identification $\mathcal{M}_{0,4}\cong\PP^1\setminus\{0,1,\infty\}$ (\Cref{thm:m04}) --- establish
that this arena is not arbitrary but is exactly the disciplined, gauge-reduced, punctured domain
that the next rung's special functions require. The forward pointer $\Fx\otimes\Q\cong\Lg(\F)_1$
(\Cref{prop:weightone}) shows further that these raw ratios are the irreducible weight-one
primitives of the entire coalgebraic hierarchy. The emergent property --- \textbf{a disciplined
domain of observable values} --- is thus both an endpoint (of Rung~I's construction) and a
beginning (of the ladder). In the synthesis paper this ground floor closes into a loop: the real
number a regulator finally produces at Rung~V is itself a new element of Rung~I's $\Fx$, a
measured ratio one could feed back into a new kinematic configuration. Measurement, in this
picture, is not an exit from the mathematical structure but a re-entry into its own ground floor.

\begin{thebibliography}{99}

\bibitem{GSVV} A.~B.~Goncharov, M.~Spradlin, C.~Vergu, A.~Volovich,
``Classical Polylogarithms for Amplitudes and Wilson Loops,''
\textit{Phys. Rev. Lett.} \textbf{105} (2010) 151605; arXiv:1006.5703.

\bibitem{GGSVV} J.~Golden, A.~B.~Goncharov, M.~Spradlin, C.~Vergu, A.~Volovich,
``Motivic Amplitudes and Cluster Coordinates,''
\textit{JHEP} \textbf{01} (2014) 091; arXiv:1305.1617.

\bibitem{ABL} N.~Arkani-Hamed, Y.~Bai, T.~Lam,
``Positive geometries and canonical forms,''
\textit{JHEP} \textbf{11} (2017) 039; arXiv:1703.04541.

\bibitem{ABHY} N.~Arkani-Hamed, Y.~Bai, S.~He, G.~Yan,
``Scattering Forms and the Positive Geometry of Kinematics, Color and the Worldsheet,''
\textit{JHEP} \textbf{05} (2018) 096; arXiv:1711.09102.

\bibitem{CHY1} F.~Cachazo, S.~He, E.~Y.~Yuan,
``Scattering of Massless Particles: Scalars, Gluons and Gravitons,''
\textit{JHEP} \textbf{07} (2014) 033; arXiv:1309.0885.

\bibitem{CHY2} F.~Cachazo, S.~He, E.~Y.~Yuan,
``Scattering equations and Kawai--Lewellen--Tye orthogonality,''
\textit{Phys. Rev. D} \textbf{90} (2014) 065001; arXiv:1306.6575.

\bibitem{KZ} M.~Kontsevich, D.~Zagier,
``Periods,'' in \textit{Mathematics Unlimited --- 2001 and Beyond},
Springer, 2001, pp.~771--808.

\bibitem{Gonch01} A.~B.~Goncharov,
``Multiple polylogarithms and mixed Tate motives,''
arXiv:math/0103059 (2001).

\bibitem{Gonch05} A.~B.~Goncharov,
``Galois symmetries of fundamental groupoids and noncommutative geometry,''
\textit{Duke Math. J.} \textbf{128} (2005), 209--284; arXiv:math/0208144.

\bibitem{DG} P.~Deligne, A.~B.~Goncharov,
``Groupes fondamentaux motiviques de Tate mixte,''
\textit{Ann. Sci. \'Ecole Norm. Sup.} \textbf{38} (2005), 1--56; arXiv:math/0302267.

\bibitem{Brown12} F.~Brown,
``Mixed Tate motives over $\mathbb{Z}$,''
\textit{Ann. of Math.} \textbf{175} (2012), 949--976; arXiv:1102.1312.

\bibitem{Zagier07} D.~Zagier,
``The Dilogarithm Function,'' in \textit{Frontiers in Number Theory, Physics, and Geometry II},
Springer, 2007, pp.~3--65.

\bibitem{Duhr14} C.~Duhr,
``Mathematical aspects of scattering amplitudes,'' in
\textit{Journeys Through the Precision Frontier: Amplitudes for Colliders} (TASI 2014),
World Scientific, 2016, pp.~419--476; arXiv:1411.7538.

\bibitem{KRS} A.~Kupers, D.~Rudenko, I.~Sierra,
``The Goncharov Lie coalgebra of a field,'' arXiv:2606.23863 (2026).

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
hook: UserPromptSubmit Completed
codex
Likely LaTeX compile issues found:

- `\mathcal{X}` appears in table/body text, but `\mathcal` only accepts uppercase math letters; `X` is fine, so no issue.
- `\AddToHook{shipout/background}` requires a reasonably modern LaTeX kernel. It will fail only on older TeX distributions.
- Potential overfull boxes: several wide table rows may overrun, especially `tab:ladder`, `tab:topic-dict`, and long inline expressions in captions. These are layout risks, not fatal compile errors.
- All visible `\Cref`, `\ref`, `\eqref`, labels, and `\bibitem` citation keys used in the document appear defined.
- Packages needed for visible commands are present: `tikz-cd`, `xcolor`, `hyperref`, `cleveref`, `amsthm`, `amsmath`, `amssymb`, `mathtools`, `graphicx`.
- No obvious unbalanced braces or unmatched environments.
- No obvious undefined control sequences in the submitted source under a modern LaTeX install.

VERDICT: PASS
hook: Stop
hook: Stop Completed
tokens used
35,645
Likely LaTeX compile issues found:

- `\mathcal{X}` appears in table/body text, but `\mathcal` only accepts uppercase math letters; `X` is fine, so no issue.
- `\AddToHook{shipout/background}` requires a reasonably modern LaTeX kernel. It will fail only on older TeX distributions.
- Potential overfull boxes: several wide table rows may overrun, especially `tab:ladder`, `tab:topic-dict`, and long inline expressions in captions. These are layout risks, not fatal compile errors.
- All visible `\Cref`, `\ref`, `\eqref`, labels, and `\bibitem` citation keys used in the document appear defined.
- Packages needed for visible commands are present: `tikz-cd`, `xcolor`, `hyperref`, `cleveref`, `amsthm`, `amsmath`, `amssymb`, `mathtools`, `graphicx`.
- No obvious unbalanced braces or unmatched environments.
- No obvious undefined control sequences in the submitted source under a modern LaTeX install.

VERDICT: PASS
