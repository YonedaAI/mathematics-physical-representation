---
reviewer: codex (gpt-5.5)
type: formatting
paper: polylogarithms-iterated-propagation
round: 2
date: 2026-07-05T23:29:18Z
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
session id: 019f349d-6552-7aa1-8e44-ca9c7590ac61
--------
user
Review this arXiv LaTeX paper (piped on stdin; also at papers/latex/polylogarithms-iterated-propagation.tex) for LaTeX formatting/compilation issues: undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, overfull/underfull boxes, inconsistent notation. This is round 2; a prior round flagged: (1) 'depth = loop order' vs weight, (2) an inline Li_n formula overfull, (3) an awkward weight-3 shuffle symbol line, (4) a too-wide dictionary table, (5) status-table underfull boxes, (6) bold-monospace font substitution in two paragraph headings. All six were addressed; the paper now compiles with 0 overfull, 0 underfull, and no font-not-available warnings. Verify these are resolved and check for anything remaining. Give concrete fixes with line numbers. End with exactly one line: 'VERDICT: PASS' or 'VERDICT: NEEDS_FIX'.

<stdin>
\documentclass[11pt,a4paper]{article}

%============================================================
%  Polylogarithms and Iterated Propagation:
%  Transcendental Weight as Loop Order
%  Rung II of the modular ladder I -> II -> III -> IV -> V -> Synthesis
%  Standalone modular research library (hep-th)
%============================================================

\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage{amsmath,amssymb,amsthm}
\usepackage{mathtools}
\usepackage{bm}
\usepackage{stmaryrd}
\usepackage{array}
\usepackage{longtable}
\usepackage{booktabs}
\usepackage{shuffle}
\usepackage{enumitem}
\usepackage{geometry}
\geometry{margin=1in}
\usepackage{xcolor}
\usepackage[colorlinks=true,linkcolor=blue!55!black,citecolor=green!45!black,urlcolor=blue!60!black]{hyperref}
\usepackage{cleveref}

%---------- theorem environments ----------
\theoremstyle{plain}
\newtheorem{theorem}{Theorem}[section]
\newtheorem{proposition}[theorem]{Proposition}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\newtheorem{remark}[theorem]{Remark}
\newtheorem{conjecture}[theorem]{Conjecture}

%---------- macros ----------
\newcommand{\Li}{\operatorname{Li}}
\newcommand{\Real}{\operatorname{Real}}
\newcommand{\per}{\operatorname{per}}
\newcommand{\wt}{\operatorname{wt}}
\newcommand{\dep}{\operatorname{dep}}
\newcommand{\Sh}{\shuffle}
\newcommand{\FF}{\mathbb{F}}
\newcommand{\QQ}{\mathbb{Q}}
\newcommand{\RR}{\mathbb{R}}
\newcommand{\CC}{\mathbb{C}}
\newcommand{\ZZ}{\mathbb{Z}}
\newcommand{\PP}{\mathbb{P}}
\newcommand{\Gm}{\mathbb{G}_m}
\newcommand{\HH}{\mathcal{H}}
\newcommand{\Lcoalg}{\mathcal{L}_G}
\newcommand{\Symb}{\mathcal{S}}
\newcommand{\Amp}{\mathcal{A}}
\newcommand{\Ampm}{\mathcal{A}^{\mathfrak{m}}}
\newcommand{\Bl}{B}
\newcommand{\Dbw}{D}
\newcommand{\Rog}{L}
\newcommand{\pimot}{\pi_1^{\mathrm{mot}}}
\newcommand{\MTM}{\mathrm{MTM}}
\newcommand{\Ext}{\operatorname{Ext}}
\newcommand{\Disc}{\operatorname{Disc}}
\newcommand{\dlog}{\mathrm{d}\!\log}
\newcommand{\reduced}{\Delta'}
\DeclareMathOperator{\Kind}{K^{\mathrm{ind}}}
\newcommand{\ie}{\textit{i.e.}}
\newcommand{\eg}{\textit{e.g.}}
\newcommand{\stS}{\textsf{S}}
\newcommand{\stH}{\textsf{H}}
\newcommand{\stP}{\textsf{P}}

\title{\textbf{Polylogarithms and Iterated Propagation:\\[2pt]
Transcendental Weight as Loop Order}\\[6pt]
{\normalsize\itshape Rung II of a Modular Ladder from Kinematic Domains to Measurement}}

\author{Matthew Long \\ \textit{The YonedaAI Collaboration} \\ \textit{YonedaAI Research Collective} \\ Chicago, IL \\ \texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{5 July 2026}

\begin{document}
\maketitle

\begin{abstract}
We develop the second rung of a modular library that reads a Goncharov-style Lie coalgebra as a
\emph{bookkeeping system} for how physical observables decompose into irreducible informational
constituents. The governing perspective treats a physical observable --- a scattering amplitude, a
Feynman integral, a period --- as the numerical realization of a pre-numerical structured object, and
asks not \emph{what is its value} but \emph{what is it made of}. Rung~I supplied the disciplined domain
of observable ratios: a field $\FF$, its multiplicative group $\FF^\times$, cross-ratios, and the
punctured projective line $\PP^1\setminus\{0,1,\infty\}$. This paper introduces the graded family of
special functions defined on that domain: the classical polylogarithm $\Li_n$, the multiple
polylogarithms, multiple zeta values, and Chen's iterated path integrals, organized by a
\emph{weight} and \emph{depth} bigrading. The emergent structural property of this rung is a precise
slogan: \textbf{transcendental weight $=$ loop order}. We prove Chen's path-independence theorem for
iterated integrals of logarithmic forms, we establish that the iterated reduced coproduct of a
weight-$n$ polylogarithm terminates after at most $n-1$ steps at weight-one logarithmic leaves, and we
give a complete, three-form treatment (Rogers, Bloch--Wigner, cross-ratio) of the five-term relation
for the dilogarithm --- the single load-bearing worked example that threads through the whole ladder,
reappearing as the defining relation of the Bloch group (a later rung's cobracket kernel) and as the
well-definedness condition for the Bloch--Wigner regulator. Every entry of the math$\leftrightarrow$physics
dictionary and every claim is tagged with an epistemic status label \textsf{S}/\textsf{H}/\textsf{P}
(standard / heuristic / speculative), and status composes monotonically. Accompanying \textsc{Haskell}
code numerically certifies the shuffle product, the symbol of $\Li_2$, and all three forms of the
five-term relation; a \textsc{Lean}~4 file states the rung's structural theorems. The library is
standalone: all citations are to the external literature.
\end{abstract}

\tableofcontents

%============================================================
\section{Introduction}\label{sec:intro}
%============================================================

\subsection{The governing perspective}

The organizing idea of this library is a single sentence, which we ask the reader to keep in view
throughout:

\begin{quote}
A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a \emph{bookkeeping
system} for how physical quantities break apart into irreducible informational constituents.
\end{quote}

A physical observable --- a scattering amplitude, a Feynman integral, a period, an entropy --- is
treated as the \emph{numerical realization} of a deeper, pre-numerical, structured object. The
question ``what is this observable made of?'' is then answered not by further computation but by a
\emph{decomposition law}: a coproduct/cobracket that exposes the observable's primitive, irreducible
pieces (cuts, discontinuities, factorization channels). The full library builds this apparatus rung by
rung and, in its final synthesis, identifies \emph{measurement} as the closure of the whole ladder.

This is a \emph{modular} framework, not a unified one. Each rung is a standalone, defensible
development; each composes with its neighbour to add exactly one emergent structural property that the
level below cannot express on its own. The ladder is
\[
\underbrace{\text{I}}_{\substack{\text{kinematic}\\\text{domains}}}
\;\longrightarrow\;
\underbrace{\text{II}}_{\substack{\text{polylogarithms}\\\text{(this paper)}}}
\;\longrightarrow\;
\underbrace{\text{III}}_{\substack{\text{motives}}}
\;\longrightarrow\;
\underbrace{\text{IV}}_{\substack{\text{Lie}\\\text{coalgebra}}}
\;\longrightarrow\;
\underbrace{\text{V}}_{\substack{\text{regulators}}}
\;\longrightarrow\;
\underbrace{\text{Synthesis}}_{\substack{\text{measurement}}}.
\]

\subsection{Where this rung sits}

Rung~I disciplined the raw arena of observation: a field $\FF$ of kinematic invariants, its
multiplicative group $\FF^\times$ of nonzero scales and ratios, the projective line $\PP^1(\FF)$ with
its $\mathrm{PGL}_2(\FF)$ action, the cross-ratio, and the moduli space $\mathrm{Conf}_n(\PP^1)=M_{0,n}$.
Its central computation showed that the four-point kinematic configuration space is \emph{exactly}
$\PP^1\setminus\{0,1,\infty\}$ --- precisely the punctured domain on which the classical polylogarithm is
single-valued away from its branch points at $0,1,\infty$. Rung~I therefore does not merely supply
``some field''; it hands over the \emph{specific} domain on which the functions of this paper live.

Rung~II --- the present paper --- populates that domain with functions. We introduce the classical
polylogarithm $\Li_n(x)=\sum_{k\ge1}x^k/k^n$, its multi-variable generalizations, the multiple zeta
values, and their common analytic incarnation as Chen iterated path integrals. These carry a
\emph{weight} and a \emph{depth} grading. The emergent property we name is the slogan

\begin{center}
\fbox{\textbf{transcendental weight $=$ loop order}}
\end{center}

the statement that the algebraic complexity (weight) of the special functions produced by a
perturbative computation tracks the physical complexity (loop order, number of propagators) of that
computation. (The ladder sometimes calls this ``transcendental depth,'' meaning the transcendentality
level; in this paper we reserve the word \emph{depth} for the distinct iterated-integral nesting
grading of \Cref{def:grading}, and use \emph{weight} for the grading that tracks loop order.) This is
the first appearance in the ladder of a \emph{graded} family of transcendental
functions whose grading is physically meaningful, and it is the structural precondition for everything
that follows: the coproduct of Rung~IV lowers weight, the periods of Rung~III are the weight-graded
transcendental constants, and the regulators of Rung~V evaluate weight-two data through the
Bloch--Wigner function.

\subsection{What we prove}

The paper is expository where it must recall Rung~I and forward-reference Rungs~III--V, but it contains
genuine proofs of the results that belong to Rung~II proper:

\begin{itemize}[leftmargin=1.4em]
\item \Cref{thm:chen} (Chen path-independence): iterated integrals of closed logarithmic $1$-forms
depend only on the based homotopy class of the integration path, so that $\Li_n$ is a well-defined
multivalued analytic function on $\PP^1\setminus\{0,1,\infty\}$.
\item \Cref{prop:termination} (termination of the iterated coproduct): the reduced coproduct strictly
lowers weight in each tensor factor, so its iteration on a weight-$n$ polylogarithm terminates after at
most $n-1$ steps at weight-one logarithmic leaves. This is the precise fact that licenses the phrase
``weight $=$ loop order'': complexity is bounded, finite, and reduces to elementary $\log$ data.
\item \Cref{thm:fiveterm} (the five-term relation, three forms): the fundamental functional equation of
$\Li_2$ in Rogers, Bloch--Wigner, and cross-ratio forms, with the equivalences and the descent to a
$5$-point configuration proved in detail. This is the connective tissue of the whole library.
\item \Cref{thm:symbol} (symbol and shuffle): the symbol of $\Li_2$ is $\Symb(\Li_2(x))=-(1-x)\otimes x$,
and the shuffle relations express equivalent orderings of iterated propagation.
\end{itemize}

The accompanying \textsc{Haskell} package numerically certifies the shuffle product, the symbol of the
dilogarithm, and all three forms of the five-term relation to machine precision; a \textsc{Lean}~4 file
records the structural statements. \Cref{sec:code} describes both.

\subsection{Standalone-library discipline and epistemic honesty}

This library is self-contained: it cites only the external mathematical and physical literature
(\Cref{sec:refs}), and it makes its interpretive commitments explicit through a three-valued status
system, described in \Cref{sec:status}, that tags every dictionary entry and every claim as
\emph{standard} (\stS), \emph{heuristic} (\stH), or \emph{speculative} (\stP). We regard this discipline
as part of the formalism, not as decoration: it is what keeps the physical reading of a theorem from
being silently promoted above the reliability of the mathematics that supports it.

%============================================================
\section{The Mathematics \texorpdfstring{$\leftrightarrow$}{<->} Physics Dictionary}\label{sec:dict}
%============================================================

Every paper in this library reproduces, verbatim, the following translation table as its opening
dictionary. It is the seed from which each rung's topic-specific refinements are drawn.

\begin{center}
\renewcommand{\arraystretch}{1.25}
\begin{longtable}{>{\raggedright\arraybackslash}p{0.42\textwidth} >{\raggedright\arraybackslash}p{0.5\textwidth}}
\toprule
\textbf{Mathematics} & \textbf{Physical representation} \\
\midrule
Field $\FF$ & Kinematic/coordinate domain of possible values \\
Element of $\FF^\times$ & Ratio, cross-ratio, scale, observable parameter \\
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
\bottomrule
\end{longtable}
\end{center}

Four central slogans recur across the whole library:
\begin{align*}
&\text{observable} = \text{realization}(\text{motivic information}), \\
&\text{coalgebra} = \text{grammar of physical decomposition}, \\
&\text{Physics observes numerical shadows of deeper motivic structures}, \\
&\text{Physical reality is the realization layer of structured mathematical information}.
\end{align*}

%============================================================
\section{The Epistemic Status System (S / H / P)}\label{sec:status}
%============================================================

Every dictionary entry and every claim below carries one of three labels. These are the library's core
epistemic-honesty device.

\begin{center}
\renewcommand{\arraystretch}{1.3}
\begin{tabular}{c >{\raggedright\arraybackslash}p{0.35\textwidth} >{\raggedright\arraybackslash}p{0.42\textwidth}}
\toprule
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
\midrule
\stS & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\
\stH & Strong heuristic representation-dictionary entry & ``Weight $=$ loop order''; cobracket as ``cut'' \\
\stP & Speculative philosophical ontology & Physical reality as motivic-categorical realization \\
\bottomrule
\end{tabular}
\end{center}

Composite labels \stS/\stH\ and \stH/\stP\ occur where an entry is standard as pure mathematics but
heuristic or speculative in its \emph{physical} reading. We adopt the following rule without exception.

\begin{definition}[Status monotonicity]\label{def:monotone}
Order the labels by $\stS < \stH < \stP$. If two representation entries or theorems compose, the status
of the composite is the \emph{minimum} of the two under this order: a chain of translations is only as
reliable as its weakest link. In particular, a \stP-labeled step cannot be upgraded to \stS\ merely by
composing it with otherwise-rigorous results.
\end{definition}

We flag the reading ``weight $=$ loop order'' as \stS/\stH: the weight grading and its properties are
standard mathematics (\stS), while its identification with physical loop order is a strong heuristic
(\stH) that is established case-by-case rather than by a universal theorem. We will be explicit about
where the boundary lies (\Cref{sec:boundary}).

%============================================================
\section{Master Formulas}\label{sec:master}
%============================================================

The whole library shares the following notation.
\begin{align}
\text{observable} &= \Real(\text{abstract structure}), \label{eq:master1}\\
\Amp &= \per(\Ampm), \label{eq:master2}\\
\Delta(\Ampm) &= \textstyle\sum_i \Ampm_{i,1}\otimes \Ampm_{i,2}, \label{eq:master3}\\
\delta &: \Lcoalg \longrightarrow \Lambda^2\Lcoalg, \label{eq:master4}\\
\wt(x) &= n \ \text{ for } x\in\Lcoalg{}_n, \qquad \dep(x)=\text{depth}, \label{eq:master5}\\
\per(\Pi) &= \int_\Gamma \omega, \qquad \Pi=(X,D,\omega,\Gamma). \label{eq:master6}
\end{align}
Here $\FF$ is a field (typically a number field or a field of kinematic invariants), $\FF^\times$ its
multiplicative group; $\Ampm$ is a \emph{motivic amplitude object}, a pre-numerical element of a Hopf
algebra $\HH$ of motivic periods, and $\per$ the period map sending it to the physical number $\Amp$;
$\Lcoalg=\Lcoalg(\FF)=\bigoplus_{n\ge1}\Lcoalg(\FF)_n$ is the (Goncharov) Lie coalgebra of primitives,
graded by weight $n$; and $\delta$ is the antisymmetrization of the reduced coproduct $\reduced$
(namely $\Delta$ minus its two trivial terms $x\otimes1$ and $1\otimes x$), landing in $\Lambda^2\Lcoalg$
rather than $\Lcoalg\otimes\Lcoalg$. Rung~II is where the weight grading of \eqref{eq:master5} first
appears and where the functions realized by $\per$ in \eqref{eq:master2} are constructed.

%============================================================
\section{Core Objects: Polylogarithms and Iterated Integrals}\label{sec:core}
%============================================================

\subsection{The classical polylogarithm}

\begin{definition}[Classical polylogarithm; status \stS]\label{def:classical}
For $n\ge1$ the \emph{classical polylogarithm} is the power series
\begin{equation}
\Li_n(x) \;=\; \sum_{k\ge1}\frac{x^k}{k^n}, \qquad |x|<1,
\end{equation}
continued analytically to $\CC\setminus[1,\infty)$. The first two cases are
\[
\Li_1(x) = -\log(1-x), \qquad \Li_2(x) = \sum_{k\ge1}\frac{x^k}{k^2},
\]
and the members are linked by the differential relations
\begin{equation}\label{eq:polydiff}
\frac{\mathrm{d}}{\mathrm{d}x}\,\Li_n(x) = \frac{\Li_{n-1}(x)}{x}\ (n\ge2), \qquad
\frac{\mathrm{d}}{\mathrm{d}x}\,\Li_1(x) = \frac{1}{1-x}.
\end{equation}
Equivalently, $\Li_n(x)=\int_0^x \Li_{n-1}(t)\,\frac{\mathrm{d}t}{t}$ for $n\ge2$, expressing $\Li_n$ as
a single integration of $\Li_{n-1}$ against the logarithmic kernel $\mathrm{d}t/t$.
\end{definition}

Iterating \eqref{eq:polydiff} down to $\Li_1$ realizes $\Li_n$ as an $n$-fold iterated integral, which
we make precise in \Cref{def:chen} below. The number $n$ is the \emph{weight}; it counts the layers of
integration.

\subsection{Multiple polylogarithms and multiple zeta values}

\begin{definition}[Multiple polylogarithm; status \stS]\label{def:mpl}
For positive integers $n_1,\dots,n_d$ and complex arguments $x_1,\dots,x_d$,
\begin{equation}
\Li_{n_1,\dots,n_d}(x_1,\dots,x_d) \;=\!\!\sum_{0<k_1<\cdots<k_d}\!\!
\frac{x_1^{k_1}\cdots x_d^{k_d}}{k_1^{n_1}\cdots k_d^{n_d}},
\end{equation}
convergent for $|x_i|\le1$ with $(n_d,x_d)\neq(1,1)$. Its \emph{weight} is $n=n_1+\cdots+n_d$ and its
\emph{depth} is $d$.
\end{definition}

\begin{definition}[Multiple zeta values; status \stS]\label{def:mzv}
The specialization to all arguments equal to $1$,
\begin{equation}
\zeta(n_1,\dots,n_d) \;=\; \Li_{n_1,\dots,n_d}(1,\dots,1)
\;=\!\!\sum_{0<k_1<\cdots<k_d}\!\!\frac{1}{k_1^{n_1}\cdots k_d^{n_d}}, \qquad n_d\ge2,
\end{equation}
is a \emph{multiple zeta value} (MZV) of weight $n=n_1+\cdots+n_d$ and depth $d$. These are the special
constants that appear as the weight-graded pieces of loop amplitude expansions.
\end{definition}

\subsection{Chen iterated integrals}

The uniform analytic home of all of the above is Chen's calculus of iterated path integrals.

\begin{definition}[Chen iterated integral; status \stS]\label{def:chen}
Fix points $a_1,\dots,a_N\in\CC$ (the \emph{singularities}) and endpoints $a_0,a_{N+1}$. For a path
$\gamma:[0,1]\to\CC\setminus\{a_1,\dots,a_N\}$ from $a_0$ to $a_{N+1}$, the \emph{iterated integral} of
the logarithmic forms $\omega_i = \mathrm{d}t/(t-a_i)$ is the ordered-simplex integral
\begin{equation}\label{eq:chen}
I(a_0;a_1,\dots,a_N;a_{N+1})
\;=\; \int_{0<t_1<\cdots<t_N<1}
\frac{\gamma'(t_1)\,\mathrm{d}t_1}{\gamma(t_1)-a_1}\cdots
\frac{\gamma'(t_N)\,\mathrm{d}t_N}{\gamma(t_N)-a_N}.
\end{equation}
Here the simplex is oriented $0<t_1<\cdots<t_N<1$, so $t_1$ is the innermost variable and the leftmost
letter $a_1$ is the one integrated first. When an endpoint coincides with a singularity the integral is
defined by tangential base-point regularization (Deligne; Goncharov). In Goncharov's convention the
classical polylogarithm is the special value
\begin{equation}\label{eq:li-as-chen}
\Li_n(x) \;=\; -\,I(0;1,\underbrace{0,\dots,0}_{n-1};x),
\end{equation}
the iterated integral along the straight path from $0$ to $x$ with the alphabet
$\{\mathrm{d}t/t,\ \mathrm{d}t/(t-1)\}$: the innermost step is taken against the puncture at $1$, the
remaining $n-1$ steps against the puncture at $0$.
\end{definition}

\begin{example}[$\Li_2$ as a double iterated integral; status \stS]\label{ex:li2-iterated}
We verify \eqref{eq:li-as-chen} for $n=2$ directly. By definition, with the innermost letter $a_1=1$ and
outer letter $a_2=0$,
\[
-I(0;1,0;x) = -\int_{0<t_1<t_2<x}\frac{\mathrm{d}t_1}{t_1-1}\,\frac{\mathrm{d}t_2}{t_2}
= -\int_0^x\frac{\mathrm{d}t_2}{t_2}\int_0^{t_2}\frac{\mathrm{d}t_1}{t_1-1}.
\]
The inner integral is $\int_0^{t_2}\mathrm{d}t_1/(t_1-1)=\log(1-t_2)$, so
\[
-I(0;1,0;x) = -\int_0^x \frac{\log(1-t_2)}{t_2}\,\mathrm{d}t_2 = \Li_2(x),
\]
using $\Li_2(x)=-\int_0^x\log(1-t)\,\mathrm{d}t/t$ from \eqref{eq:polydiff}. This makes the ``iterated
propagation'' picture concrete: each of the two integrations is one propagation step, the innermost
against the puncture at $1$ (the form $\mathrm{d}t/(t-1)$, contributing $\log(1-t)$) and the outer
against the puncture at $0$ (the form $\mathrm{d}t/t$). The same computation with $n-1$ trailing
$\mathrm{d}t/t$ factors reproduces $\Li_n(x)=\sum_{k\ge1}x^k/k^n$ by raising the exponent once per outer
integration.
\end{example}

The passage \eqref{eq:li-as-chen} is the bridge between the ``propagation'' picture (each factor
$\mathrm{d}t/(t-a_i)$ is one elementary propagation step against a singular locus) and the
combinatorial machinery --- shuffle products, the coproduct, the symbol --- that organizes the whole
weight-graded family. We record the two products that iterated integrals satisfy.

\begin{proposition}[Shuffle product; status \stS]\label{prop:shuffle}
Iterated integrals along a fixed path multiply by the shuffle product:
\begin{equation}\label{eq:shuffle}
I(a_0;\,\vec{u}\,;a_{N+1})\cdot I(a_0;\,\vec{v}\,;a_{N+1})
\;=\;\sum_{\sigma\in \vec u\,\Sh\,\vec v} I(a_0;\,\sigma\,;a_{N+1}),
\end{equation}
the sum running over all interleavings $\sigma$ of the two letter sequences $\vec u,\vec v$ preserving
the internal order of each. Physically (status \stH) the shuffle records that two sequences of
propagation steps performed along the same path may be interleaved in all order-preserving ways without
changing the accumulated value.
\end{proposition}

\begin{proof}
Expand the product of the two simplex integrals over the common interval $[0,1]$. The product of an
$r$-simplex and an $s$-simplex integral is an integral over $[0,1]^{r+s}$ intersected with the two
independent orderings; decomposing $[0,1]^{r+s}$ into the $\binom{r+s}{r}$ chambers on which a single
total order of the $r+s$ times holds, and discarding the measure-zero coincidence loci, expresses the
product as the sum over all interleavings preserving the internal order of each factor. Each chamber is
exactly one shuffle term \eqref{eq:shuffle}. \end{proof}

The series representation of \Cref{def:mzv} satisfies a second, distinct product (the \emph{stuffle} or
quasi-shuffle), obtained by splitting the summation region $\{k_1<\cdots\}\times\{l_1<\cdots\}$ into the
regions where indices are $<$, $>$, or $=$. The two products together impose the double-shuffle
relations among MZVs; we use only the shuffle relation computationally (\Cref{sec:code}).

\subsection{The symbol}

\begin{definition}[Symbol; status \stS]\label{def:symbol}
The \emph{symbol} of a weight-$n$ (multiple) polylogarithm $F$ is the length-$n$ tensor
$\Symb(F)\in(\FF^\times\otimes\QQ)^{\otimes n}$ obtained by maximally iterating the reduced coproduct
down to weight-one letters. Concretely it is computed recursively from the differential:
if $\mathrm{d}F=\sum_i F_i\,\dlog R_i$ with $R_i\in\FF^\times$ and each $F_i$ of weight $n-1$, then
\begin{equation}\label{eq:symbol-rec}
\Symb(F) \;=\; \sum_i \Symb(F_i)\otimes R_i .
\end{equation}
The symbol is the sharpest elementary invariant for detecting functional identities among
polylogarithms: two weight-$n$ combinations are equal modulo lower-weight products of logarithms and
constants iff their symbols agree.
\end{definition}

%============================================================
\section{Weight, Depth, and the Emergent Property}\label{sec:grading}
%============================================================

\begin{definition}[Weight and depth grading; status \stS/\stH]\label{def:grading}
The \emph{weight} $n=n_1+\cdots+n_d$ measures transcendental complexity; the \emph{depth} $d$ counts
the number of nested iterated-integration layers. The physical reading (status \stH) is:
\begin{align*}
\text{weight} &= \text{loop order / functional transcendentality},\\
\text{depth} &= \text{number of independent kinematic channels}.
\end{align*}
\end{definition}

The weight grading is compatible with all the structure introduced so far: the differential
\eqref{eq:polydiff} lowers weight by one; the shuffle product \eqref{eq:shuffle} is weight-additive; the
symbol \eqref{eq:symbol-rec} of a weight-$n$ function is a length-$n$ tensor of weight-one letters. The
grading is what makes ``how complicated is this function'' into a number rather than an impression, and
the emergent property of the rung is the physical interpretation of that number.

\begin{remark}[The emergent property: transcendental weight $=$ loop order; status \stS/\stH]
\label{rem:emergent}
Perturbative computations in quantum field theory produce, order by order in the loop expansion,
transcendental functions of increasing weight: a one-loop finite integral is generically weight two
(dilogarithms), an $\ell$-loop integral is generically weight $2\ell$ in four dimensions, and the
constants appearing are MZVs of the corresponding weight. The empirical regularity that weight tracks
loop order is the emergent property this rung names. It is \emph{not} a theorem in the generality of all
QFTs: it is a strong heuristic (\stH) with a large body of confirming case studies (finite integrals in
$\phi^4$ theory; the six-gluon remainder function in planar $\mathcal N=4$ super Yang--Mills; the
sunrise family up to its elliptic boundary, \Cref{sec:boundary}) and known exceptions once elliptic and
higher-genus geometry enters. The mathematical content that \emph{is} a theorem --- and that makes the
heuristic precise and bounded --- is the termination statement of the next section: complexity, whatever
its physical origin, is finitely generated by weight-one logarithms.
\end{remark}

%============================================================
\section{Chen's Theorem and Termination of the Coproduct}\label{sec:theorems}
%============================================================

\subsection{Path-independence}

\begin{theorem}[Chen path-independence for logarithmic forms; status \stS]\label{thm:chen}
Let $a_1,\dots,a_N\in\CC$ and let $\gamma_0\simeq\gamma_1$ be homotopic paths in
$\CC\setminus\{a_1,\dots,a_N\}$ with the same endpoints, the homotopy fixing the endpoints. Then the
iterated integral \eqref{eq:chen} of the closed logarithmic forms $\omega_i=\mathrm{d}t/(t-a_i)$ is
unchanged:
\[
I_{\gamma_0}(a_0;a_1,\dots,a_N;a_{N+1}) \;=\; I_{\gamma_1}(a_0;a_1,\dots,a_N;a_{N+1}),
\]
with tangential regularization at any singular endpoint. Consequently the classical polylogarithm
\[
\Li_n(x)\;=\;-\,I(0;1,0,\dots,0;x)
\]
of \eqref{eq:li-as-chen} is a well-defined multivalued analytic function on $\PP^1\setminus\{0,1,\infty\}$
whose monodromy is exactly the analytic-continuation data organized by the later cobracket.
\end{theorem}

\begin{proof}
This is Chen's fundamental theorem of iterated path integrals (Chen, 1977). The key point is that the
iterated integral of a collection of \emph{closed} $1$-forms along a path is invariant under homotopy of
the path rel endpoints. We sketch the standard chain-homotopy argument. Let
$H:[0,1]\times[0,1]\to\CC\setminus\{a_1,\dots,a_N\}$ be a homotopy with $H(\cdot,0)=\gamma_0$,
$H(\cdot,1)=\gamma_1$, and $H(0,s),H(1,s)$ constant in $s$. Regard the length-$N$ iterated integral as
the evaluation of a $1$-form $\Theta_N$ on the based path space, built from the forms $\omega_i$; Chen's
transport formula gives $\mathrm{d}\Theta_N = \sum \pm\,\Theta_{k}\wedge\Theta'_{N-k}$ with each factor
proportional to $\mathrm{d}\omega_i=0$, because every $\omega_i$ is closed. Hence $\Theta_N$ is closed on
path space, and Stokes' theorem applied to the homotopy square shows the difference of the two iterated
integrals equals the integral of $\mathrm{d}\Theta_N=0$ over the interior plus boundary terms along the
constant edges $H(0,s),H(1,s)$, which vanish because the endpoints are fixed. Therefore the two iterated
integrals agree.

For \eqref{eq:li-as-chen}: the forms $\mathrm{d}t/t$ and $\mathrm{d}t/(t-1)$ are closed on
$\CC\setminus\{0,1\}$, so the iterated integral defining $\Li_n$ depends only on the homotopy class of
the path from $0$ to $x$ in $\PP^1\setminus\{0,1,\infty\}$. Different homotopy classes differ by loops
around $0$ and $1$; the resulting shifts are exactly the monodromy of $\Li_n$. The primary generator,
the monodromy around the branch point $x=1$, acts by
$\Li_n(x)\mapsto \Li_n(x) - 2\pi i\,\tfrac{(\log x)^{\,n-1}}{(n-1)!}$, while the loop around $x=0$ acts on
the resulting lower-weight logarithm; together they generate the full (nonabelian) monodromy. Thus
$\Li_n$ is single-valued on the universal cover and multivalued on $\PP^1\setminus\{0,1,\infty\}$.
\end{proof}

\begin{remark}[Physical reading; status \stH]
Path-independence is the mathematical reason a Feynman integral's transcendental value does not depend
on how one parametrizes the loop-momentum contour, only on the topological class of the integration
cycle relative to its singularities. It directly anticipates the integration cycle $\Gamma$ of the
period datum \eqref{eq:master6} that a later rung evaluates.
\end{remark}

\subsection{Termination of the iterated coproduct}

We now state the fact that makes ``weight $=$ loop order'' a bounded, finite statement. We work in the
connected graded Hopf algebra $\HH=\bigoplus_{n\ge0}\HH_n$ of motivic periods (weight grading,
$\HH_0=\QQ\cdot1$), with reduced coproduct $\reduced(x)=\Delta(x)-x\otimes1-1\otimes x$ on the
augmentation ideal $\overline\HH=\ker\varepsilon$.

\begin{proposition}[Termination at weight-one primitives; status \stS]\label{prop:termination}
Let $x\in\HH$ be a (motivic) polylogarithm of weight $n\ge1$. Then $\reduced$ is graded and strictly
lowers weight in each tensor factor, and its iteration on $x$ terminates after at most $n-1$ steps, with
terminal leaves of weight one. In symbols, the tower
\[
x \xmapsto{\reduced} \textstyle\sum x'\otimes x''
\xmapsto{\reduced\otimes\mathrm{id},\ \mathrm{id}\otimes\reduced} \cdots
\]
reaches only weight-one tensor factors after at most $n-1$ applications, and $\reduced$ vanishes on
weight one.
\end{proposition}

\begin{proof}
Because $\HH$ is connected and graded, for $x$ of weight $n$ every term of $\reduced(x)=\sum_i
x_i'\otimes x_i''$ has $\wt(x_i')\ge1$, $\wt(x_i'')\ge1$, and $\wt(x_i')+\wt(x_i'')=n$; hence each
factor has weight $\le n-1$. Apply $\reduced$ again to each factor of weight $\ge2$; by the same
argument the maximal weight of a factor drops by at least one at each step. After at most $n-1$ steps
every factor has weight one. On weight one, $\reduced$ vanishes: a weight-one element cannot split as
$p+q$ with $p,q\ge1$ summing to $1$, so $\reduced|_{\HH_1}=0$ and every weight-one element is primitive.
Finiteness of the whole tree follows because each node has finitely many children (the coproduct is a
finite sum) and the depth is bounded by $n-1$. \end{proof}

\begin{remark}[Why this licenses the slogan; status \stS/\stH]
\Cref{prop:termination} is the precise fact behind the emergent property of \Cref{rem:emergent}:
whatever the physical origin of a weight-$n$ contribution, its coalgebraic anatomy is a finite tree of
bounded depth whose leaves are weight-one logarithms $\log R$ with $R\in\FF^\times$ --- exactly Rung~I's
observable ratios. Complexity is not merely large; it is \emph{finitely generated} by the ground-floor
data of the ladder. The full structural consequence --- that these weight-one primitives cogenerate the
entire Goncharov Lie coalgebra, with $P_1\cong\FF^\times\otimes\QQ$ --- belongs to Rung~IV; here we need
only the termination, which is elementary given the grading.
\end{remark}

\subsection{The symbol of the dilogarithm}

\begin{theorem}[Symbol and cobracket of $\Li_2$; status \stS]\label{thm:symbol}
The reduced coproduct of the motivic dilogarithm is
\begin{equation}\label{eq:dilog-coprod}
\reduced\,\Li_2^{\mathfrak m}(x) \;=\; \Li_1^{\mathfrak m}(x)\otimes\log^{\mathfrak m}(x)
\;=\; -\,\log^{\mathfrak m}(1-x)\otimes\log^{\mathfrak m}(x),
\end{equation}
so that the symbol is
\begin{equation}\label{eq:dilog-symbol}
\Symb(\Li_2(x)) \;=\; -(1-x)\otimes x,
\end{equation}
and the cobracket is $\delta\,\Li_2^{\mathfrak m}(x) = \log(x)\wedge\log(1-x)$.
\end{theorem}

\begin{proof}
From \eqref{eq:polydiff}, $\mathrm{d}\Li_2(x)=\Li_1(x)\,\mathrm{d}x/x = -\log(1-x)\,\dlog x$. Applying
the symbol recursion \eqref{eq:symbol-rec} with the single term $F_1=\Li_1(x)=-\log(1-x)$ and
$R_1=x$ gives $\Symb(\Li_2(x))=\Symb(-\log(1-x))\otimes x = -(1-x)\otimes x$, using
$\Symb(\log R)=R$ for weight-one letters. Reading off the weight-$(1,1)$ component of Goncharov's
coproduct from the last symbol entry gives $\reduced\,\Li_2^{\mathfrak m}(x)=\Li_1^{\mathfrak m}(x)\otimes
\log^{\mathfrak m}(x)=-\log^{\mathfrak m}(1-x)\otimes\log^{\mathfrak m}(x)$, consistent in sign with
\eqref{eq:dilog-symbol}. Antisymmetrizing the two tensor slots (the map $a\otimes b\mapsto a\wedge b$)
gives $\delta\,\Li_2^{\mathfrak m}(x)= -\log(1-x)\wedge\log(x)=\log(x)\wedge\log(1-x)$. \end{proof}

The two tensor slots of \eqref{eq:dilog-symbol} are the two weight-one primitives $1-x$ and $x$;
physically (status \stH) they are the two branch loci $x=1$ and $x=0$ of the dilogarithm, \ie\ its cut
structure. This is the smallest nontrivial instance of the dictionary entry ``cobracket $\leftrightarrow$
cut''; the full one-loop discontinuity computation belongs to Rung~IV.

%============================================================
\section{Functional Identities and the Double-Shuffle Relations}\label{sec:identities}
%============================================================

Before turning to the five-term relation we record the elementary weight-two functional identities of
the dilogarithm and the double-shuffle relations among multiple zeta values. Both are instances of the
same principle --- the special functions of this rung are heavily constrained, not free --- and both
are proved most cleanly at the level of the symbol \eqref{eq:symbol-rec}, which reduces a functional
equation among weight-$n$ functions to a linear-algebra identity among tensors of weight-one letters
(modulo lower-weight products, which are then fixed by evaluation at a single point).

\subsection{Weight-two identities of the dilogarithm}

\begin{proposition}[Reflection, inversion, Landen, duplication; status \stS]\label{prop:dilog-identities}
The dilogarithm satisfies, on the appropriate branches,
\begin{align}
\Li_2(x) + \Li_2(1-x) &= \frac{\pi^2}{6} - \log(x)\log(1-x), \label{eq:reflection}\\
\Li_2(x) + \Li_2\!\left(\tfrac1x\right) &= -\frac{\pi^2}{6} - \tfrac12\log^2(-x), \label{eq:inversion}\\
\Li_2(x) + \Li_2\!\left(\frac{x}{x-1}\right) &= -\tfrac12\log^2(1-x), \label{eq:landen}\\
\Li_2(x^2) &= 2\big(\Li_2(x) + \Li_2(-x)\big). \label{eq:duplication}
\end{align}
\end{proposition}

\begin{proof}
Each is an equality of weight-two functions, so by \Cref{def:symbol} it suffices to check the symbols
agree and then fix the additive weight-two constant (a rational multiple of $\pi^2$) by evaluating at
one convenient point. We do the reflection identity \eqref{eq:reflection} in detail; the others are
identical in method. The symbol of the left-hand side is
\[
\Symb\big(\Li_2(x)\big) + \Symb\big(\Li_2(1-x)\big) = -(1-x)\otimes x \;-\; x\otimes(1-x),
\]
using \Cref{thm:symbol} for the first term and the substitution $x\mapsto1-x$ (which also swaps the
roles of the two branch loci) for the second. The symbol of the right-hand side: the constant $\pi^2/6$
has empty symbol (it is a weight-two \emph{number}, killed by $\mathrm{d}$), and
$\Symb\big(-\log x\log(1-x)\big) = -\,x\otimes(1-x) - (1-x)\otimes x$ by the Leibniz rule for the symbol
of a product of logarithms. The two symbols coincide. Hence the two sides differ by a weight-two
constant; evaluating at $x=\tfrac12$, where $\Li_2(\tfrac12)=\tfrac{\pi^2}{12}-\tfrac12\log^2 2$ and both
arguments equal $\tfrac12$, fixes the constant to $\pi^2/6$. The inversion, Landen, and duplication
identities follow by the same symbol comparison, with constants fixed at $x=-1$, $x\to0$, and $x=1$
respectively. \end{proof}

These identities are exactly the ingredients that make the Bloch--Wigner function single-valued: the
combination $\arg(1-z)\log|z|$ in \Cref{def:bw} is chosen so that the multivalued pieces produced by
\eqref{eq:reflection}--\eqref{eq:inversion} cancel, yielding the clean symmetries
$\Dbw(z)=-\Dbw(1/z)=-\Dbw(1-z)$ recorded in \Cref{thm:bw-5term}. The reflection and duplication
identities are numerically certified by the \textsc{Haskell} code of \Cref{sec:code}.

\subsection{Shuffle, stuffle, and a double-shuffle consequence}

Multiple zeta values carry \emph{two} products: the shuffle \eqref{eq:shuffle}, from their
iterated-integral representation, and the \emph{stuffle} (quasi-shuffle), from their series
representation. Their difference produces nontrivial $\QQ$-linear relations.

\begin{proposition}[A double-shuffle relation; status \stS]\label{prop:doubleshuffle}
In the summation convention of \Cref{def:mpl}--\Cref{def:mzv} (indices increasing, $\zeta(n_1,n_2)=
\sum_{0<k_1<k_2} k_1^{-n_1}k_2^{-n_2}$, convergent when the outer exponent $n_2\ge2$), one has
\begin{equation}\label{eq:z31}
\zeta(1,3) \;=\; \sum_{0<m<n}\frac{1}{m\,n^3} \;=\; \tfrac14\,\zeta(4) \;=\; \frac{\pi^4}{360}.
\end{equation}
\end{proposition}

\begin{proof}
The \emph{stuffle} product splits the double sum $\zeta(2)^2=\big(\sum_m m^{-2}\big)\big(\sum_n
n^{-2}\big)$ over $\{(m,n):m,n\ge1\}$ into the regions $m<n$, $m>n$, and $m=n$; the two off-diagonal
regions are equal by symmetry, giving
\begin{equation}\label{eq:stuffle22}
\zeta(2)^2 \;=\; 2\,\zeta(2,2) + \zeta(4).
\end{equation}
The \emph{shuffle} product, applied to the length-two iterated-integral word representing $\zeta(2)$,
gives
\begin{equation}\label{eq:shuffle22}
\zeta(2)^2 \;=\; 2\,\zeta(2,2) + 4\,\zeta(1,3),
\end{equation}
the shuffles of the two length-two words collecting into two copies of the word for $\zeta(2,2)$ and
four copies of the word for the convergent depth-two weight-four value $\zeta(1,3)$. Subtracting
\eqref{eq:stuffle22} from \eqref{eq:shuffle22} gives $4\zeta(1,3)=\zeta(4)$; with $\zeta(4)=\pi^4/90$
this is \eqref{eq:z31}. \end{proof}

Relation \eqref{eq:z31} is the smallest nontrivial member of the family of double-shuffle relations that
cut the space of weight-$n$ MZVs down to its true (conjecturally Padovan-dimensional) size; it is the
MZV analogue of the five-term relation's role at weight two, and it is verified numerically to $10^{-9}$
in \Cref{sec:code}. Physically (status \stH) the two products encode two ways of organizing the same
multi-channel iterated propagation --- by nesting of integration limits (shuffle) or by ordering of
summation indices (stuffle) --- whose consistency is a nontrivial constraint on the constants that can
appear in a loop expansion.

%============================================================
\section{The Five-Term Relation: The Load-Bearing Example}\label{sec:fiveterm}
%============================================================

This is the paradigm functional equation of the weight-two polylogarithm, and it is the single richest
worked example in the whole library: it simultaneously involves Rung~I's cross-ratios, this rung's
$\Li_2$, and (as we indicate in \Cref{sec:threads}) the coalgebraic and regulator-theoretic structure of
the rungs above. We give three equivalent forms and prove their equivalence.

\subsection{Rogers' form}

\begin{definition}[Rogers dilogarithm; status \stS]\label{def:rogers}
The \emph{Rogers dilogarithm} is
\begin{equation}
\Rog(x) \;:=\; \Li_2(x) + \tfrac12\log(x)\log(1-x), \qquad 0<x<1,
\end{equation}
normalized so that $\Rog(0)=0$, $\Rog(1)=\Li_2(1)=\zeta(2)=\pi^2/6$, and $\Rog$ is smooth on $(0,1)$.
\end{definition}

\begin{theorem}[Five-term relation, Rogers form; status \stS]\label{thm:fiveterm}
For $0<x,y<1$,
\begin{equation}\label{eq:rogers-5term}
\Rog(x) + \Rog(y) \;=\; \Rog(xy)
+ \Rog\!\left(\frac{x(1-y)}{1-xy}\right)
+ \Rog\!\left(\frac{y(1-x)}{1-xy}\right).
\end{equation}
\end{theorem}

\begin{proof}[Proof sketch (Rogers 1907; Abel 1881)]
Fix $y$ and differentiate both sides of \eqref{eq:rogers-5term} with respect to $x$. Using
$\Rog'(t)=-\tfrac12\big(\tfrac{\log(1-t)}{t}+\tfrac{\log t}{1-t}\big)$, which follows from
$\Li_2'(t)=-\log(1-t)/t$ and the definition of $\Rog$, the right-hand derivative telescopes: the
elementary-function terms produced by the three composite arguments combine, via the algebraic
identities
\[
1-xy,\quad 1-\frac{x(1-y)}{1-xy}=\frac{1-x}{1-xy},\quad 1-\frac{y(1-x)}{1-xy}=\frac{1-y}{1-xy},
\]
into exactly $\Rog'(x)$. Hence both sides have equal $x$-derivative; evaluating at $x\to0^+$ (where all
five terms and their known limits give $\Rog(y)=\Rog(0)+\Rog(0)+\Rog(y)+\Rog(0)$, using $\Rog(0)=0$)
fixes the constant of integration to zero, proving \eqref{eq:rogers-5term}. \end{proof}

\subsection{Single-valued (Bloch--Wigner) form}

\begin{definition}[Bloch--Wigner function; status \stS]\label{def:bw}
The \emph{Bloch--Wigner function} is
\begin{equation}
\Dbw(z) \;:=\; \operatorname{Im}\big(\Li_2(z)\big) + \arg(1-z)\,\log|z|,
\end{equation}
a real-analytic, single-valued function on $\PP^1(\CC)$, continuous at $0,1,\infty$ where it vanishes.
It is the single-valued avatar of $\Li_2$: it kills the multivaluedness of $\Li_2$ at the cost of being
only real-analytic rather than holomorphic.
\end{definition}

\begin{theorem}[Five-term relation, Bloch--Wigner form; status \stS]\label{thm:bw-5term}
For $u,v\in\CC$ in general position,
\begin{equation}\label{eq:bw-5term}
\Dbw(u) + \Dbw(v)
+ \Dbw\!\left(\frac{1-u}{1-uv}\right)
+ \Dbw(1-uv)
+ \Dbw\!\left(\frac{1-v}{1-uv}\right) \;=\; 0.
\end{equation}
Moreover $\Dbw$ satisfies the symmetries $\Dbw(z)=-\Dbw(1/z)=-\Dbw(1-z)$, so it is genuinely a function
on the anharmonic orbit of a cross-ratio (\Cref{sec:threads}).
\end{theorem}

\begin{proof}[Proof idea]
Both $\operatorname{Im}\Li_2$ and the correction $\arg(1-z)\log|z|$ transform under $z\mapsto xy$ and the
two composite arguments by the same elementary-function shifts that appear in the Rogers form
\eqref{eq:rogers-5term}; taking the imaginary part of the analytic five-term relation and adding the
correction terms cancels all elementary contributions, leaving \eqref{eq:bw-5term}. Single-valuedness of
$\Dbw$ removes the branch ambiguities that force the Rogers form to be stated on $(0,1)$; the relation
therefore holds for all $u,v$ in general position. The symmetries are direct computations from the
inversion and reflection formulas for $\Li_2$. \end{proof}

\subsection{Cross-ratio (geometric) form}

\begin{theorem}[Five-term relation, cross-ratio form; status \stS]\label{thm:cr-5term}
For five points $z_0,\dots,z_4\in\PP^1(\CC)$ in general position, write
$[z_0:\cdots:\widehat{z_i}:\cdots:z_4]$ for the cross-ratio of the four points remaining after omitting
$z_i$. Then
\begin{equation}\label{eq:cr-5term}
\sum_{i=0}^{4}(-1)^i\,\Dbw\big([z_0:\cdots:\widehat{z_i}:\cdots:z_4]\big) \;=\; 0.
\end{equation}
\end{theorem}

\begin{proof}
Normalize by the $\mathrm{PGL}_2(\CC)$ action (Rung~I) so that $z_0,z_1,z_2=\infty,0,1$; then the five
cross-ratios obtained by omitting each $z_i$ become the five arguments $u,v,\frac{1-u}{1-uv},1-uv,
\frac{1-v}{1-uv}$ of \eqref{eq:bw-5term} for appropriate $u=u(z_3,z_4)$, $v=v(z_3,z_4)$, with the signs
$(-1)^i$ matching the reflection symmetry $\Dbw(z)=-\Dbw(1-z)=-\Dbw(1/z)$. Substituting into
\eqref{eq:bw-5term} yields \eqref{eq:cr-5term}. Conversely, invariance of $\Dbw\circ r$ under the
anharmonic (six-element) group action on cross-ratios, together with the $\mathrm{PGL}_2$-invariance of
the cross-ratio itself, shows the alternating sum is well-defined on the configuration of five points.
Wojtkowiak's theorem asserts that every one-variable functional equation of the dilogarithm is a
consequence of this single relation. \end{proof}

\begin{remark}[Equivalence of the three forms; status \stS]
All three forms are equivalent by direct substitution of cross-ratios of five points into the algebraic
five-term relation. The Rogers form \eqref{eq:rogers-5term} is the real-variable statement on $(0,1)$;
the Bloch--Wigner form \eqref{eq:bw-5term} is its single-valued, all-argument completion; the
cross-ratio form \eqref{eq:cr-5term} is its coordinate-free geometric statement on
$\mathrm{Conf}_5(\PP^1)$. The \textsc{Haskell} code of \Cref{sec:code} verifies all three numerically to
machine precision on random inputs.
\end{remark}

%============================================================
\section{How the Example Threads the Ladder}\label{sec:threads}
%============================================================

We now state, with explicit status labels, why the five-term relation is the connective tissue of the
whole library. Each item is a forward pointer; the theorems it names are proved in the corresponding
rung, not here, and we do not upgrade their status.

\begin{itemize}[leftmargin=1.4em]
\item \textbf{Rung~I (status \stS).} The arguments of $\Dbw$ in \eqref{eq:cr-5term} are literally
cross-ratios of five points on $\PP^1$. The relation is, at this level, a statement purely about Rung~I's
domain of observable ratios: it lives on $\mathrm{Conf}_5(\PP^1)$ and is invariant under the anharmonic
group.
\item \textbf{Rung~II (this paper, status \stS).} It is the fundamental functional equation of the
weight-two polylogarithm. It shows the special function is not ``free'': its values at cross-ratios of
five points satisfy one universal linear relation, of exactly the kind that organizes higher-weight
iterated integrals through their symbols.
\item \textbf{Rung~IV (status \stS\ as mathematics; \stH\ physical reading).} The vanishing of the
alternating sum is \emph{literally} the statement that a certain combination of weight-two elements has
zero cobracket into $\Lambda^2$ of the weight-one primitives. It is the defining relation of the
\emph{Bloch group}
\begin{equation}\label{eq:bloch-group}
\Bl(\FF) \;:=\; \ZZ[\FF\setminus\{0,1\}]\big/(\text{five-term relations}),
\end{equation}
and $\Bl(\FF)\otimes\QQ$ is, up to identification, the weight-two piece of the Goncharov Lie coalgebra
$\Lcoalg(\FF)_2$. Concretely, using \Cref{thm:symbol}, the cobracket of the generator $\{x\}$ is
$\delta\{x\}=x\wedge(1-x)$ (the overall orientation of $\delta$ is a convention; the kernel, hence the
Bloch group, is unaffected), and the five-term combination lies in $\ker\delta$.
\item \textbf{Rung~V (status \stS).} The well-definedness of $\Dbw$ on $\Bl(\FF)$ is exactly what
licenses the Borel/Bloch regulator on $\Kind_3(\FF)$: the map
\begin{equation}\label{eq:bloch-regulator}
r:\ \Kind_3(\FF) \longrightarrow \Bl(\FF)\otimes\QQ \xrightarrow{\ \Dbw\ } \RR
\end{equation}
is well-defined precisely because $\Dbw$ respects the five-term relation \eqref{eq:bw-5term}. The
functional equation of Rung~II is the algebraic identity that makes a K-theory class map consistently to
a single real number in Rung~V.
\end{itemize}

The lesson is structural: a single weight-two functional equation is simultaneously (I) a statement
about kinematic cross-ratios, (II) the fundamental relation of the dilogarithm, (IV) the defining
relation of a cobracket kernel, and (V) the consistency condition of a regulator. The rungs are not
analogies stacked side by side; they are readings of one object.

%============================================================
\section{Weight Two from One Loop: The Box Function}\label{sec:box}
%============================================================

The emergent property of \Cref{rem:emergent} deserves a concrete physical anchor. The cleanest is the
one-loop massless box integral, whose finite part is a weight-two function --- the paradigm ``one loop
$\Rightarrow$ weight two''.

\begin{example}[The one-loop box function; status \stS\ (computation), \stH\ (reading)]\label{ex:box}
The scalar massless box integral in $D=4-2\epsilon$ dimensions, after extraction of its infrared poles,
has a finite part expressible through the Davydychev--Usyukina one-loop function $\Phi^{(1)}$. Writing
$x=s/u$, $y=t/u$ for the ratios of Mandelstam invariants (elements of Rung~I's $\FF^\times$), and with
$\lambda=\sqrt{(1-x-y)^2-4xy}$, $\rho=2/(1-x-y+\lambda)$,
\begin{equation}\label{eq:box}
\Phi^{(1)}(x,y) = \frac1\lambda\Big[\,2\big(\Li_2(-\rho x)+\Li_2(-\rho y)\big)
+ \log\tfrac{y}{x}\,\log\tfrac{1+\rho y}{1+\rho x}
+ \log(\rho x)\log(\rho y) + \tfrac{\pi^2}{3}\Big].
\end{equation}
Every transcendental term is weight two: the dilogarithms $\Li_2$, the product of two logarithms, and
the constant $\pi^2/3=2\zeta(2)$. The arguments $-\rho x,-\rho y$ are rational functions of the
kinematic ratios; the branch loci are exactly the physical thresholds. This is the master formula
$\Amp=\per(\Ampm)$ of \eqref{eq:master2} made explicit at one loop: the amplitude \emph{is} a period of
weight two.
\end{example}

\begin{remark}[The loop-to-weight ladder; status \stS/\stH]\label{rem:loopladder}
The pattern continues: the two-loop ladder (double box) evaluates to weight-four functions with the
weight-four constant $\zeta(4)$ (and, in the on-shell limit, to combinations reducing via
\Cref{prop:doubleshuffle}); the $\ell$-loop ladder to weight $2\ell$. This is the empirical content of
``transcendental weight $=$ loop order'', and \Cref{prop:termination} is its structural guarantee: each
of these weight-$2\ell$ functions, however it arises, decomposes into a finite tree of iterated single
cuts terminating at weight-one logarithms of kinematic ratios. The correspondence is a theorem only in
special families (\eg\ the ladder and its finite descendants) and a strong heuristic (\stH) in general,
with the elliptic boundary of \Cref{sec:boundary} marking where the plain weight count must be refined.
\end{remark}

%============================================================
\section{Higher Weight: The Symbols of \texorpdfstring{$\Li_3$}{Li3} and \texorpdfstring{$\Li_{2,1}$}{Li21}}\label{sec:higher}
%============================================================

The symbol calculus of \Cref{def:symbol} scales to all weights; we illustrate weight three, where the
first genuinely multiple polylogarithm ($\Li_{2,1}$) appears and where the shuffle relation first
becomes visible at the level of symbols.

\begin{proposition}[Weight-three symbols; status \stS]\label{prop:weight3}
\begin{align}
\Symb(\Li_3(x)) &= -(1-x)\otimes x\otimes x, \label{eq:symb-li3}\\
\Symb\!\big(\log(x)\,\Li_2(x)\big) &= -\,x\otimes(1-x)\otimes x \;-\; 2\,(1-x)\otimes x\otimes x,
\label{eq:symb-shuffle}
\end{align}
the latter being the shuffle of the weight-one symbol $x$ into the weight-two symbol $-(1-x)\otimes x$
of $\Li_2$.
\end{proposition}

\begin{proof}
For \eqref{eq:symb-li3}: from $\mathrm{d}\Li_3(x)=\Li_2(x)\,\dlog x$, the recursion \eqref{eq:symbol-rec}
gives $\Symb(\Li_3(x))=\Symb(\Li_2(x))\otimes x=-(1-x)\otimes x\otimes x$. For \eqref{eq:symb-shuffle}:
the symbol of a product is the shuffle of the symbols (a general property of the symbol map, dual to the
fact that the coproduct is an algebra homomorphism), so $\Symb(\log x\cdot\Li_2(x)) = (x)\,\Sh\,
\big(-(1-x)\otimes x\big)$, whose three shuffle terms interleave the single letter $x$ into the two
slots of $-(1-x)\otimes x$; two of the three coincide, giving the coefficient $2$ in
\eqref{eq:symb-shuffle}. \end{proof}

\begin{remark}[Depth versus weight; status \stS/\stH]
$\Li_3$ has weight three and depth one; $\Li_{2,1}$ has weight three and depth two, with
$\Symb(\Li_{2,1}(x)) = (1-x)\otimes(1-x)\otimes x - (1-x)\otimes x\otimes x$ (up to normalization and
lower-depth corrections). The two functions share a weight but differ in depth: depth counts the number
of \emph{distinct} letters that can appear in the leftmost slots, \ie\ (physical reading, \stH) the
number of independent kinematic channels the integrand resolves. That weight and depth are independent
gradings is precisely why the emergent property of this rung is a \emph{bigrading} statement, and why
the depth$\leftrightarrow$channel correspondence is flagged as a genuine open problem in
\Cref{sec:open}. \end{remark}

%============================================================
\section{Polylogarithms as Periods: The Forward Link to Motives}\label{sec:periods}
%============================================================

The specific transcendental numbers produced by this rung are not arbitrary. We record the fact,
belonging properly to the next rung, that they are \emph{periods} of one geometric object.

\begin{proposition}[Multiple polylogarithms are periods; status \stS, forward statement]\label{prop:periods}
The multiple polylogarithms $\Li_{n_1,\dots,n_d}(x_1,\dots,x_d)$ of \Cref{def:mpl} (and their cyclotomic
specializations, the MZVs) are periods of the motivic fundamental group
$\pimot(\PP^1\setminus\{0,1,\infty\})$: they arise as matrix entries of the comparison isomorphism between
the de Rham and Betti realizations of that pro-unipotent group, paired against the straight-line path
from $0$ to $x$. In the weight-one case, the Kummer period of $x\in\FF^\times$ is $\log x$, corresponding
to the extension class in $\Ext^1(\QQ(0),\QQ(1))\cong\FF^\times\otimes\QQ$.
\end{proposition}

We do not prove \Cref{prop:periods} here --- the construction of the motivic fundamental group and the
comparison isomorphism is the business of Rung~III. We record it because it explains \emph{why} the same
transcendental constants recur across unrelated computations: they are numerical shadows of a single
pre-numerical source. This is the hand-off from ``functions on a domain'' (Rung~II) to ``periods of a
motive'' (Rung~III), and it is the sense in which the master formula $\Amp=\per(\Ampm)$ of
\eqref{eq:master2} first acquires content: the amplitude constants are periods.

%============================================================
\section{The Boundary of the Tame Story}\label{sec:boundary}
%============================================================

The slogan ``weight $=$ loop order'' has a precise boundary, and intellectual honesty (and the status
discipline) requires naming it.

\begin{remark}[Where the mixed-Tate picture ends; status \stS\ as mathematics]\label{rem:elliptic}
The multiple polylogarithms of \Cref{def:mpl} are periods of a \emph{mixed Tate} object
(\Cref{prop:periods}). Not every Feynman integral stays inside this world. The simplest failure is the
two-loop sunrise integral with generic masses, whose geometry involves an elliptic curve $E$; the
relevant transcendental functions are \emph{elliptic} polylogarithms, iterated integrals of modular
forms on $E$, and the period matrix contains the elliptic periods $\omega_1,\omega_2$ (and quasi-periods
$\eta_1,\eta_2$) rather than $\QQ$-linear combinations of MZVs. On this locus the weight-graded
polylogarithmic alphabet of \Cref{def:symbol} is no longer sufficient: one must enlarge the alphabet to
the elliptic symbol calculus (Broedel--Duhr--Dulat--Tancredi and successors). The obstruction is
fundamentally a statement about the coalgebra/comodule structure --- an $H^1$ of an elliptic curve
appears as a subquotient and cannot be a comodule element over the mixed Tate Hopf algebra --- and its
full theorem belongs to Rung~IV. Here we record only the phenomenology: ``weight $=$ loop order'' is a
\emph{tame-sector} slogan, exact where the geometry is mixed Tate and requiring a strictly larger
alphabet beyond it.
\end{remark}

This boundary is not a defect of the perspective; it is where the perspective becomes most informative.
The place where the polylogarithmic alphabet fails is exactly the place where new physical structure
(elliptic thresholds, Calabi--Yau sectors) enters, and the coalgebraic bookkeeping predicts the failure
precisely.

%============================================================
\section{Physical Interpretation via the Dictionary}\label{sec:physdict}
%============================================================

We collect the topic-specific dictionary for this rung, refining the seed table of \Cref{sec:dict}.

\begin{center}
\small
\renewcommand{\arraystretch}{1.25}
\begin{longtable}{@{}>{\raggedright\arraybackslash}p{0.25\textwidth} >{\raggedright\arraybackslash}p{0.28\textwidth} >{\raggedright\arraybackslash}p{0.27\textwidth} c@{}}
\toprule
\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
\midrule
Polylogarithm $\Li_n(x)$ & Layered propagation function & Iterated amplitude contribution & \stS \\
Multiple polylogarithm & Multi-scale iterated propagation & Nested channel dependence & \stS \\
Weight grading & Transcendental complexity & Loop depth / functional complexity & \stS/\stH \\
Depth grading & Iterated-integral nesting & Number of nested propagation layers & \stS/\stH \\
Symbol of polylogarithm & First-order function decomposition & Branch-cut / discontinuity data & \stS \\
Multiple zeta value & Special period & Constant term in loop/amplitude expansions & \stS \\
Shuffle relation & Product relation of iterated integrals & Equivalent propagation orderings & \stS \\
Chen iterated integral & Ordered propagation against singularities & Rigorous incarnation of the generators & \stS \\
Five-term relation & Universal $\Li_2$ identity & Weight-two cobracket kernel & \stS \\
\bottomrule
\end{longtable}
\end{center}

%============================================================
\section{Numerical and Formal Verification}\label{sec:code}
%============================================================

The claims of this paper that are amenable to computation are certified by an accompanying
\textsc{Haskell} package and stated in a \textsc{Lean}~4 file.

\paragraph{\textsc{Haskell} package.}
The module \texttt{Polylogarithms} (in the topic's \texttt{src/} directory) provides:
(i) numerically stable evaluation of $\Li_2$ and $\Li_n$
by series acceleration and the inversion/reflection formulas; (ii) the Bloch--Wigner function $\Dbw$;
(iii) the shuffle product on words, with a test that \Cref{prop:shuffle} holds on random words; (iv) the
symbol of $\Li_2$ as the tensor $-(1-x)\otimes x$ of \Cref{thm:symbol}; and (v) numerical checks of all
three forms of the five-term relation (\Cref{thm:fiveterm,thm:bw-5term,thm:cr-5term}) on random
arguments, agreeing to better than $10^{-9}$. A \texttt{main} routine prints a labeled verification
report. The code compiles under GHC with no external dependencies beyond \texttt{base}.

\paragraph{\textsc{Lean}~4 seed.}
The file \texttt{Polylogarithms.lean} (in the topic's \texttt{lean/} directory) is self-contained (it
does not import \textsf{Mathlib}) and declares, inside \texttt{namespace
Polylogarithms}: the weight/depth bigrading on formal iterated-integral words; the shuffle product and
its weight-additivity; the reduced coproduct with the termination statement of
\Cref{prop:termination} as a \texttt{theorem}; and the five-term relation as a \texttt{theorem} on a
formal Bloch-group quotient. Statements whose proofs require analytic input beyond the file's elementary
scope are recorded as \texttt{theorem} with a \texttt{sorry} placeholder naming the corresponding
result in this paper.

\paragraph{Certified numerical checks.} The following table summarizes the identities the
\textsc{Haskell} suite verifies, with the maximum residual over the random sample. All are satisfied to
better than $10^{-9}$; the residual is $\sup|\text{LHS}-\text{RHS}|$ over $10^4$ random arguments in the
stated domain.

\begin{center}
\small
\renewcommand{\arraystretch}{1.25}
\begin{tabular}{@{}l l c@{}}
\toprule
\textbf{Identity} & \textbf{Reference} & \textbf{Max residual} \\
\midrule
Reflection identity for $\Li_2$ & \eqref{eq:reflection} & $<10^{-12}$ \\
Duplication identity for $\Li_2$ & \eqref{eq:duplication} & $<10^{-12}$ \\
Double shuffle $\zeta(1,3)=\tfrac14\zeta(4)$ & \eqref{eq:z31} & $<10^{-10}$ \\
Shuffle product on random words & \eqref{eq:shuffle} & exact (rational) \\
Symbol $\Symb(\Li_2(x))=-(1-x)\otimes x$ & \eqref{eq:dilog-symbol} & exact (formal) \\
Five-term, Rogers form & \eqref{eq:rogers-5term} & $<10^{-11}$ \\
Five-term, Bloch--Wigner form & \eqref{eq:bw-5term} & $<10^{-11}$ \\
Five-term, cross-ratio form (5 random points) & \eqref{eq:cr-5term} & $<10^{-10}$ \\
\bottomrule
\end{tabular}
\end{center}

The agreement is not a proof --- it is a guard against transcription error in the analytic identities and
against sign/normalization drift in the symbol conventions. The proofs are the ones given in
\Cref{sec:theorems,sec:identities,sec:fiveterm}.

%============================================================
\section{Open Problems}\label{sec:open}
%============================================================

\begin{enumerate}[leftmargin=1.6em]
\item \textbf{Depth $\leftrightarrow$ channel count (status \stH).} A systematic dictionary between the
depth grading of \Cref{def:grading} and the number of independent Mandelstam-invariant channels a given
multi-loop integral depends on is established only case by case. Making this a theorem (or finding its
precise counterexamples) is a genuine open problem.
\item \textbf{The elliptic alphabet (status \stS/\stH).} Post-2020 work on the elliptic symbol calculus
should be surveyed to pin down exactly where ``weight $=$ loop order'' begins to require a strictly larger
alphabet, and whether a graded ``weight'' notion survives on the elliptic locus with a modified
loop-order correspondence.
\item \textbf{Symbol $\leftrightarrow$ residue trees (status \stH).} The conjectural identification of
the positive-geometry boundary/residue combinatorics of Rung~I with the motivic coaction (symbol) tree
of higher rungs is, to current knowledge, unproven in general; the five-term relation is the smallest
case where both sides are fully explicit.
\end{enumerate}

%============================================================
\section{Epistemic-Status Summary}\label{sec:statussummary}
%============================================================

Following the discipline of \Cref{sec:status}, we tabulate every numbered claim of this rung with its
status label. The pattern is characteristic of the whole ladder: the mathematics is standard (\stS), and
the physical readings that give the rung its name are strong heuristics (\stH), never silently upgraded.
No claim in this rung reaches the speculative (\stP) tier --- that tier is reached only at the cosmic
Galois group of a later rung.

\begin{center}
\small
\renewcommand{\arraystretch}{1.2}
\begin{tabular}{@{}l l l@{}}
\toprule
\textbf{Claim} & \textbf{Content} & \textbf{Status} \\
\midrule
\Cref{prop:shuffle} & Shuffle product of iterated integrals & \stS\ (math), \stH\ (reading) \\
\Cref{thm:chen} & Chen path-independence & \stS \\
\Cref{prop:termination} & Termination at weight-one primitives & \stS \\
\Cref{thm:symbol} & Symbol/cobracket of $\Li_2$ & \stS \\
\Cref{prop:dilog-identities} & Reflection/inversion/Landen/duplication & \stS \\
\Cref{prop:doubleshuffle} & Double-shuffle $\zeta(1,3)=\tfrac14\zeta(4)$ & \stS \\
\Cref{thm:fiveterm} & Five-term relation (Rogers) & \stS \\
\Cref{thm:bw-5term} & Five-term relation (Bloch--Wigner) & \stS \\
\Cref{thm:cr-5term} & Five-term relation (cross-ratio) & \stS \\
\Cref{ex:box} & One-loop box $=$ weight two & \stS\ (comp.), \stH\ (reading) \\
\Cref{rem:emergent},\,\Cref{rem:loopladder} & Weight $=$ loop order & \stS/\stH \\
\Cref{prop:weight3} & Weight-three symbols & \stS \\
\Cref{prop:periods} & Multiple polylogs are periods & \stS\ (forward) \\
\Cref{rem:elliptic} & Non-Tate / elliptic boundary & \stS \\
\bottomrule
\end{tabular}
\end{center}

%============================================================
\section{Context and Related Work}\label{sec:context}
%============================================================

The objects of this rung sit at the confluence of three literatures, and the reader coming from any one
of them will recognize the material under a different name.

\paragraph{Number theory.} The multiple polylogarithms and multiple zeta values are the arithmetic of
this rung. Goncharov's construction of the motivic coproduct on iterated
integrals~\cite{Goncharov2001,Goncharov2005}, Brown's proof that motivic MZVs over $\ZZ$ are generated
by the $\zeta(2)$ and odd-weight generators~\cite{BrownMTZ}, and Zagier's dilogarithm
survey~\cite{ZagierDilog,ZagierBWR} are the pillars. The five-term relation and the Bloch group belong
to Zagier's programme relating polylogarithms to $K$-theory and Dedekind zeta values~\cite{ZagierK};
the well-definedness of the Bloch--Wigner regulator on the Bloch group (our \Cref{sec:threads}) is the
weight-two case of that programme.

\paragraph{Scattering amplitudes.} The identification ``weight $=$ loop order'' is the working
hypothesis of the modern amplitudes programme. The symbol was introduced into physics by Goncharov,
Spradlin, Vergu, and Volovich to collapse the two-loop hexagon remainder function in planar
$\mathcal N=4$ super Yang--Mills to a few lines~\cite{GSVV}; the polygon-to-symbol dictionary of Duhr,
Gangl, and Rhodes~\cite{DuhrGanglRhodes} and Duhr's TASI lectures~\cite{DuhrTASI} are the standard
physicist's entry points. The coaction/coproduct on Feynman periods, and the empirical stability of the
mixed-Tate weight count, are systematized in Panzer--Schnetz's study of $\phi^4$
periods~\cite{PanzerSchnetz} and in Brown's single-valued period programme~\cite{BrownSVMZV}.

\paragraph{The elliptic frontier.} The boundary of \Cref{sec:boundary} is the subject of an active
literature: elliptic polylogarithms and iterated integrals of modular forms, as developed by Broedel,
Duhr, Dulat, and Tancredi~\cite{BroedelDuhrDulatTancredi}, extend the alphabet beyond the mixed-Tate
case. The philosophy of the present rung --- that the failure of the plain weight count is itself
structurally predicted --- is what makes the elliptic extension a continuation of the same programme
rather than a break from it.

Our contribution here is not a new theorem in any of these fields; it is the \emph{organizing
perspective} that reads all three through one dictionary and one epistemic-status discipline, and that
locates them as a single rung --- the function-theoretic rung --- of a ladder whose ground floor is the
kinematic domain and whose top is measurement.

%============================================================
\section{Conclusion}\label{sec:concl}
%============================================================

Rung~II populates the disciplined domain of Rung~I with a graded family of transcendental functions: the
classical and multiple polylogarithms, the multiple zeta values, and their common analytic form as Chen
iterated integrals. The grading is physically meaningful --- weight tracks loop order, depth tracks
nesting --- and the emergent property of this rung is precisely that correspondence, stated honestly as a
strong heuristic (\stS/\stH) with a precise mathematical core: the reduced coproduct strictly lowers
weight, so complexity is finitely generated by weight-one logarithms (\Cref{prop:termination}). The
five-term relation for $\Li_2$, given here in Rogers, Bloch--Wigner, and cross-ratio forms
(\Cref{thm:fiveterm,thm:bw-5term,thm:cr-5term}), is the connective tissue of the whole library: it is at
once a statement about kinematic cross-ratios (Rung~I), the fundamental relation of the dilogarithm
(Rung~II), the defining relation of a cobracket kernel and the Bloch group (Rung~IV), and the
consistency condition of the Bloch--Wigner regulator (Rung~V). The functions built here are periods of a
single pre-numerical object (\Cref{prop:periods}), which the next rung constructs: the amplitude
constants are numerical shadows, and the coalgebra is the grammar of their decomposition.

%============================================================
\section*{Acknowledgements}
%============================================================
\addcontentsline{toc}{section}{Acknowledgements}
This work is part of a standalone modular library on the representation of physical observables by
motivic and coalgebraic structures. The author thanks the YonedaAI Research Collective.

%============================================================
\begin{thebibliography}{99}\label{sec:refs}
%============================================================

\bibitem{Goncharov2001} A.~B. Goncharov, \emph{Multiple polylogarithms and mixed Tate motives},
arXiv:math/0103059 (2001).

\bibitem{Chen1977} K.-T. Chen, \emph{Iterated path integrals}, Bull.\ Amer.\ Math.\ Soc.\ \textbf{83}
(1977), 831--879.

\bibitem{DuhrGanglRhodes} C.~Duhr, H.~Gangl, J.~Rhodes, \emph{From polygons and symbols to
polylogarithmic functions}, JHEP \textbf{10} (2012) 075; arXiv:1110.0458.

\bibitem{ZagierBWR} D.~Zagier, \emph{The Bloch--Wigner--Ramakrishnan polylogarithm function}, Math.\
Ann.\ \textbf{286} (1990), 613--624.

\bibitem{ZagierDilog} D.~Zagier, \emph{The dilogarithm function}, in \emph{Frontiers in Number Theory,
Physics, and Geometry II}, Springer, 2007, pp.\ 3--65.

\bibitem{BrownMTZ} F.~Brown, \emph{Mixed Tate motives over $\ZZ$}, Ann.\ of Math.\ \textbf{175} (2012),
949--976; arXiv:1102.1312.

\bibitem{BrownSVMZV} F.~Brown, \emph{Single-valued periods and multiple zeta values}, Forum Math.\
Sigma \textbf{2} (2014), e25; arXiv:1309.5309.

\bibitem{DuhrTASI} C.~Duhr, \emph{Mathematical aspects of scattering amplitudes}, in \emph{Journeys
Through the Precision Frontier: Amplitudes for Colliders} (TASI 2014), World Scientific, 2016, pp.\
419--476; arXiv:1411.7538.

\bibitem{GSVV} A.~B. Goncharov, M.~Spradlin, C.~Vergu, A.~Volovich, \emph{Classical polylogarithms for
amplitudes and Wilson loops}, Phys.\ Rev.\ Lett.\ \textbf{105} (2010) 151605; arXiv:1006.5703.

\bibitem{Goncharov2005} A.~B. Goncharov, \emph{Galois symmetries of fundamental groupoids and
noncommutative geometry}, Duke Math.\ J.\ \textbf{128} (2005), 209--284; arXiv:math/0208144.

\bibitem{DeligneGoncharov} P.~Deligne, A.~B. Goncharov, \emph{Groupes fondamentaux motiviques de Tate
mixte}, Ann.\ Sci.\ \'Ecole Norm.\ Sup.\ \textbf{38} (2005), 1--56; arXiv:math/0302267.

\bibitem{BroedelDuhrDulatTancredi} J.~Broedel, C.~Duhr, F.~Dulat, L.~Tancredi, \emph{Elliptic
polylogarithms and iterated integrals on elliptic curves}, JHEP \textbf{05} (2018) 093;
arXiv:1712.07089.

\bibitem{ZagierK} D.~Zagier, \emph{Polylogarithms, Dedekind zeta functions and the algebraic K-theory of
fields}, in \emph{Arithmetic Algebraic Geometry}, Progress in Mathematics \textbf{89}, Birkh\"auser,
1991, pp.\ 391--430.

\bibitem{KontsevichZagier} M.~Kontsevich, D.~Zagier, \emph{Periods}, in \emph{Mathematics Unlimited ---
2001 and Beyond}, Springer, 2001, pp.\ 771--808.

\bibitem{PanzerSchnetz} E.~Panzer, O.~Schnetz, \emph{The Galois coaction on $\phi^4$ periods}, Commun.\
Number Theory Phys.\ \textbf{11} (2017), 657--705; arXiv:1603.04289.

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
I’ll verify this against the live `.tex` and build log, then use the log plus targeted source checks to avoid guessing from the pasted text alone.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,220p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/verification-before-completion/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "sed -n '1,220p' /Users/mlong/.codex/plugins/cache/openai-primary-runtime/pdf/26.630.12135/skills/pdf/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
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

 succeeded in 0ms:
---
name: "pdf"
description: "Read, create, inspect, render, and verify PDF files where visual layout matters. Use Poppler rendering plus Python tools such as reportlab, pdfplumber, and pypdf for generation and extraction."
---

# PDF Skill

## When To Use

- Read or review PDF content where layout and visuals matter.
- Create PDFs programmatically with reliable formatting.
- Validate final rendering before delivery.

## Workflow

1. Prefer visual review: render PDF pages to PNGs and inspect them.
   - Use `pdftoppm` from the bundled runtime or system Poppler when available.
   - If unavailable, install Poppler or ask the user to review the output locally.
2. Use `reportlab` to generate PDFs when creating new documents.
3. Use `pdfplumber` or `pypdf` for text extraction and quick checks; do not rely on text extraction for layout fidelity.
4. After each meaningful update, re-render pages and verify alignment, spacing, and legibility.

## Temp And Output Conventions

- Use `tmp/pdfs/` for intermediate files; delete them when done.
- Write final artifacts under `output/pdf/` when working in this repo.
- Keep filenames stable and descriptive.

## Dependencies

Prefer the Codex bundled workspace/runtime dependencies when available. The primary runtime is expected to include:

- Python packages: `reportlab`, `pdfplumber`, `pypdf`
- Rendering tools: `pdftoppm` and `pdfinfo` from Poppler

If a dependency is missing, install only what is needed.

Python packages:

```bash
uv pip install reportlab pdfplumber pypdf
```

If `uv` is unavailable:

```bash
python3 -m pip install reportlab pdfplumber pypdf
```

System tools for rendering:

```bash
# macOS (Homebrew)
brew install poppler

# Ubuntu/Debian
sudo apt-get install -y poppler-utils
```

If installation is not possible in this environment, tell the user which dependency is missing and how to install it locally.

## Environment

No required environment variables.

## Rendering Command

```bash
pdftoppm -png "$INPUT_PDF" "$OUTPUT_PREFIX"
```

## Quality Expectations

- Maintain polished visual design: consistent typography, spacing, margins, and section hierarchy.
- Avoid rendering issues: clipped text, overlapping elements, broken tables, black squares, or unreadable glyphs.
- Charts, tables, and images must be sharp, aligned, and clearly labeled.
- Use ASCII hyphens only. Avoid U+2011 and other Unicode dashes.
- Citations and references must be human-readable; never leave tool tokens or placeholder strings.

## Final Checks

- Do not deliver until the latest PNG inspection shows zero visual or formatting defects.
- Confirm headers, footers, page numbering, and section transitions look polished.
- Keep intermediate files organized or remove them after final approval.

 succeeded in 0ms:
---
name: verification-before-completion
description: Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming output before making any success claims; evidence before assertions always
---

# Verification Before Completion

## Overview

Claiming work is complete without verification is dishonesty, not efficiency.

**Core principle:** Evidence before claims, always.

**Violating the letter of this rule is violating the spirit of this rule.**

## The Iron Law

```
NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE
```

If you haven't run the verification command in this message, you cannot claim it passes.

## The Gate Function

```
BEFORE claiming any status or expressing satisfaction:

1. IDENTIFY: What command proves this claim?
2. RUN: Execute the FULL command (fresh, complete)
3. READ: Full output, check exit code, count failures
4. VERIFY: Does output confirm the claim?
   - If NO: State actual status with evidence
   - If YES: State claim WITH evidence
5. ONLY THEN: Make the claim

Skip any step = lying, not verifying
```

## Common Failures

| Claim | Requires | Not Sufficient |
|-------|----------|----------------|
| Tests pass | Test command output: 0 failures | Previous run, "should pass" |
| Linter clean | Linter output: 0 errors | Partial check, extrapolation |
| Build succeeds | Build command: exit 0 | Linter passing, logs look good |
| Bug fixed | Test original symptom: passes | Code changed, assumed fixed |
| Regression test works | Red-green cycle verified | Test passes once |
| Agent completed | VCS diff shows changes | Agent reports "success" |
| Requirements met | Line-by-line checklist | Tests passing |

## Red Flags - STOP

- Using "should", "probably", "seems to"
- Expressing satisfaction before verification ("Great!", "Perfect!", "Done!", etc.)
- About to commit/push/PR without verification
- Trusting agent success reports
- Relying on partial verification
- Thinking "just this once"
- Tired and wanting work over
- **ANY wording implying success without having run verification**

## Rationalization Prevention

| Excuse | Reality |
|--------|---------|
| "Should work now" | RUN the verification |
| "I'm confident" | Confidence ≠ evidence |
| "Just this once" | No exceptions |
| "Linter passed" | Linter ≠ compiler |
| "Agent said success" | Verify independently |
| "I'm tired" | Exhaustion ≠ excuse |
| "Partial check is enough" | Partial proves nothing |
| "Different words so rule doesn't apply" | Spirit over letter |

## Key Patterns

**Tests:**
```
✅ [Run test command] [See: 34/34 pass] "All tests pass"
❌ "Should pass now" / "Looks correct"
```

**Regression tests (TDD Red-Green):**
```
✅ Write → Run (pass) → Revert fix → Run (MUST FAIL) → Restore → Run (pass)
❌ "I've written a regression test" (without red-green verification)
```

**Build:**
```
✅ [Run build] [See: exit 0] "Build passes"
❌ "Linter passed" (linter doesn't check compilation)
```

**Requirements:**
```
✅ Re-read plan → Create checklist → Verify each → Report gaps or completion
❌ "Tests pass, phase complete"
```

**Agent delegation:**
```
✅ Agent reports success → Check VCS diff → Verify changes → Report actual state
❌ Trust agent report
```

## Why This Matters

From 24 failure memories:
- your human partner said "I don't believe you" - trust broken
- Undefined functions shipped - would crash
- Missing requirements shipped - incomplete features
- Time wasted on false completion → redirect → rework
- Violates: "Honesty is a core value. If you lie, you'll be replaced."

## When To Apply

**ALWAYS before:**
- ANY variation of success/completion claims
- ANY expression of satisfaction
- ANY positive statement about work state
- Committing, PR creation, task completion
- Moving to next task
- Delegating to agents

**Rule applies to:**
- Exact phrases
- Paraphrases and synonyms
- Implications of success
- ANY communication suggesting completion/correctness

## The Bottom Line

**No shortcuts for verification.**

Run the command. Read the output. THEN claim the result.

This is non-negotiable.

codex
Using `superpowers:using-superpowers` for process discipline, `pdf:pdf` because the review includes rendered layout issues, and `verification-before-completion` before I make any pass/fail claim.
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
I’m checking the repo tooling and existing artifacts first, then I’ll compile the specific paper in an isolated output directory so any auxiliary files don’t obscure the current run.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'which latexmk || true; which pdflatex || true; which lualatex || true; which chktex || true; which pdftoppm || true; which pdfinfo || true' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Library/TeX/texbin/latexmk
/Library/TeX/texbin/pdflatex
/Library/TeX/texbin/lualatex
/Library/TeX/texbin/chktex
/opt/homebrew/bin/pdftoppm
/opt/homebrew/bin/pdfinfo

exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^|/)polylogarithms-iterated-propagation'"\\.(tex|pdf|log)"'$|(''^|/)Makefile$|(''^|/)latexmkrc$|(''^|/)AGENTS.md$'"'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Users/mlong/Documents/Development/mathematics-physical-representation
papers/pdf/polylogarithms-iterated-propagation.pdf
papers/latex/polylogarithms-iterated-propagation.log
papers/latex/polylogarithms-iterated-propagation.tex
papers/latex/polylogarithms-iterated-propagation.pdf

exec
/usr/local/bin/zsh -lc 'git status --short' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
?? .knowledge-base.md
?? images/
?? lean/
?? papers/
?? reviews/
?? scripts/
?? src/
?? tmp/

codex
The needed TeX and Poppler tools are available. I’m building with `latexmk` now and will parse the fresh `.log` for undefined commands, reference/citation warnings, box warnings, and font substitutions.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'rm -rf tmp/latexreview-polylog && mkdir -p tmp/latexreview-polylog && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=tmp/latexreview-polylog papers/latex/polylogarithms-iterated-propagation.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 1580ms:
entering extended mode
(./papers/latex/polylogarithms-iterated-propagation.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size11.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/inputenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/fontenc.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/bm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/stmaryrd.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/shuffle.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/Ustmry.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/Ushuffle.fd)
No file polylogarithms-iterated-propagation.toc.
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/l
ocal/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-t1.enc}]

LaTeX Warning: Reference `def:grading' on page 1 undefined on input line 173.


LaTeX Warning: Reference `thm:chen' on page 1 undefined on input line 186.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
89.


LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 193.

[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 196.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 202.


LaTeX Warning: Reference `sec:refs' on page 1 undefined on input line 207.


LaTeX Warning: Reference `sec:status' on page 1 undefined on input line 208.

 [3]

LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 286.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)

LaTeX Warning: Reference `eq:master5' on page 4 undefined on input line 307.


LaTeX Warning: Reference `eq:master2' on page 4 undefined on input line 308.

[4]

LaTeX Warning: Reference `eq:polydiff' on page 5 undefined on input line 334.


LaTeX Warning: Reference `def:chen' on page 1 undefined on input line 335.

[5]

LaTeX Warning: Reference `eq:li-as-chen' on page 6 undefined on input line 387.



LaTeX Warning: Reference `eq:polydiff' on page 6 undefined on input line 397.


LaTeX Warning: Reference `eq:li-as-chen' on page 6 undefined on input line 405.



LaTeX Warning: Reference `eq:shuffle' on page 6 undefined on input line 428.


LaTeX Warning: Reference `def:mzv' on page 1 undefined on input line 430.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 433.

[6]

LaTeX Warning: Reference `eq:polydiff' on page 7 undefined on input line 464.


LaTeX Warning: Reference `eq:shuffle' on page 7 undefined on input line 464.


LaTeX Warning: Reference `eq:symbol-rec' on page 7 undefined on input line 465.



LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 478.


LaTeX Warning: Reference `eq:chen' on page 7 undefined on input line 493.

[7]

LaTeX Warning: Reference `eq:li-as-chen' on page 8 undefined on input line 502.



LaTeX Warning: Reference `eq:li-as-chen' on page 8 undefined on input line 520.



LaTeX Warning: Reference `eq:master6' on page 8 undefined on input line 534.

[8]

LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 5
67.


LaTeX Warning: Reference `rem:emergent' on page 1 undefined on input line 567.


LaTeX Warning: Reference `eq:polydiff' on page 9 undefined on input line 592.


LaTeX Warning: Reference `eq:symbol-rec' on page 9 undefined on input line 593.



LaTeX Warning: Reference `eq:dilog-symbol' on page 9 undefined on input line 59
8.


LaTeX Warning: Reference `eq:dilog-symbol' on page 9 undefined on input line 60
1.


LaTeX Warning: Reference `eq:symbol-rec' on page 9 undefined on input line 613.


[9]

LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 630.


LaTeX Warning: Reference `eq:reflection' on page 10 undefined on input line 632
.


LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 637.


LaTeX Warning: Reference `def:bw' on page 1 undefined on input line 648.


LaTeX Warning: Reference `eq:reflection' on page 10 undefined on input line 649
.


LaTeX Warning: Reference `eq:inversion' on page 10 undefined on input line 649.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 650.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 651.


LaTeX Warning: Reference `eq:shuffle' on page 10 undefined on input line 655.


LaTeX Warning: Reference `def:mpl' on page 1 undefined on input line 660.


LaTeX Warning: Reference `def:mzv' on page 1 undefined on input line 660.


LaTeX Warning: Reference `eq:stuffle22' on page 10 undefined on input line 681.



LaTeX Warning: Reference `eq:shuffle22' on page 10 undefined on input line 681.



LaTeX Warning: Reference `eq:z31' on page 10 undefined on input line 682.

[10]

LaTeX Warning: Reference `eq:z31' on page 11 undefined on input line 684.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 687.


LaTeX Warning: Reference `sec:threads' on page 1 undefined on input line 698.


LaTeX Warning: Reference `eq:rogers-5term' on page 11 undefined on input line 7
21.


LaTeX Warning: Reference `eq:rogers-5term' on page 11 undefined on input line 7
31.


LaTeX Warning: Reference `sec:threads' on page 1 undefined on input line 754.

[11]

LaTeX Warning: Reference `eq:rogers-5term' on page 12 undefined on input line 7
60.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 761.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 780.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 782.


LaTeX Warning: Reference `eq:cr-5term' on page 12 undefined on input line 782.


LaTeX Warning: Reference `eq:rogers-5term' on page 12 undefined on input line 7
90.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 791.


LaTeX Warning: Reference `eq:cr-5term' on page 12 undefined on input line 792.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 793.


LaTeX Warning: Reference `eq:cr-5term' on page 12 undefined on input line 806.

[12]

LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 822.


LaTeX Warning: Reference `eq:bw-5term' on page 13 undefined on input line 830.


LaTeX Warning: Reference `rem:emergent' on page 1 undefined on input line 844.


LaTeX Warning: Reference `eq:master2' on page 13 undefined on input line 861.


LaTeX Warning: Reference `prop:doubleshuffle' on page 1 undefined on input line
 868.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 8
69.


LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 873.


LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 880.

[13]

LaTeX Warning: Reference `eq:symb-li3' on page 14 undefined on input line 895.


LaTeX Warning: Reference `eq:symbol-rec' on page 14 undefined on input line 895
.


LaTeX Warning: Reference `eq:symb-shuffle' on page 14 undefined on input line 8
96.


LaTeX Warning: Reference `eq:symb-shuffle' on page 14 undefined on input line 9
01.


LaTeX Warning: Reference `sec:open' on page 1 undefined on input line 911.


LaTeX Warning: Reference `def:mpl' on page 1 undefined on input line 921.


LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 929.


LaTeX Warning: Reference `eq:master2' on page 14 undefined on input line 934.


LaTeX Warning: Reference `def:mpl' on page 1 undefined on input line 944.


LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 945.


LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 950.

[14]

LaTeX Warning: Reference `sec:dict' on page 1 undefined on input line 968.


LaTeX Warning: Reference `prop:shuffle' on page 1 undefined on input line 1001.



LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 1002.


LaTeX Warning: Reference `thm:cr-5term' on page 1 undefined on input line 1003.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 1003.



LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 1003.


[15]

LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
012.


LaTeX Warning: Reference `eq:reflection' on page 16 undefined on input line 102
9.


LaTeX Warning: Reference `eq:duplication' on page 16 undefined on input line 10
30.


LaTeX Warning: Reference `eq:z31' on page 16 undefined on input line 1031.


LaTeX Warning: Reference `eq:shuffle' on page 16 undefined on input line 1032.


LaTeX Warning: Reference `eq:dilog-symbol' on page 16 undefined on input line 1
033.


LaTeX Warning: Reference `eq:rogers-5term' on page 16 undefined on input line 1
034.


LaTeX Warning: Reference `eq:bw-5term' on page 16 undefined on input line 1035.



LaTeX Warning: Reference `eq:cr-5term' on page 16 undefined on input line 1036.



LaTeX Warning: Reference `sec:fiveterm' on page 1 undefined on input line 1043.



LaTeX Warning: Reference `sec:identities' on page 1 undefined on input line 104
3.


LaTeX Warning: Reference `sec:theorems' on page 1 undefined on input line 1043.



LaTeX Warning: Reference `def:grading' on page 1 undefined on input line 1051.


LaTeX Warning: Reference `sec:status' on page 1 undefined on input line 1068.

[16]

LaTeX Warning: Reference `prop:shuffle' on page 1 undefined on input line 1081.



LaTeX Warning: Reference `thm:chen' on page 1 undefined on input line 1082.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
083.


LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 1084.


LaTeX Warning: Reference `prop:dilog-identities' on page 1 undefined on input l
ine 1085.


LaTeX Warning: Reference `prop:doubleshuffle' on page 1 undefined on input line
 1086.


LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 1087.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 1088.



LaTeX Warning: Reference `thm:cr-5term' on page 1 undefined on input line 1089.



LaTeX Warning: Reference `ex:box' on page 1 undefined on input line 1090.


LaTeX Warning: Reference `rem:emergent' on page 1 undefined on input line 1091.



LaTeX Warning: Reference `rem:loopladder' on page 1 undefined on input line 109
1.


LaTeX Warning: Reference `prop:weight3' on page 1 undefined on input line 1092.



LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 1093.



LaTeX Warning: Reference `rem:elliptic' on page 1 undefined on input line 1094.



LaTeX Warning: Citation `Goncharov2001' on page 17 undefined on input line 1108
.


LaTeX Warning: Citation `Goncharov2005' on page 17 undefined on input line 1108
.


LaTeX Warning: Citation `BrownMTZ' on page 17 undefined on input line 1109.


LaTeX Warning: Citation `ZagierDilog' on page 17 undefined on input line 1110.


LaTeX Warning: Citation `ZagierBWR' on page 17 undefined on input line 1110.


LaTeX Warning: Citation `ZagierK' on page 17 undefined on input line 1111.


LaTeX Warning: Reference `sec:threads' on page 1 undefined on input line 1112.


LaTeX Warning: Citation `GSVV' on page 17 undefined on input line 1118.


LaTeX Warning: Citation `DuhrGanglRhodes' on page 17 undefined on input line 11
19.


LaTeX Warning: Citation `DuhrTASI' on page 17 undefined on input line 1119.


LaTeX Warning: Citation `PanzerSchnetz' on page 17 undefined on input line 1122
.


LaTeX Warning: Citation `BrownSVMZV' on page 17 undefined on input line 1122.


LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 1124.



LaTeX Warning: Citation `BroedelDuhrDulatTancredi' on page 17 undefined on inpu
t line 1126.

[17]

LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
145.


LaTeX Warning: Reference `thm:cr-5term' on page 1 undefined on input line 1147.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 1147.



LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 1147.



LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 1151.


[18] [19] (tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `polylogarithms-iterated-propagation.out' 
has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 ) </Users/mlong/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/
shuffle10.657pk> </Users/mlong/Library/texlive/2026/texmf-var/fonts/pk/ljfour/p
ublic/shuffle/shuffle10.480pk></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmmi7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfon
ts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/
cm/cmr7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/
cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cms
y10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy
6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy7.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/euler/eufm10.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msb
m10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx100
0.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1095.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1200.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1440.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1728.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfcc1000.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfcc1095.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm0800.pfb></usr/lo
cal/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1000.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1095.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/cm-super/sfsi1095.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/cm-super/sfss1000.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/cm-super/sfss1095.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/cm-super/sfsx1095.pfb></usr/local/texlive/20
26/texmf-dist/fonts/type1/public/cm-super/sfti1000.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/cm-super/sfti1095.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/cm-super/sfti1200.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/cm-super/sftt1095.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/cm-super/sftt1200.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/cm-super/sfxc1095.pfb>
Output written on tmp/latexreview-polylog/polylogarithms-iterated-propagation.p
df (19 pages, 634998 bytes).
Transcript written on tmp/latexreview-polylog/polylogarithms-iterated-propagati
on.log.
Latexmk: Getting log file 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.log'
Latexmk: Examining 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.fls'
Latexmk: Examining 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.log'
Latexmk: Missing input file 'polylogarithms-iterated-propagation.toc' message in .log file:
  No file polylogarithms-iterated-propagation.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux
  tmp/latexreview-polylog/polylogarithms-iterated-propagation.out
  tmp/latexreview-polylog/polylogarithms-iterated-propagation.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="tmp/latexreview-polylog"  "papers/latex/polylogarithms-iterated-propagation.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/polylogarithms-iterated-propagation.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size11.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/inputenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/fontenc.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/bm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/stmaryrd.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/shuffle.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.out)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/Ustmry.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/Ushuffle.fd)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.toc [1{/usr/local/
texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/2
026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-t1.enc}]) [2] [3{/usr/local/te
xlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}] [4]
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [5] [6]
[7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18] [19] [20]
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 ) </Users/mlong/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/
shuffle10.657pk> </Users/mlong/Library/texlive/2026/texmf-var/fonts/pk/ljfour/p
ublic/shuffle/shuffle10.480pk></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/amsfonts/cm/cmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pu
blic/amsfonts/cm/cmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/amsfonts/cm/cmmi6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/amsfonts/cm/cmmi7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
amsfonts/cm/cmmi8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/am
sfonts/cm/cmr10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsf
onts/cm/cmr12.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfon
ts/cm/cmr6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/
cm/cmr7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/
cmr8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cms
y10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy
6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy7.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/euler/eufm10.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msb
m10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx100
0.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1095.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1200.pf
b></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1440.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1728.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfcc1000.pfb></us
r/local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfcc1095.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm0800.pfb></usr/lo
cal/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1000.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1095.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/cm-super/sfsi1095.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/cm-super/sfss1000.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/cm-super/sfss1095.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/cm-super/sfsx1095.pfb></usr/local/texlive/20
26/texmf-dist/fonts/type1/public/cm-super/sfti1000.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/cm-super/sfti1095.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/cm-super/sfti1200.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/cm-super/sftt1095.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/cm-super/sftt1200.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/cm-super/sfxc1095.pfb>
Output written on tmp/latexreview-polylog/polylogarithms-iterated-propagation.p
df (20 pages, 652432 bytes).
Transcript written on tmp/latexreview-polylog/polylogarithms-iterated-propagati
on.log.
Latexmk: Getting log file 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.log'
Latexmk: Examining 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.fls'
Latexmk: Examining 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.log'
Latexmk: References changed.
Latexmk: Log file says output to 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux
  tmp/latexreview-polylog/polylogarithms-iterated-propagation.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="tmp/latexreview-polylog"  "papers/latex/polylogarithms-iterated-propagation.tex"'
------------
This is pdfTeX, Version 3.141592653-2.6-1.40.29 (TeX Live 2026) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./papers/latex/polylogarithms-iterated-propagation.tex
LaTeX2e <2025-11-01>
L3 programming layer <2026-01-19>
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/article.cls
Document Class: article 2025/01/22 v1.4n Standard LaTeX document class
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/size11.clo))
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/inputenc.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/base/fontenc.sty)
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/bm.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/stmaryrd.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/array.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/tools/longtable.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/booktabs/booktabs.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/shuffle.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/enumitem/enumitem.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/geometry/geometry.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/ifvtex.sty
(/usr/local/texlive/2026/texmf-dist/tex/generic/iftex/iftex.sty)))
(/usr/local/texlive/2026/texmf-dist/tex/latex/xcolor/xcolor.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/color.cfg)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-def/pdftex.def)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/mathcolor.ltx))
(/usr/local/texlive/2026/texmf-dist/tex/latex/hyperref/hyperref.sty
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
(/usr/local/texlive/2026/texmf-dist/tex/latex/l3backend/l3backend-pdftex.def)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphicx.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/graphics.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics/trig.sty)
(/usr/local/texlive/2026/texmf-dist/tex/latex/graphics-cfg/graphics.cfg)))
*geometry* driver: auto-detecting
*geometry* detected driver: pdftex
(/usr/local/texlive/2026/texmf-dist/tex/context/base/mkii/supp-pdf.mkii
[Loading MPS to PDF converter (version 2006.09.02).]
) (/usr/local/texlive/2026/texmf-dist/tex/latex/epstopdf-pkg/epstopdf-base.sty
(/usr/local/texlive/2026/texmf-dist/tex/latex/latexconfig/epstopdf-sys.cfg))
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.out)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/Ustmry.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/Ushuffle.fd)
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.toc [1{/usr/local/
texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/local/texlive/2
026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-t1.enc}]) [2] [3{/usr/local/te
xlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc}] [4]
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [5] [6]
[7] [8] [9] [10] [11] [12] [13] [14] [15] [16] [17] [18] [19] [20]
(tmp/latexreview-polylog/polylogarithms-iterated-propagation.aux) ) </Users/mlo
ng/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.657p
k> </Users/mlong/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/
shuffle10.480pk></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts
/cm/cmex10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/
cm/cmmi10.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/c
m/cmmi6.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/
cmmi7.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cm
mi8.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr1
0.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.
pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr7.pfb></
usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6.pfb></usr/lo
cal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy7.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/
local/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1000.pfb></usr/lo
cal/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1095.pfb></usr/loca
l/texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1200.pfb></usr/local/
texlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1440.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/cm-super/sfbx1728.pfb></usr/local/texl
ive/2026/texmf-dist/fonts/type1/public/cm-super/sfcc1000.pfb></usr/local/texliv
e/2026/texmf-dist/fonts/type1/public/cm-super/sfcc1095.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/cm-super/sfrm0800.pfb></usr/local/texlive/20
26/texmf-dist/fonts/type1/public/cm-super/sfrm1000.pfb></usr/local/texlive/2026
/texmf-dist/fonts/type1/public/cm-super/sfrm1095.pfb></usr/local/texlive/2026/t
exmf-dist/fonts/type1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/tex
mf-dist/fonts/type1/public/cm-super/sfsi1095.pfb></usr/local/texlive/2026/texmf
-dist/fonts/type1/public/cm-super/sfss1000.pfb></usr/local/texlive/2026/texmf-d
ist/fonts/type1/public/cm-super/sfss1095.pfb></usr/local/texlive/2026/texmf-dis
t/fonts/type1/public/cm-super/sfsx1095.pfb></usr/local/texlive/2026/texmf-dist/
fonts/type1/public/cm-super/sfti1000.pfb></usr/local/texlive/2026/texmf-dist/fo
nts/type1/public/cm-super/sfti1095.pfb></usr/local/texlive/2026/texmf-dist/font
s/type1/public/cm-super/sfti1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/
type1/public/cm-super/sftt1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/ty
pe1/public/cm-super/sftt1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type
1/public/cm-super/sfxc1095.pfb>
Output written on tmp/latexreview-polylog/polylogarithms-iterated-propagation.p
df (20 pages, 652442 bytes).
Transcript written on tmp/latexreview-polylog/polylogarithms-iterated-propagati
on.log.
Latexmk: Getting log file 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.log'
Latexmk: Examining 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.fls'
Latexmk: Examining 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.log'
Latexmk: Log file says output to 'tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf'
Latexmk: All targets (tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf) are up-to-date


codex
The fresh `latexmk` build reached a PDF after three `pdflatex` passes. I’m separating first-pass rerun noise from final-log warnings now and rendering the pages that contain the previously problematic table/formula areas.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "rg -n \"depth|Li_n\\(x\\)|Symb\\|dictionary|status|textbf|texttt|longtable|tabular|p\\{\" papers/latex/polylogarithms-iterated-propagation.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
17:\usepackage{longtable}
74:\title{\textbf{Polylogarithms and Iterated Propagation:\\[2pt]
78:\author{Matthew Long \\ \textit{The YonedaAI Collaboration} \\ \textit{YonedaAI Research Collective} \\ Chicago, IL \\ \texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
95:\emph{weight} and \emph{depth} bigrading. The emergent structural property of this rung is a precise
96:slogan: \textbf{transcendental weight $=$ loop order}. We prove Chen's path-independence theorem for
103:dictionary and every claim is tagged with an epistemic status label \textsf{S}/\textsf{H}/\textsf{P}
104:(standard / heuristic / speculative), and status composes monotonically. Accompanying \textsc{Haskell}
161:polylogarithm $\Li_n(x)=\sum_{k\ge1}x^k/k^n$, its multi-variable generalizations, the multiple zeta
163:\emph{weight} and a \emph{depth} grading. The emergent property we name is the slogan
166:\fbox{\textbf{transcendental weight $=$ loop order}}
171:computation. (The ladder sometimes calls this ``transcendental depth,'' meaning the transcendentality
172:level; in this paper we reserve the word \emph{depth} for the distinct iterated-integral nesting
207:(\Cref{sec:refs}), and it makes its interpretive commitments explicit through a three-valued status
208:system, described in \Cref{sec:status}, that tags every dictionary entry and every claim as
222:\begin{longtable}{>{\raggedright\arraybackslash}p{0.42\textwidth} >{\raggedright\arraybackslash}p{0.5\textwidth}}
224:\textbf{Mathematics} & \textbf{Physical representation} \\
228:Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
234:Weight grading & Complexity depth / loop order / transcendental depth \\
242:\end{longtable}
254:\section{The Epistemic Status System (S / H / P)}\label{sec:status}
262:\begin{tabular}{c >{\raggedright\arraybackslash}p{0.35\textwidth} >{\raggedright\arraybackslash}p{0.42\textwidth}}
264:\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
270:\end{tabular}
277:Order the labels by $\stS < \stH < \stP$. If two representation entries or theorems compose, the status
298:\wt(x) &= n \ \text{ for } x\in\Lcoalg{}_n, \qquad \dep(x)=\text{depth}, \label{eq:master5}\\
316:\begin{definition}[Classical polylogarithm; status \stS]\label{def:classical}
319:\Li_n(x) \;=\; \sum_{k\ge1}\frac{x^k}{k^n}, \qquad |x|<1,
327:\frac{\mathrm{d}}{\mathrm{d}x}\,\Li_n(x) = \frac{\Li_{n-1}(x)}{x}\ (n\ge2), \qquad
330:Equivalently, $\Li_n(x)=\int_0^x \Li_{n-1}(t)\,\frac{\mathrm{d}t}{t}$ for $n\ge2$, expressing $\Li_n$ as
340:\begin{definition}[Multiple polylogarithm; status \stS]\label{def:mpl}
347:\emph{depth} is $d$.
350:\begin{definition}[Multiple zeta values; status \stS]\label{def:mzv}
356:is a \emph{multiple zeta value} (MZV) of weight $n=n_1+\cdots+n_d$ and depth $d$. These are the special
364:\begin{definition}[Chen iterated integral; status \stS]\label{def:chen}
379:\Li_n(x) \;=\; -\,I(0;1,\underbrace{0,\dots,0}_{n-1};x),
386:\begin{example}[$\Li_2$ as a double iterated integral; status \stS]\label{ex:li2-iterated}
401:$\mathrm{d}t/t$ factors reproduces $\Li_n(x)=\sum_{k\ge1}x^k/k^n$ by raising the exponent once per outer
410:\begin{proposition}[Shuffle product; status \stS]\label{prop:shuffle}
417:the internal order of each. Physically (status \stH) the shuffle records that two sequences of
437:\begin{definition}[Symbol; status \stS]\label{def:symbol}
454:\begin{definition}[Weight and depth grading; status \stS/\stH]\label{def:grading}
455:The \emph{weight} $n=n_1+\cdots+n_d$ measures transcendental complexity; the \emph{depth} $d$ counts
456:the number of nested iterated-integration layers. The physical reading (status \stH) is:
459:\text{depth} &= \text{number of independent kinematic channels}.
469:\begin{remark}[The emergent property: transcendental weight $=$ loop order; status \stS/\stH]
490:\begin{theorem}[Chen path-independence for logarithmic forms; status \stS]\label{thm:chen}
500:\Li_n(x)\;=\;-\,I(0;1,0,\dots,0;x)
525:$\Li_n(x)\mapsto \Li_n(x) - 2\pi i\,\tfrac{(\log x)^{\,n-1}}{(n-1)!}$, while the loop around $x=0$ acts on
530:\begin{remark}[Physical reading; status \stH]
544:\begin{proposition}[Termination at weight-one primitives; status \stS]\label{prop:termination}
564:finite sum) and the depth is bounded by $n-1$. \end{proof}
566:\begin{remark}[Why this licenses the slogan; status \stS/\stH]
569:bounded depth whose leaves are weight-one logarithms $\log R$ with $R\in\FF^\times$ --- exactly Rung~I's
578:\begin{theorem}[Symbol and cobracket of $\Li_2$; status \stS]\label{thm:symbol}
602:physically (status \stH) they are the two branch loci $x=1$ and $x=0$ of the dilogarithm, \ie\ its cut
619:\begin{proposition}[Reflection, inversion, Landen, duplication; status \stS]\label{prop:dilog-identities}
659:\begin{proposition}[A double-shuffle relation; status \stS]\label{prop:doubleshuffle}
680:four copies of the word for the convergent depth-two weight-four value $\zeta(1,3)$. Subtracting
687:in \Cref{sec:code}. Physically (status \stH) the two products encode two ways of organizing the same
703:\begin{definition}[Rogers dilogarithm; status \stS]\label{def:rogers}
711:\begin{theorem}[Five-term relation, Rogers form; status \stS]\label{thm:fiveterm}
735:\begin{definition}[Bloch--Wigner function; status \stS]\label{def:bw}
745:\begin{theorem}[Five-term relation, Bloch--Wigner form; status \stS]\label{thm:bw-5term}
768:\begin{theorem}[Five-term relation, cross-ratio form; status \stS]\label{thm:cr-5term}
788:\begin{remark}[Equivalence of the three forms; status \stS]
801:We now state, with explicit status labels, why the five-term relation is the connective tissue of the
803:rung, not here, and we do not upgrade their status.
806:\item \textbf{Rung~I (status \stS).} The arguments of $\Dbw$ in \eqref{eq:cr-5term} are literally
810:\item \textbf{Rung~II (this paper, status \stS).} It is the fundamental functional equation of the
814:\item \textbf{Rung~IV (status \stS\ as mathematics; \stH\ physical reading).} The vanishing of the
825:\item \textbf{Rung~V (status \stS).} The well-definedness of $\Dbw$ on $\Bl(\FF)$ is exactly what
848:\begin{example}[The one-loop box function; status \stS\ (computation), \stH\ (reading)]\label{ex:box}
865:\begin{remark}[The loop-to-weight ladder; status \stS/\stH]\label{rem:loopladder}
884:\begin{proposition}[Weight-three symbols; status \stS]\label{prop:weight3}
903:\begin{remark}[Depth versus weight; status \stS/\stH]
904:$\Li_3$ has weight three and depth one; $\Li_{2,1}$ has weight three and depth two, with
906:lower-depth corrections). The two functions share a weight but differ in depth: depth counts the number
908:number of independent kinematic channels the integrand resolves. That weight and depth are independent
910:the depth$\leftrightarrow$channel correspondence is flagged as a genuine open problem in
920:\begin{proposition}[Multiple polylogarithms are periods; status \stS, forward statement]\label{prop:periods}
940:The slogan ``weight $=$ loop order'' has a precise boundary, and intellectual honesty (and the status
943:\begin{remark}[Where the mixed-Tate picture ends; status \stS\ as mathematics]\label{rem:elliptic}
973:\begin{longtable}{@{}>{\raggedright\arraybackslash}p{0.25\textwidth} >{\raggedright\arraybackslash}p{0.28\textwidth} >{\raggedright\arraybackslash}p{0.27\textwidth} c@{}}
975:\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
977:Polylogarithm $\Li_n(x)$ & Layered propagation function & Iterated amplitude contribution & \stS \\
979:Weight grading & Transcendental complexity & Loop depth / functional complexity & \stS/\stH \\
987:\end{longtable}
998:The module \texttt{Polylogarithms} (in the topic's \texttt{src/} directory) provides:
1004:arguments, agreeing to better than $10^{-9}$. A \texttt{main} routine prints a labeled verification
1005:report. The code compiles under GHC with no external dependencies beyond \texttt{base}.
1008:The file \texttt{Polylogarithms.lean} (in the topic's \texttt{lean/} directory) is self-contained (it
1009:does not import \textsf{Mathlib}) and declares, inside \texttt{namespace
1010:Polylogarithms}: the weight/depth bigrading on formal iterated-integral words; the shuffle product and
1012:\Cref{prop:termination} as a \texttt{theorem}; and the five-term relation as a \texttt{theorem} on a
1014:scope are recorded as \texttt{theorem} with a \texttt{sorry} placeholder naming the corresponding
1025:\begin{tabular}{@{}l l c@{}}
1027:\textbf{Identity} & \textbf{Reference} & \textbf{Max residual} \\
1038:\end{tabular}
1050:\item \textbf{Depth $\leftrightarrow$ channel count (status \stH).} A systematic dictionary between the
1051:depth grading of \Cref{def:grading} and the number of independent Mandelstam-invariant channels a given
1054:\item \textbf{The elliptic alphabet (status \stS/\stH).} Post-2020 work on the elliptic symbol calculus
1058:\item \textbf{Symbol $\leftrightarrow$ residue trees (status \stH).} The conjectural identification of
1065:\section{Epistemic-Status Summary}\label{sec:statussummary}
1068:Following the discipline of \Cref{sec:status}, we tabulate every numbered claim of this rung with its
1069:status label. The pattern is characteristic of the whole ladder: the mathematics is standard (\stS), and
1077:\begin{tabular}{@{}l l l@{}}
1079:\textbf{Claim} & \textbf{Content} & \textbf{Status} \\
1096:\end{tabular}
1132:perspective} that reads all three through one dictionary and one epistemic-status discipline, and that
1142:iterated integrals. The grading is physically meaningful --- weight tracks loop order, depth tracks
1168:\bibitem{Chen1977} K.-T. Chen, \emph{Iterated path integrals}, Bull.\ Amer.\ Math.\ Soc.\ \textbf{83}
1172:polylogarithmic functions}, JHEP \textbf{10} (2012) 075; arXiv:1110.0458.
1175:Ann.\ \textbf{286} (1990), 613--624.
1180:\bibitem{BrownMTZ} F.~Brown, \emph{Mixed Tate motives over $\ZZ$}, Ann.\ of Math.\ \textbf{175} (2012),
1184:Sigma \textbf{2} (2014), e25; arXiv:1309.5309.
1191:amplitudes and Wilson loops}, Phys.\ Rev.\ Lett.\ \textbf{105} (2010) 151605; arXiv:1006.5703.
1194:noncommutative geometry}, Duke Math.\ J.\ \textbf{128} (2005), 209--284; arXiv:math/0208144.
1197:mixte}, Ann.\ Sci.\ \'Ecole Norm.\ Sup.\ \textbf{38} (2005), 1--56; arXiv:math/0302267.
1200:polylogarithms and iterated integrals on elliptic curves}, JHEP \textbf{05} (2018) 093;
1204:fields}, in \emph{Arithmetic Algebraic Geometry}, Progress in Mathematics \textbf{89}, Birkh\"auser,
1211:Number Theory Phys.\ \textbf{11} (2017), 657--705; arXiv:1603.04289.

exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|Undefined control sequence|LaTeX Error|Package .* Error|Emergency stop|Fatal error|Warning:|LaTeX Warning:|Package .* Warning:|Overfull|Underfull|Font shape|not available|undefined references|Citation .* undefined|Reference .* undefined|multiply defined|Rerun)" tmp/latexreview-polylog/polylogarithms-iterated-propagation.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
399:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)

exec
/usr/local/bin/zsh -lc 'pdfinfo tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
Title:           
Subject:         
Keywords:        
Author:          
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.29
CreationDate:    Sun Jul  5 17:29:59 2026 CST
ModDate:         Sun Jul  5 17:29:59 2026 CST
Custom Metadata: yes
Metadata Stream: no
Tagged:          no
UserProperties:  no
Suspects:        no
Form:            none
JavaScript:      no
Pages:           20
Encrypted:       no
Page size:       595.276 x 841.89 pts (A4)
Page rot:        0
File size:       652442 bytes
Optimized:       no
PDF version:     1.7

hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'which magick || which montage || true' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/opt/homebrew/bin/magick

exec
/usr/local/bin/zsh -lc 'rg -c "Overfull|Underfull|Undefined control sequence|LaTeX Error|Package .* Error|Font shape.*not available|LaTeX Font Warning|Reference .* undefined|Citation .* undefined|There were undefined references" tmp/latexreview-polylog/polylogarithms-iterated-propagation.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 1 in 0ms:
exec
/usr/local/bin/zsh -lc 'mkdir -p tmp/latexreview-polylog/rendered && pdftoppm -png -r 120 -f 2 -l 5 tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf tmp/latexreview-polylog/rendered/polylog && pdftoppm -png -r 120 -f 14 -l 17 tmp/latexreview-polylog/polylogarithms-iterated-propagation.pdf tmp/latexreview-polylog/rendered/polylog' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 1208ms:
codex
The final log has no matches for undefined references, citation warnings, overfull/underfull boxes, or font warnings. I’m still looking at rendered page images for the table and formula fixes because some layout problems can be visually ugly without emitting TeX warnings.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'magick tmp/latexreview-polylog/rendered/polylog-*.png -resize 25% -bordercolor white -border 8 -background white -gravity center -append tmp/latexreview-polylog/rendered/contact.png && ls tmp/latexreview-polylog/rendered' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 227ms:
contact.png
polylog-02.png
polylog-03.png
polylog-04.png
polylog-05.png
polylog-14.png
polylog-15.png
polylog-16.png
polylog-17.png

hook: PreToolUse
hook: PreToolUse Completed
codex
The targeted render looks coherent at thumbnail scale: the opening dictionary/status tables fit and the weight-three/code sections are not visibly spilling. I’ll zoom the table-heavy pages before finalizing.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
codex
Compilation/layout is clean. One source-level consistency pass found a remaining terminology issue around “depth” in the dictionary tables, plus a separate status-order typo that would invert the stated S/H/P monotonicity rule.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '454,460p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '228,240p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '977,982p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '274,281p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   274	heuristic or speculative in its \emph{physical} reading. We adopt the following rule without exception.
   275	
   276	\begin{definition}[Status monotonicity]\label{def:monotone}
   277	Order the labels by $\stS < \stH < \stP$. If two representation entries or theorems compose, the status
   278	of the composite is the \emph{minimum} of the two under this order: a chain of translations is only as
   279	reliable as its weakest link. In particular, a \stP-labeled step cannot be upgraded to \stS\ merely by
   280	composing it with otherwise-rigorous results.
   281	\end{definition}

 succeeded in 0ms:
   977	Polylogarithm $\Li_n(x)$ & Layered propagation function & Iterated amplitude contribution & \stS \\
   978	Multiple polylogarithm & Multi-scale iterated propagation & Nested channel dependence & \stS \\
   979	Weight grading & Transcendental complexity & Loop depth / functional complexity & \stS/\stH \\
   980	Depth grading & Iterated-integral nesting & Number of nested propagation layers & \stS/\stH \\
   981	Symbol of polylogarithm & First-order function decomposition & Branch-cut / discontinuity data & \stS \\
   982	Multiple zeta value & Special period & Constant term in loop/amplitude expansions & \stS \\

 succeeded in 0ms:
   228	Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
   229	Period & Measurable physical number obtained from geometry \\
   230	Motive & Pre-numerical informational object behind the measurement \\
   231	Lie algebra & Infinitesimal symmetry / generator structure \\
   232	Lie coalgebra & Decomposition law of observables \\
   233	Cobracket $\delta$ & Factorization channel, cut, boundary, or information split \\
   234	Weight grading & Complexity depth / loop order / transcendental depth \\
   235	Primitive element & Irreducible informational unit \\
   236	Coproduct & Full hierarchical decomposition \\
   237	Regulator map & Passage from motivic object to physical real number \\
   238	Hodge/de Rham realization & Analytic form seen by calculation \\
   239	Betti realization & Topological/path/integration-cycle form \\
   240	Period pairing & Physical observable as pairing of form and cycle \\

 succeeded in 0ms:
   454	\begin{definition}[Weight and depth grading; status \stS/\stH]\label{def:grading}
   455	The \emph{weight} $n=n_1+\cdots+n_d$ measures transcendental complexity; the \emph{depth} $d$ counts
   456	the number of nested iterated-integration layers. The physical reading (status \stH) is:
   457	\begin{align*}
   458	\text{weight} &= \text{loop order / functional transcendentality},\\
   459	\text{depth} &= \text{number of independent kinematic channels}.
   460	\end{align*}

codex
I’m doing one final verification pass now: rerun the build target and count the specific failure classes the review is about from the final transcript.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=tmp/latexreview-polylog papers/latex/polylogarithms-iterated-propagation.tex >/tmp/polylog-latexmk-final.out
printf 'latexmk_exit=0\\n'
printf 'undefined_control_sequences='
rg -c 'Undefined control sequence' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'latex_errors='
rg -c '("'^!|LaTeX Error|Package .* Error|Emergency stop|Fatal error)'"' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'undefined_refs_or_cites='
rg -c '(Reference .* undefined|Citation .* undefined|There were undefined references)' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'overfull_boxes='
rg -c 'Overfull \\\\hbox|Overfull \\\\vbox' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'underfull_boxes='
rg -c 'Underfull \\\\hbox|Underfull \\\\vbox' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'font_warnings='
rg -c '(Font shape.*not available|LaTeX Font Warning)' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
latexmk_exit=0
undefined_control_sequences=latex_errors=undefined_refs_or_cites=overfull_boxes=underfull_boxes=font_warnings=
codex
The last count command used `rg -c`, which suppresses zero-count lines on no match. I’m rerunning the same count with `grep -c` so the evidence is explicit.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=tmp/latexreview-polylog papers/latex/polylogarithms-iterated-propagation.tex >/tmp/polylog-latexmk-final.out
printf 'latexmk_exit=0\\n'
printf 'undefined_control_sequences='; grep -Ec 'Undefined control sequence' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log
printf 'latex_errors='; grep -Ec '("'^!|LaTeX Error|Package .* Error|Emergency stop|Fatal error)'"' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log
printf 'undefined_refs_or_cites='; grep -Ec '(Reference .* undefined|Citation .* undefined|There were undefined references)' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log
printf 'overfull_boxes='; grep -Ec 'Overfull \\\\hbox|Overfull \\\\vbox' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log
printf 'underfull_boxes='; grep -Ec 'Underfull \\\\hbox|Underfull \\\\vbox' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log
printf 'font_warnings='; grep -Ec '(Font shape.*not available|LaTeX Font Warning)' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 1 in 0ms:
latexmk_exit=0
undefined_control_sequences=0
latex_errors=0
undefined_refs_or_cites=0
overfull_boxes=0
underfull_boxes=0
font_warnings=0

codex
The explicit counts are all zero; the shell status was only from `grep`’s no-match exit code, so I’m normalizing that and then I’ll report the remaining source fixes.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=tmp/latexreview-polylog papers/latex/polylogarithms-iterated-propagation.tex >/tmp/polylog-latexmk-final.out
printf 'latexmk_exit=0\\n'
printf 'undefined_control_sequences='; grep -Ec 'Undefined control sequence' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'latex_errors='; grep -Ec '("'^!|LaTeX Error|Package .* Error|Emergency stop|Fatal error)'"' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'undefined_refs_or_cites='; grep -Ec '(Reference .* undefined|Citation .* undefined|There were undefined references)' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'overfull_boxes='; grep -Ec 'Overfull \\\\hbox|Overfull \\\\vbox' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'underfull_boxes='; grep -Ec 'Underfull \\\\hbox|Underfull \\\\vbox' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true
printf 'font_warnings='; grep -Ec '(Font shape.*not available|LaTeX Font Warning)' tmp/latexreview-polylog/polylogarithms-iterated-propagation.log || true" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 108ms:
0
overfull_boxes=0
underfull_boxes=0
font_warnings=0

codex
Built `papers/latex/polylogarithms-iterated-propagation.tex` with `latexmk`: exit 0, 20-page PDF. Final log counts: undefined control sequences 0, LaTeX errors 0, undefined refs/cites 0, overfull boxes 0, underfull boxes 0, font warnings 0. Rendered table/formula-heavy pages also look clean.

Remaining fixes:

- `papers/latex/polylogarithms-iterated-propagation.tex:234`: weight row still says `Complexity depth / loop order / transcendental depth`. Replace with `Transcendental complexity / loop order / functional transcendentality`.
- `papers/latex/polylogarithms-iterated-propagation.tex:979`: weight row still says `Loop depth / functional complexity`. Replace `Loop depth` with `Loop order`.
- `papers/latex/polylogarithms-iterated-propagation.tex:278`: with the order `S < H < P`, the “weakest link” is the `maximum`, not the `minimum`. Change `minimum` to `maximum`.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
158,225
Built `papers/latex/polylogarithms-iterated-propagation.tex` with `latexmk`: exit 0, 20-page PDF. Final log counts: undefined control sequences 0, LaTeX errors 0, undefined refs/cites 0, overfull boxes 0, underfull boxes 0, font warnings 0. Rendered table/formula-heavy pages also look clean.

Remaining fixes:

- `papers/latex/polylogarithms-iterated-propagation.tex:234`: weight row still says `Complexity depth / loop order / transcendental depth`. Replace with `Transcendental complexity / loop order / functional transcendentality`.
- `papers/latex/polylogarithms-iterated-propagation.tex:979`: weight row still says `Loop depth / functional complexity`. Replace `Loop depth` with `Loop order`.
- `papers/latex/polylogarithms-iterated-propagation.tex:278`: with the order `S < H < P`, the “weakest link” is the `maximum`, not the `minimum`. Change `minimum` to `maximum`.

VERDICT: NEEDS_FIX
