---
reviewer: codex (gpt-5.5)
type: formatting
paper: polylogarithms-iterated-propagation
round: 1
date: 2026-07-05T23:21:34Z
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
session id: 019f3496-5311-7642-bb95-d68426aaded0
--------
user
Review this arXiv LaTeX paper (piped on stdin; also at papers/latex/polylogarithms-iterated-propagation.tex) for LaTeX formatting/compilation issues: undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, overfull/underfull boxes, inconsistent notation. Give concrete fixes with line numbers. End with exactly one line: 'VERDICT: PASS' or 'VERDICT: NEEDS_FIX'.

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
slogan: \textbf{transcendental depth $=$ loop order}. We prove Chen's path-independence theorem for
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
\fbox{\textbf{transcendental depth $=$ loop order}}
\end{center}

the statement that the algebraic complexity (weight) of the special functions produced by a
perturbative computation tracks the physical complexity (loop order, number of propagators) of that
computation. This is the first appearance in the ladder of a \emph{graded} family of transcendental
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
``depth $=$ loop order'': complexity is bounded, finite, and reduces to elementary $\log$ data.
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
\begin{longtable}{p{0.42\textwidth} p{0.5\textwidth}}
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
\begin{tabular}{c p{0.35\textwidth} p{0.42\textwidth}}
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

\begin{remark}[The emergent property: transcendental depth $=$ loop order; status \stS/\stH]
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
with tangential regularization at any singular endpoint. Consequently
$\Li_n(x)=-I(0;1,0,\dots,0;x)$ of \eqref{eq:li-as-chen} is a well-defined multivalued analytic function
on $\PP^1\setminus\{0,1,\infty\}$ whose monodromy is exactly the analytic-continuation data organized by
the later cobracket.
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

We now state the fact that makes ``depth $=$ loop order'' a bounded, finite statement. We work in the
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
``transcendental depth $=$ loop order'', and \Cref{prop:termination} is its structural guarantee: each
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
\Symb(\log x)\text{-shuffle:}\quad
\Symb\!\big(\log(x)\,\Li_2(x)\big) &= -\big(x\otimes(1-x)\otimes x + (1-x)\otimes x\otimes x
+ (1-x)\otimes x\otimes x\big)_{\!\Sh}, \label{eq:symb-shuffle}
\end{align}
where in \eqref{eq:symb-shuffle} the subscript $\Sh$ denotes the shuffle of the weight-one symbol $x$
into the weight-two symbol $-(1-x)\otimes x$ of $\Li_2$.
\end{proposition}

\begin{proof}
For \eqref{eq:symb-li3}: from $\mathrm{d}\Li_3(x)=\Li_2(x)\,\dlog x$, the recursion \eqref{eq:symbol-rec}
gives $\Symb(\Li_3(x))=\Symb(\Li_2(x))\otimes x=-(1-x)\otimes x\otimes x$. For \eqref{eq:symb-shuffle}:
the symbol of a product is the shuffle of the symbols (a general property of the symbol map, dual to the
fact that the coproduct is an algebra homomorphism), so $\Symb(\log x\cdot\Li_2(x)) = (x)\,\Sh\,
\big(-(1-x)\otimes x\big)$, whose three shuffle terms interleave the single letter $x$ into the two
slots of $-(1-x)\otimes x$. \end{proof}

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
full theorem belongs to Rung~IV. Here we record only the phenomenology: ``depth $=$ loop order'' is a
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
\renewcommand{\arraystretch}{1.25}
\begin{longtable}{p{0.26\textwidth} p{0.29\textwidth} p{0.29\textwidth} c}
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

\paragraph{\textsc{Haskell} (\texttt{src/polylogarithms-iterated-propagation/}).}
The package \texttt{Polylogarithms} provides: (i) numerically stable evaluation of $\Li_2$ and $\Li_n$
by series acceleration and the inversion/reflection formulas; (ii) the Bloch--Wigner function $\Dbw$;
(iii) the shuffle product on words, with a test that \Cref{prop:shuffle} holds on random words; (iv) the
symbol of $\Li_2$ as the tensor $-(1-x)\otimes x$ of \Cref{thm:symbol}; and (v) numerical checks of all
three forms of the five-term relation (\Cref{thm:fiveterm,thm:bw-5term,thm:cr-5term}) on random
arguments, agreeing to better than $10^{-9}$. A \texttt{main} routine prints a labeled verification
report. The code compiles under GHC with no external dependencies beyond \texttt{base}.

\paragraph{\textsc{Lean}~4 (\texttt{lean/polylogarithms-iterated-propagation/Polylogarithms.lean}).}
The file is self-contained (it does not import \textsf{Mathlib}) and declares, inside \texttt{namespace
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
Reflection $\Li_2(x)+\Li_2(1-x)=\zeta(2)-\log x\log(1-x)$ & \eqref{eq:reflection} & $<10^{-12}$ \\
Duplication $\Li_2(x^2)=2(\Li_2(x)+\Li_2(-x))$ & \eqref{eq:duplication} & $<10^{-12}$ \\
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
I’ll check the live `.tex` file and run the LaTeX toolchain where available so the review is grounded in actual diagnostics, then map the findings back to line numbers.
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
Using `superpowers:using-superpowers` to check whether any task-specific workflow applies before I proceed with diagnostics.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,240p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/using-superpowers/references/codex-tools.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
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
Using `superpowers:systematic-debugging` because this is a diagnostics task: I need actual compiler evidence before recommending fixes.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,260p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/systematic-debugging/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
---
name: systematic-debugging
description: Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes
---

# Systematic Debugging

## Overview

Random fixes waste time and create new bugs. Quick patches mask underlying issues.

**Core principle:** ALWAYS find root cause before attempting fixes. Symptom fixes are failure.

**Violating the letter of this process is violating the spirit of debugging.**

## The Iron Law

```
NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST
```

If you haven't completed Phase 1, you cannot propose fixes.

## When to Use

Use for ANY technical issue:
- Test failures
- Bugs in production
- Unexpected behavior
- Performance problems
- Build failures
- Integration issues

**Use this ESPECIALLY when:**
- Under time pressure (emergencies make guessing tempting)
- "Just one quick fix" seems obvious
- You've already tried multiple fixes
- Previous fix didn't work
- You don't fully understand the issue

**Don't skip when:**
- Issue seems simple (simple bugs have root causes too)
- You're in a hurry (rushing guarantees rework)
- Manager wants it fixed NOW (systematic is faster than thrashing)

## The Four Phases

You MUST complete each phase before proceeding to the next.

### Phase 1: Root Cause Investigation

**BEFORE attempting ANY fix:**

1. **Read Error Messages Carefully**
   - Don't skip past errors or warnings
   - They often contain the exact solution
   - Read stack traces completely
   - Note line numbers, file paths, error codes

2. **Reproduce Consistently**
   - Can you trigger it reliably?
   - What are the exact steps?
   - Does it happen every time?
   - If not reproducible → gather more data, don't guess

3. **Check Recent Changes**
   - What changed that could cause this?
   - Git diff, recent commits
   - New dependencies, config changes
   - Environmental differences

4. **Gather Evidence in Multi-Component Systems**

   **WHEN system has multiple components (CI → build → signing, API → service → database):**

   **BEFORE proposing fixes, add diagnostic instrumentation:**
   ```
   For EACH component boundary:
     - Log what data enters component
     - Log what data exits component
     - Verify environment/config propagation
     - Check state at each layer

   Run once to gather evidence showing WHERE it breaks
   THEN analyze evidence to identify failing component
   THEN investigate that specific component
   ```

   **Example (multi-layer system):**
   ```bash
   # Layer 1: Workflow
   echo "=== Secrets available in workflow: ==="
   echo "IDENTITY: ${IDENTITY:+SET}${IDENTITY:-UNSET}"

   # Layer 2: Build script
   echo "=== Env vars in build script: ==="
   env | grep IDENTITY || echo "IDENTITY not in environment"

   # Layer 3: Signing script
   echo "=== Keychain state: ==="
   security list-keychains
   security find-identity -v

   # Layer 4: Actual signing
   codesign --sign "$IDENTITY" --verbose=4 "$APP"
   ```

   **This reveals:** Which layer fails (secrets → workflow ✓, workflow → build ✗)

5. **Trace Data Flow**

   **WHEN error is deep in call stack:**

   See `root-cause-tracing.md` in this directory for the complete backward tracing technique.

   **Quick version:**
   - Where does bad value originate?
   - What called this with bad value?
   - Keep tracing up until you find the source
   - Fix at source, not at symptom

### Phase 2: Pattern Analysis

**Find the pattern before fixing:**

1. **Find Working Examples**
   - Locate similar working code in same codebase
   - What works that's similar to what's broken?

2. **Compare Against References**
   - If implementing pattern, read reference implementation COMPLETELY
   - Don't skim - read every line
   - Understand the pattern fully before applying

3. **Identify Differences**
   - What's different between working and broken?
   - List every difference, however small
   - Don't assume "that can't matter"

4. **Understand Dependencies**
   - What other components does this need?
   - What settings, config, environment?
   - What assumptions does it make?

### Phase 3: Hypothesis and Testing

**Scientific method:**

1. **Form Single Hypothesis**
   - State clearly: "I think X is the root cause because Y"
   - Write it down
   - Be specific, not vague

2. **Test Minimally**
   - Make the SMALLEST possible change to test hypothesis
   - One variable at a time
   - Don't fix multiple things at once

3. **Verify Before Continuing**
   - Did it work? Yes → Phase 4
   - Didn't work? Form NEW hypothesis
   - DON'T add more fixes on top

4. **When You Don't Know**
   - Say "I don't understand X"
   - Don't pretend to know
   - Ask for help
   - Research more

### Phase 4: Implementation

**Fix the root cause, not the symptom:**

1. **Create Failing Test Case**
   - Simplest possible reproduction
   - Automated test if possible
   - One-off test script if no framework
   - MUST have before fixing
   - Use the `superpowers:test-driven-development` skill for writing proper failing tests

2. **Implement Single Fix**
   - Address the root cause identified
   - ONE change at a time
   - No "while I'm here" improvements
   - No bundled refactoring

3. **Verify Fix**
   - Test passes now?
   - No other tests broken?
   - Issue actually resolved?

4. **If Fix Doesn't Work**
   - STOP
   - Count: How many fixes have you tried?
   - If < 3: Return to Phase 1, re-analyze with new information
   - **If ≥ 3: STOP and question the architecture (step 5 below)**
   - DON'T attempt Fix #4 without architectural discussion

5. **If 3+ Fixes Failed: Question Architecture**

   **Pattern indicating architectural problem:**
   - Each fix reveals new shared state/coupling/problem in different place
   - Fixes require "massive refactoring" to implement
   - Each fix creates new symptoms elsewhere

   **STOP and question fundamentals:**
   - Is this pattern fundamentally sound?
   - Are we "sticking with it through sheer inertia"?
   - Should we refactor architecture vs. continue fixing symptoms?

   **Discuss with your human partner before attempting more fixes**

   This is NOT a failed hypothesis - this is a wrong architecture.

## Red Flags - STOP and Follow Process

If you catch yourself thinking:
- "Quick fix for now, investigate later"
- "Just try changing X and see if it works"
- "Add multiple changes, run tests"
- "Skip the test, I'll manually verify"
- "It's probably X, let me fix that"
- "I don't fully understand but this might work"
- "Pattern says X but I'll adapt it differently"
- "Here are the main problems: [lists fixes without investigation]"
- Proposing solutions before tracing data flow
- **"One more fix attempt" (when already tried 2+)**
- **Each fix reveals new problem in different place**

**ALL of these mean: STOP. Return to Phase 1.**

**If 3+ fixes failed:** Question the architecture (see Phase 4.5)

## your human partner's Signals You're Doing It Wrong

**Watch for these redirections:**
- "Is that not happening?" - You assumed without verifying
- "Will it show us...?" - You should have added evidence gathering
- "Stop guessing" - You're proposing fixes without understanding
- "Ultra-think this" - Question fundamentals, not just symptoms
- "We're stuck?" (frustrated) - Your approach isn't working

**When you see these:** STOP. Return to Phase 1.

## Common Rationalizations

| Excuse | Reality |
|--------|---------|
| "Issue is simple, don't need process" | Simple issues have root causes too. Process is fast for simple bugs. |
| "Emergency, no time for process" | Systematic debugging is FASTER than guess-and-check thrashing. |
| "Just try this first, then investigate" | First fix sets the pattern. Do it right from the start. |
| "I'll write test after confirming fix works" | Untested fixes don't stick. Test first proves it. |
| "Multiple fixes at once saves time" | Can't isolate what worked. Causes new bugs. |
| "Reference too long, I'll adapt the pattern" | Partial understanding guarantees bugs. Read it completely. |
| "I see the problem, let me fix it" | Seeing symptoms ≠ understanding root cause. |
| "One more fix attempt" (after 2+ failures) | 3+ failures = architectural problem. Question pattern, don't fix again. |

## Quick Reference

| Phase | Key Activities | Success Criteria |

hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '261,520p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/systematic-debugging/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
|-------|---------------|------------------|
| **1. Root Cause** | Read errors, reproduce, check changes, gather evidence | Understand WHAT and WHY |
| **2. Pattern** | Find working examples, compare | Identify differences |
| **3. Hypothesis** | Form theory, test minimally | Confirmed or new hypothesis |
| **4. Implementation** | Create test, fix, verify | Bug resolved, tests pass |

## When Process Reveals "No Root Cause"

If systematic investigation reveals issue is truly environmental, timing-dependent, or external:

1. You've completed the process
2. Document what you investigated
3. Implement appropriate handling (retry, timeout, error message)
4. Add monitoring/logging for future investigation

**But:** 95% of "no root cause" cases are incomplete investigation.

## Supporting Techniques

These techniques are part of systematic debugging and available in this directory:

- **`root-cause-tracing.md`** - Trace bugs backward through call stack to find original trigger
- **`defense-in-depth.md`** - Add validation at multiple layers after finding root cause
- **`condition-based-waiting.md`** - Replace arbitrary timeouts with condition polling

**Related skills:**
- **superpowers:test-driven-development** - For creating failing test case (Phase 4, Step 1)
- **superpowers:verification-before-completion** - Verify fix worked before claiming success

## Real-World Impact

From debugging sessions:
- Systematic approach: 15-30 minutes to fix
- Random fixes approach: 2-3 hours of thrashing
- First-time fix rate: 95% vs 40%
- New bugs introduced: Near zero vs common

codex
I’ve got the process skill loaded. Next I’m checking the checked-in source, package availability, and then I’ll compile into a temporary output directory so I can separate real LaTeX diagnostics from guesses.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'which latexmk || true
which pdflatex || true
kpsewhich shuffle.sty || true
kpsewhich stmaryrd.sty || true
kpsewhich cleveref.sty || true' in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "pwd && rg --files | rg '("'^|/)polylogarithms-iterated-propagation'"\\.tex"'$|(''^|/)AGENTS'"\\.md"'$'"'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
/Users/mlong/Documents/Development/mathematics-physical-representation
papers/latex/polylogarithms-iterated-propagation.tex

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
     1	\documentclass[11pt,a4paper]{article}
     2	
     3	%============================================================
     4	%  Polylogarithms and Iterated Propagation:
     5	%  Transcendental Weight as Loop Order
     6	%  Rung II of the modular ladder I -> II -> III -> IV -> V -> Synthesis
     7	%  Standalone modular research library (hep-th)
     8	%============================================================
     9	
    10	\usepackage[utf8]{inputenc}
    11	\usepackage[T1]{fontenc}
    12	\usepackage{amsmath,amssymb,amsthm}
    13	\usepackage{mathtools}
    14	\usepackage{bm}
    15	\usepackage{stmaryrd}
    16	\usepackage{array}
    17	\usepackage{longtable}
    18	\usepackage{booktabs}
    19	\usepackage{shuffle}
    20	\usepackage{enumitem}
    21	\usepackage{geometry}
    22	\geometry{margin=1in}
    23	\usepackage{xcolor}
    24	\usepackage[colorlinks=true,linkcolor=blue!55!black,citecolor=green!45!black,urlcolor=blue!60!black]{hyperref}
    25	\usepackage{cleveref}
    26	
    27	%---------- theorem environments ----------
    28	\theoremstyle{plain}
    29	\newtheorem{theorem}{Theorem}[section]
    30	\newtheorem{proposition}[theorem]{Proposition}
    31	\newtheorem{lemma}[theorem]{Lemma}
    32	\newtheorem{corollary}[theorem]{Corollary}
    33	\theoremstyle{definition}
    34	\newtheorem{definition}[theorem]{Definition}
    35	\newtheorem{example}[theorem]{Example}
    36	\newtheorem{remark}[theorem]{Remark}
    37	\newtheorem{conjecture}[theorem]{Conjecture}
    38	
    39	%---------- macros ----------
    40	\newcommand{\Li}{\operatorname{Li}}
    41	\newcommand{\Real}{\operatorname{Real}}
    42	\newcommand{\per}{\operatorname{per}}
    43	\newcommand{\wt}{\operatorname{wt}}
    44	\newcommand{\dep}{\operatorname{dep}}
    45	\newcommand{\Sh}{\shuffle}
    46	\newcommand{\FF}{\mathbb{F}}
    47	\newcommand{\QQ}{\mathbb{Q}}
    48	\newcommand{\RR}{\mathbb{R}}
    49	\newcommand{\CC}{\mathbb{C}}
    50	\newcommand{\ZZ}{\mathbb{Z}}
    51	\newcommand{\PP}{\mathbb{P}}
    52	\newcommand{\Gm}{\mathbb{G}_m}
    53	\newcommand{\HH}{\mathcal{H}}
    54	\newcommand{\Lcoalg}{\mathcal{L}_G}
    55	\newcommand{\Symb}{\mathcal{S}}
    56	\newcommand{\Amp}{\mathcal{A}}
    57	\newcommand{\Ampm}{\mathcal{A}^{\mathfrak{m}}}
    58	\newcommand{\Bl}{B}
    59	\newcommand{\Dbw}{D}
    60	\newcommand{\Rog}{L}
    61	\newcommand{\pimot}{\pi_1^{\mathrm{mot}}}
    62	\newcommand{\MTM}{\mathrm{MTM}}
    63	\newcommand{\Ext}{\operatorname{Ext}}
    64	\newcommand{\Disc}{\operatorname{Disc}}
    65	\newcommand{\dlog}{\mathrm{d}\!\log}
    66	\newcommand{\reduced}{\Delta'}
    67	\DeclareMathOperator{\Kind}{K^{\mathrm{ind}}}
    68	\newcommand{\ie}{\textit{i.e.}}
    69	\newcommand{\eg}{\textit{e.g.}}
    70	\newcommand{\stS}{\textsf{S}}
    71	\newcommand{\stH}{\textsf{H}}
    72	\newcommand{\stP}{\textsf{P}}
    73	
    74	\title{\textbf{Polylogarithms and Iterated Propagation:\\[2pt]
    75	Transcendental Weight as Loop Order}\\[6pt]
    76	{\normalsize\itshape Rung II of a Modular Ladder from Kinematic Domains to Measurement}}
    77	
    78	\author{Matthew Long \\ \textit{The YonedaAI Collaboration} \\ \textit{YonedaAI Research Collective} \\ Chicago, IL \\ \texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
    79	
    80	\date{5 July 2026}
    81	
    82	\begin{document}
    83	\maketitle
    84	
    85	\begin{abstract}
    86	We develop the second rung of a modular library that reads a Goncharov-style Lie coalgebra as a
    87	\emph{bookkeeping system} for how physical observables decompose into irreducible informational
    88	constituents. The governing perspective treats a physical observable --- a scattering amplitude, a
    89	Feynman integral, a period --- as the numerical realization of a pre-numerical structured object, and
    90	asks not \emph{what is its value} but \emph{what is it made of}. Rung~I supplied the disciplined domain
    91	of observable ratios: a field $\FF$, its multiplicative group $\FF^\times$, cross-ratios, and the
    92	punctured projective line $\PP^1\setminus\{0,1,\infty\}$. This paper introduces the graded family of
    93	special functions defined on that domain: the classical polylogarithm $\Li_n$, the multiple
    94	polylogarithms, multiple zeta values, and Chen's iterated path integrals, organized by a
    95	\emph{weight} and \emph{depth} bigrading. The emergent structural property of this rung is a precise
    96	slogan: \textbf{transcendental depth $=$ loop order}. We prove Chen's path-independence theorem for
    97	iterated integrals of logarithmic forms, we establish that the iterated reduced coproduct of a
    98	weight-$n$ polylogarithm terminates after at most $n-1$ steps at weight-one logarithmic leaves, and we
    99	give a complete, three-form treatment (Rogers, Bloch--Wigner, cross-ratio) of the five-term relation
   100	for the dilogarithm --- the single load-bearing worked example that threads through the whole ladder,
   101	reappearing as the defining relation of the Bloch group (a later rung's cobracket kernel) and as the
   102	well-definedness condition for the Bloch--Wigner regulator. Every entry of the math$\leftrightarrow$physics
   103	dictionary and every claim is tagged with an epistemic status label \textsf{S}/\textsf{H}/\textsf{P}
   104	(standard / heuristic / speculative), and status composes monotonically. Accompanying \textsc{Haskell}
   105	code numerically certifies the shuffle product, the symbol of $\Li_2$, and all three forms of the
   106	five-term relation; a \textsc{Lean}~4 file states the rung's structural theorems. The library is
   107	standalone: all citations are to the external literature.
   108	\end{abstract}
   109	
   110	\tableofcontents
   111	
   112	%============================================================
   113	\section{Introduction}\label{sec:intro}
   114	%============================================================
   115	
   116	\subsection{The governing perspective}
   117	
   118	The organizing idea of this library is a single sentence, which we ask the reader to keep in view
   119	throughout:
   120	
   121	\begin{quote}
   122	A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a \emph{bookkeeping
   123	system} for how physical quantities break apart into irreducible informational constituents.
   124	\end{quote}
   125	
   126	A physical observable --- a scattering amplitude, a Feynman integral, a period, an entropy --- is
   127	treated as the \emph{numerical realization} of a deeper, pre-numerical, structured object. The
   128	question ``what is this observable made of?'' is then answered not by further computation but by a
   129	\emph{decomposition law}: a coproduct/cobracket that exposes the observable's primitive, irreducible
   130	pieces (cuts, discontinuities, factorization channels). The full library builds this apparatus rung by
   131	rung and, in its final synthesis, identifies \emph{measurement} as the closure of the whole ladder.
   132	
   133	This is a \emph{modular} framework, not a unified one. Each rung is a standalone, defensible
   134	development; each composes with its neighbour to add exactly one emergent structural property that the
   135	level below cannot express on its own. The ladder is
   136	\[
   137	\underbrace{\text{I}}_{\substack{\text{kinematic}\\\text{domains}}}
   138	\;\longrightarrow\;
   139	\underbrace{\text{II}}_{\substack{\text{polylogarithms}\\\text{(this paper)}}}
   140	\;\longrightarrow\;
   141	\underbrace{\text{III}}_{\substack{\text{motives}}}
   142	\;\longrightarrow\;
   143	\underbrace{\text{IV}}_{\substack{\text{Lie}\\\text{coalgebra}}}
   144	\;\longrightarrow\;
   145	\underbrace{\text{V}}_{\substack{\text{regulators}}}
   146	\;\longrightarrow\;
   147	\underbrace{\text{Synthesis}}_{\substack{\text{measurement}}}.
   148	\]
   149	
   150	\subsection{Where this rung sits}
   151	
   152	Rung~I disciplined the raw arena of observation: a field $\FF$ of kinematic invariants, its
   153	multiplicative group $\FF^\times$ of nonzero scales and ratios, the projective line $\PP^1(\FF)$ with
   154	its $\mathrm{PGL}_2(\FF)$ action, the cross-ratio, and the moduli space $\mathrm{Conf}_n(\PP^1)=M_{0,n}$.
   155	Its central computation showed that the four-point kinematic configuration space is \emph{exactly}
   156	$\PP^1\setminus\{0,1,\infty\}$ --- precisely the punctured domain on which the classical polylogarithm is
   157	single-valued away from its branch points at $0,1,\infty$. Rung~I therefore does not merely supply
   158	``some field''; it hands over the \emph{specific} domain on which the functions of this paper live.
   159	
   160	Rung~II --- the present paper --- populates that domain with functions. We introduce the classical
   161	polylogarithm $\Li_n(x)=\sum_{k\ge1}x^k/k^n$, its multi-variable generalizations, the multiple zeta
   162	values, and their common analytic incarnation as Chen iterated path integrals. These carry a
   163	\emph{weight} and a \emph{depth} grading. The emergent property we name is the slogan
   164	
   165	\begin{center}
   166	\fbox{\textbf{transcendental depth $=$ loop order}}
   167	\end{center}
   168	
   169	the statement that the algebraic complexity (weight) of the special functions produced by a
   170	perturbative computation tracks the physical complexity (loop order, number of propagators) of that
   171	computation. This is the first appearance in the ladder of a \emph{graded} family of transcendental
   172	functions whose grading is physically meaningful, and it is the structural precondition for everything
   173	that follows: the coproduct of Rung~IV lowers weight, the periods of Rung~III are the weight-graded
   174	transcendental constants, and the regulators of Rung~V evaluate weight-two data through the
   175	Bloch--Wigner function.
   176	
   177	\subsection{What we prove}
   178	
   179	The paper is expository where it must recall Rung~I and forward-reference Rungs~III--V, but it contains
   180	genuine proofs of the results that belong to Rung~II proper:
   181	
   182	\begin{itemize}[leftmargin=1.4em]
   183	\item \Cref{thm:chen} (Chen path-independence): iterated integrals of closed logarithmic $1$-forms
   184	depend only on the based homotopy class of the integration path, so that $\Li_n$ is a well-defined
   185	multivalued analytic function on $\PP^1\setminus\{0,1,\infty\}$.
   186	\item \Cref{prop:termination} (termination of the iterated coproduct): the reduced coproduct strictly
   187	lowers weight in each tensor factor, so its iteration on a weight-$n$ polylogarithm terminates after at
   188	most $n-1$ steps at weight-one logarithmic leaves. This is the precise fact that licenses the phrase
   189	``depth $=$ loop order'': complexity is bounded, finite, and reduces to elementary $\log$ data.
   190	\item \Cref{thm:fiveterm} (the five-term relation, three forms): the fundamental functional equation of
   191	$\Li_2$ in Rogers, Bloch--Wigner, and cross-ratio forms, with the equivalences and the descent to a
   192	$5$-point configuration proved in detail. This is the connective tissue of the whole library.
   193	\item \Cref{thm:symbol} (symbol and shuffle): the symbol of $\Li_2$ is $\Symb(\Li_2(x))=-(1-x)\otimes x$,
   194	and the shuffle relations express equivalent orderings of iterated propagation.
   195	\end{itemize}
   196	
   197	The accompanying \textsc{Haskell} package numerically certifies the shuffle product, the symbol of the
   198	dilogarithm, and all three forms of the five-term relation to machine precision; a \textsc{Lean}~4 file
   199	records the structural statements. \Cref{sec:code} describes both.
   200	
   201	\subsection{Standalone-library discipline and epistemic honesty}
   202	
   203	This library is self-contained: it cites only the external mathematical and physical literature
   204	(\Cref{sec:refs}), and it makes its interpretive commitments explicit through a three-valued status
   205	system, described in \Cref{sec:status}, that tags every dictionary entry and every claim as
   206	\emph{standard} (\stS), \emph{heuristic} (\stH), or \emph{speculative} (\stP). We regard this discipline
   207	as part of the formalism, not as decoration: it is what keeps the physical reading of a theorem from
   208	being silently promoted above the reliability of the mathematics that supports it.
   209	
   210	%============================================================
   211	\section{The Mathematics \texorpdfstring{$\leftrightarrow$}{<->} Physics Dictionary}\label{sec:dict}
   212	%============================================================
   213	
   214	Every paper in this library reproduces, verbatim, the following translation table as its opening
   215	dictionary. It is the seed from which each rung's topic-specific refinements are drawn.
   216	
   217	\begin{center}
   218	\renewcommand{\arraystretch}{1.25}
   219	\begin{longtable}{p{0.42\textwidth} p{0.5\textwidth}}
   220	\toprule
   221	\textbf{Mathematics} & \textbf{Physical representation} \\
   222	\midrule
   223	Field $\FF$ & Kinematic/coordinate domain of possible values \\
   224	Element of $\FF^\times$ & Ratio, cross-ratio, scale, observable parameter \\
   225	Polylogarithm $\Li_n(x)$ & Iterated propagation / layered amplitude contribution \\
   226	Period & Measurable physical number obtained from geometry \\
   227	Motive & Pre-numerical informational object behind the measurement \\
   228	Lie algebra & Infinitesimal symmetry / generator structure \\
   229	Lie coalgebra & Decomposition law of observables \\
   230	Cobracket $\delta$ & Factorization channel, cut, boundary, or information split \\
   231	Weight grading & Complexity depth / loop order / transcendental depth \\
   232	Primitive element & Irreducible informational unit \\
   233	Coproduct & Full hierarchical decomposition \\
   234	Regulator map & Passage from motivic object to physical real number \\
   235	Hodge/de Rham realization & Analytic form seen by calculation \\
   236	Betti realization & Topological/path/integration-cycle form \\
   237	Period pairing & Physical observable as pairing of form and cycle \\
   238	\bottomrule
   239	\end{longtable}
   240	\end{center}
   241	
   242	Four central slogans recur across the whole library:
   243	\begin{align*}
   244	&\text{observable} = \text{realization}(\text{motivic information}), \\
   245	&\text{coalgebra} = \text{grammar of physical decomposition}, \\
   246	&\text{Physics observes numerical shadows of deeper motivic structures}, \\
   247	&\text{Physical reality is the realization layer of structured mathematical information}.
   248	\end{align*}
   249	
   250	%============================================================
   251	\section{The Epistemic Status System (S / H / P)}\label{sec:status}
   252	%============================================================
   253	
   254	Every dictionary entry and every claim below carries one of three labels. These are the library's core
   255	epistemic-honesty device.
   256	
   257	\begin{center}
   258	\renewcommand{\arraystretch}{1.3}
   259	\begin{tabular}{c p{0.35\textwidth} p{0.42\textwidth}}
   260	\toprule

 succeeded in 685ms:
/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/shuffle.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/stmaryrd.sty
/usr/local/texlive/2026/texmf-dist/tex/latex/cleveref/cleveref.sty

codex
The required style files are installed, so missing package availability is not the first failure mode. I’m running `latexmk` now with file-line errors enabled and output isolated under `/tmp`.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'rm -rf /tmp/polylog-latexcheck && mkdir -p /tmp/polylog-latexcheck && latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/polylog-latexcheck papers/latex/polylogarithms-iterated-propagation.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 5542ms:
Rc files read (in order):
  NONE
Latexmk: This is Latexmk, John Collins, 9 March 2026. Version 4.88.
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
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/polylog-latexcheck"  "papers/latex/polylogarithms-iterated-propagation.tex"'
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
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux)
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

LaTeX Warning: Reference `thm:chen' on page 1 undefined on input line 183.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
86.


LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 190.

[2{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1.enc
}]

LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 193.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 199.


LaTeX Warning: Reference `sec:refs' on page 1 undefined on input line 204.


LaTeX Warning: Reference `sec:status' on page 1 undefined on input line 205.

 [3]
Underfull \hbox (badness 1107) in paragraph at lines 264--264
[]|\T1/cmr/m/n/10.95 Strong heuris-tic representation-

Underfull \hbox (badness 1009) in paragraph at lines 265--265
[]|\T1/cmr/m/n/10.95 Speculative philo-soph-i-cal on-tol-

LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 283.

(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd)

LaTeX Warning: Reference `eq:master5' on page 4 undefined on input line 304.


LaTeX Warning: Reference `eq:master2' on page 4 undefined on input line 305.

[4]

LaTeX Warning: Reference `eq:polydiff' on page 5 undefined on input line 331.


LaTeX Warning: Reference `def:chen' on page 1 undefined on input line 332.

[5]

LaTeX Warning: Reference `eq:li-as-chen' on page 6 undefined on input line 384.



LaTeX Warning: Reference `eq:polydiff' on page 6 undefined on input line 394.


LaTeX Warning: Reference `eq:li-as-chen' on page 6 undefined on input line 402.



LaTeX Warning: Reference `eq:shuffle' on page 6 undefined on input line 425.


LaTeX Warning: Reference `def:mzv' on page 1 undefined on input line 427.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 430.

[6]

LaTeX Warning: Reference `eq:polydiff' on page 7 undefined on input line 461.


LaTeX Warning: Reference `eq:shuffle' on page 7 undefined on input line 461.


LaTeX Warning: Reference `eq:symbol-rec' on page 7 undefined on input line 462.



LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 475.


LaTeX Warning: Reference `eq:chen' on page 7 undefined on input line 490.

[7]

LaTeX Warning: Reference `eq:li-as-chen' on page 8 undefined on input line 496.



Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
\T1/cmr/m/it/10.95 with tan-gen-tial reg-u-lar-iza-tion at any sin-gu-lar end-p
oint. Con-se-quently $[][]\OT1/cmr/m/n/10.95 (\OML/cmm/m/it/10.95 x\OT1/cmr/m/n
/10.95 ) = \OMS/cmsy/m/n/10.95 ^^@\OML/cmm/m/it/10.95 I\OT1/cmr/m/n/10.95 (0; 1
\OML/cmm/m/it/10.95 ; \OT1/cmr/m/n/10.95 0\OML/cmm/m/it/10.95 ; [] ; \OT1/cmr/m
/n/10.95 0; \OML/cmm/m/it/10.95 x\OT1/cmr/m/n/10.95 )$

LaTeX Warning: Reference `eq:li-as-chen' on page 8 undefined on input line 515.



LaTeX Warning: Reference `eq:master6' on page 8 undefined on input line 529.

[8]

LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 5
62.


LaTeX Warning: Reference `rem:emergent' on page 1 undefined on input line 562.


LaTeX Warning: Reference `eq:polydiff' on page 9 undefined on input line 587.


LaTeX Warning: Reference `eq:symbol-rec' on page 9 undefined on input line 588.



LaTeX Warning: Reference `eq:dilog-symbol' on page 9 undefined on input line 59
3.


LaTeX Warning: Reference `eq:dilog-symbol' on page 9 undefined on input line 59
6.


LaTeX Warning: Reference `eq:symbol-rec' on page 9 undefined on input line 608.


[9]

LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 625.


LaTeX Warning: Reference `eq:reflection' on page 10 undefined on input line 627
.


LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 632.


LaTeX Warning: Reference `def:bw' on page 1 undefined on input line 643.


LaTeX Warning: Reference `eq:reflection' on page 10 undefined on input line 644
.


LaTeX Warning: Reference `eq:inversion' on page 10 undefined on input line 644.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 645.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 646.


LaTeX Warning: Reference `eq:shuffle' on page 10 undefined on input line 650.


LaTeX Warning: Reference `def:mpl' on page 1 undefined on input line 655.


LaTeX Warning: Reference `def:mzv' on page 1 undefined on input line 655.


LaTeX Warning: Reference `eq:stuffle22' on page 10 undefined on input line 676.



LaTeX Warning: Reference `eq:shuffle22' on page 10 undefined on input line 676.



LaTeX Warning: Reference `eq:z31' on page 10 undefined on input line 677.

[10]

LaTeX Warning: Reference `eq:z31' on page 11 undefined on input line 679.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 682.


LaTeX Warning: Reference `sec:threads' on page 1 undefined on input line 693.


LaTeX Warning: Reference `eq:rogers-5term' on page 11 undefined on input line 7
16.


LaTeX Warning: Reference `eq:rogers-5term' on page 11 undefined on input line 7
26.


LaTeX Warning: Reference `sec:threads' on page 1 undefined on input line 749.

[11]

LaTeX Warning: Reference `eq:rogers-5term' on page 12 undefined on input line 7
55.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 756.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 775.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 777.


LaTeX Warning: Reference `eq:cr-5term' on page 12 undefined on input line 777.


LaTeX Warning: Reference `eq:rogers-5term' on page 12 undefined on input line 7
85.


LaTeX Warning: Reference `eq:bw-5term' on page 12 undefined on input line 786.


LaTeX Warning: Reference `eq:cr-5term' on page 12 undefined on input line 787.


LaTeX Warning: Reference `sec:code' on page 1 undefined on input line 788.


LaTeX Warning: Reference `eq:cr-5term' on page 12 undefined on input line 801.

[12]

LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 817.


LaTeX Warning: Reference `eq:bw-5term' on page 13 undefined on input line 825.


LaTeX Warning: Reference `rem:emergent' on page 1 undefined on input line 839.


LaTeX Warning: Reference `eq:master2' on page 13 undefined on input line 856.


LaTeX Warning: Reference `prop:doubleshuffle' on page 1 undefined on input line
 863.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 8
64.


LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 868.


LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 875.

[13]
Overfull \hbox (1.47057pt too wide) detected at line 885
[]

LaTeX Warning: Reference `eq:symb-shuffle' on page 14 undefined on input line 8
86.


LaTeX Warning: Reference `eq:symb-li3' on page 14 undefined on input line 891.


LaTeX Warning: Reference `eq:symbol-rec' on page 14 undefined on input line 891
.


LaTeX Warning: Reference `eq:symb-shuffle' on page 14 undefined on input line 8
92.


LaTeX Warning: Reference `sec:open' on page 1 undefined on input line 906.


LaTeX Warning: Reference `def:mpl' on page 1 undefined on input line 916.


LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 924.


LaTeX Warning: Reference `eq:master2' on page 14 undefined on input line 929.


LaTeX Warning: Reference `def:mpl' on page 1 undefined on input line 939.


LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 940.


LaTeX Warning: Reference `def:symbol' on page 1 undefined on input line 945.

[14]

LaTeX Warning: Reference `sec:dict' on page 1 undefined on input line 963.


Underfull \hbox (badness 2671) in paragraph at lines 973--973
[]|\T1/cmr/m/n/10.95 Loop depth / func-tional

Underfull \hbox (badness 10000) in paragraph at lines 976--976
[]|\T1/cmr/m/n/10.95 Constant term in

Underfull \hbox (badness 10000) in paragraph at lines 976--976
\T1/cmr/m/n/10.95 loop/amplitude ex-pan-

Underfull \hbox (badness 10000) in paragraph at lines 978--978
[]|\T1/cmr/m/n/10.95 Ordered prop-a-ga-tion

Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981
 [] [] [] [] 
[15]

LaTeX Warning: Reference `prop:shuffle' on page 1 undefined on input line 994.


LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 995.


LaTeX Warning: Reference `thm:cr-5term' on page 1 undefined on input line 996.


LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 996.


LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 996.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
004.


LaTeX Warning: Reference `eq:reflection' on page 16 undefined on input line 102
1.


LaTeX Warning: Reference `eq:duplication' on page 16 undefined on input line 10
22.


LaTeX Warning: Reference `eq:z31' on page 16 undefined on input line 1023.


LaTeX Warning: Reference `eq:shuffle' on page 16 undefined on input line 1024.


LaTeX Warning: Reference `eq:dilog-symbol' on page 16 undefined on input line 1
025.


LaTeX Warning: Reference `eq:rogers-5term' on page 16 undefined on input line 1
026.


LaTeX Warning: Reference `eq:bw-5term' on page 16 undefined on input line 1027.



LaTeX Warning: Reference `eq:cr-5term' on page 16 undefined on input line 1028.



LaTeX Warning: Reference `sec:fiveterm' on page 1 undefined on input line 1035.



LaTeX Warning: Reference `sec:identities' on page 1 undefined on input line 103
5.


LaTeX Warning: Reference `sec:theorems' on page 1 undefined on input line 1035.



LaTeX Warning: Reference `def:grading' on page 1 undefined on input line 1043.

[16]

LaTeX Warning: Reference `sec:status' on page 1 undefined on input line 1060.


LaTeX Warning: Reference `prop:shuffle' on page 1 undefined on input line 1073.



LaTeX Warning: Reference `thm:chen' on page 1 undefined on input line 1074.


LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
075.


LaTeX Warning: Reference `thm:symbol' on page 1 undefined on input line 1076.


LaTeX Warning: Reference `prop:dilog-identities' on page 1 undefined on input l
ine 1077.


LaTeX Warning: Reference `prop:doubleshuffle' on page 1 undefined on input line
 1078.


LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 1079.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 1080.



LaTeX Warning: Reference `thm:cr-5term' on page 1 undefined on input line 1081.



LaTeX Warning: Reference `ex:box' on page 1 undefined on input line 1082.


LaTeX Warning: Reference `rem:emergent' on page 1 undefined on input line 1083.



LaTeX Warning: Reference `rem:loopladder' on page 1 undefined on input line 108
3.


LaTeX Warning: Reference `prop:weight3' on page 1 undefined on input line 1084.



LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 1085.



LaTeX Warning: Reference `rem:elliptic' on page 1 undefined on input line 1086.



LaTeX Warning: Citation `Goncharov2001' on page 17 undefined on input line 1100
.


LaTeX Warning: Citation `Goncharov2005' on page 17 undefined on input line 1100
.


LaTeX Warning: Citation `BrownMTZ' on page 17 undefined on input line 1101.


LaTeX Warning: Citation `ZagierDilog' on page 17 undefined on input line 1102.


LaTeX Warning: Citation `ZagierBWR' on page 17 undefined on input line 1102.


LaTeX Warning: Citation `ZagierK' on page 17 undefined on input line 1103.


LaTeX Warning: Reference `sec:threads' on page 1 undefined on input line 1104.


LaTeX Warning: Citation `GSVV' on page 17 undefined on input line 1110.


LaTeX Warning: Citation `DuhrGanglRhodes' on page 17 undefined on input line 11
11.


LaTeX Warning: Citation `DuhrTASI' on page 17 undefined on input line 1111.


LaTeX Warning: Citation `PanzerSchnetz' on page 17 undefined on input line 1114
.


LaTeX Warning: Citation `BrownSVMZV' on page 17 undefined on input line 1114.


LaTeX Warning: Reference `sec:boundary' on page 1 undefined on input line 1116.



LaTeX Warning: Citation `BroedelDuhrDulatTancredi' on page 17 undefined on inpu
t line 1118.

[17]

LaTeX Warning: Reference `prop:termination' on page 1 undefined on input line 1
137.


LaTeX Warning: Reference `thm:cr-5term' on page 1 undefined on input line 1139.



LaTeX Warning: Reference `thm:bw-5term' on page 1 undefined on input line 1139.



LaTeX Warning: Reference `thm:fiveterm' on page 1 undefined on input line 1139.



LaTeX Warning: Reference `prop:periods' on page 1 undefined on input line 1143.


[18] [19]
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux)

LaTeX Warning: There were undefined references.


LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.


Package rerunfilecheck Warning: File `polylogarithms-iterated-propagation.out' 
has changed.
(rerunfilecheck)                Rerun to get outlines right
(rerunfilecheck)                or use package `bookmark'.

 )
(see the transcript file for additional information) </Users/mlong/Library/texl
ive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.657pk> </Users/mlon
g/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.480pk
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi7.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/l
ocal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local
/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr7.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy7.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/cm-super/sfbx1000.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/cm-super/sfbx1095.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/cm-super/sfbx1200.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/cm-super/sfbx1440.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/cm-super/sfbx1728.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/cm-super/sfcc1000.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/cm-super/sfcc1095.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/cm-super/sfrm0800.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/cm-super/sfrm1000.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/cm-super/sfrm1095.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/cm-super/sfsi1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/cm-super/sfss1000.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/cm-super/sfss1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/cm-super/sfsx1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/cm-super/sfti1000.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/cm-super/sfti1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
cm-super/sfti1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm
-super/sftt1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-s
uper/sftt1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-sup
er/sfxc1095.pfb>
Output written on /private/tmp/polylog-latexcheck/polylogarithms-iterated-propa
gation.pdf (19 pages, 633803 bytes).
Transcript written on /private/tmp/polylog-latexcheck/polylogarithms-iterated-p
ropagation.log.
Latexmk: Getting log file '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log'
Latexmk: Examining '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.fls'
Latexmk: Examining '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log'
Latexmk: Missing input file 'polylogarithms-iterated-propagation.toc' message in .log file:
  No file polylogarithms-iterated-propagation.toc.
Latexmk: References changed.
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux
  /private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.out
  /private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.toc

------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/polylog-latexcheck"  "papers/latex/polylogarithms-iterated-propagation.tex"'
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
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux)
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
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.out)
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/Ustmry.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/Ushuffle.fd)
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.toc
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/l
ocal/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-t1.enc}])
[2] [3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}] [4]
Underfull \hbox (badness 1107) in paragraph at lines 264--264
[]|\T1/cmr/m/n/10.95 Strong heuris-tic representation-

Underfull \hbox (badness 1009) in paragraph at lines 265--265
[]|\T1/cmr/m/n/10.95 Speculative philo-soph-i-cal on-tol-
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [5] [6]
[7] [8]
Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
\T1/cmr/m/it/10.95 with tan-gen-tial reg-u-lar-iza-tion at any sin-gu-lar end-p
oint. Con-se-quently $[][]\OT1/cmr/m/n/10.95 (\OML/cmm/m/it/10.95 x\OT1/cmr/m/n
/10.95 ) = \OMS/cmsy/m/n/10.95 ^^@\OML/cmm/m/it/10.95 I\OT1/cmr/m/n/10.95 (0; 1
\OML/cmm/m/it/10.95 ; \OT1/cmr/m/n/10.95 0\OML/cmm/m/it/10.95 ; [] ; \OT1/cmr/m
/n/10.95 0; \OML/cmm/m/it/10.95 x\OT1/cmr/m/n/10.95 )$
[9] [10] [11] [12] [13] [14]
Overfull \hbox (1.47057pt too wide) detected at line 885
[]
[15]
Underfull \hbox (badness 2671) in paragraph at lines 973--973
[]|\T1/cmr/m/n/10.95 Loop depth / func-tional

Underfull \hbox (badness 10000) in paragraph at lines 976--976
[]|\T1/cmr/m/n/10.95 Constant term in

Underfull \hbox (badness 10000) in paragraph at lines 976--976
\T1/cmr/m/n/10.95 loop/amplitude ex-pan-

Underfull \hbox (badness 10000) in paragraph at lines 978--978
[]|\T1/cmr/m/n/10.95 Ordered prop-a-ga-tion

Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981
 [] [] [] [] 
[16] [17] [18] [19] [20]
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux)

LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.

 )
(see the transcript file for additional information) </Users/mlong/Library/texl
ive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.657pk> </Users/mlon
g/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.480pk
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi7.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/l
ocal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local
/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr7.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy7.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/cm-super/sfbx1000.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/cm-super/sfbx1095.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/cm-super/sfbx1200.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/cm-super/sfbx1440.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/cm-super/sfbx1728.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/cm-super/sfcc1000.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/cm-super/sfcc1095.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/cm-super/sfrm0800.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/cm-super/sfrm1000.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/cm-super/sfrm1095.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/cm-super/sfsi1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/cm-super/sfss1000.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/cm-super/sfss1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/cm-super/sfsx1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/cm-super/sfti1000.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/cm-super/sfti1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
cm-super/sfti1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm
-super/sftt1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-s
uper/sftt1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-sup
er/sfxc1095.pfb>
Output written on /private/tmp/polylog-latexcheck/polylogarithms-iterated-propa
gation.pdf (20 pages, 651420 bytes).
Transcript written on /private/tmp/polylog-latexcheck/polylogarithms-iterated-p
ropagation.log.
Latexmk: Getting log file '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log'
Latexmk: Examining '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.fls'
Latexmk: Examining '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log'
Latexmk: References changed.
Latexmk: Log file says output to '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex':  Reasons for rerun
Changed files or newly in use/created:
  /private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux
  /private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.toc

------------
Run number 3 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -interaction=nonstopmode -halt-on-error -file-line-error -recorder -output-directory="/private/tmp/polylog-latexcheck"  "papers/latex/polylogarithms-iterated-propagation.tex"'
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
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux)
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
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.out)
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.out)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsa.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/umsb.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/stmaryrd/Ustmry.fd)
(/usr/local/texlive/2026/texmf-dist/tex/latex/shuffle/Ushuffle.fd)
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.toc
[1{/usr/local/texlive/2026/texmf-var/fonts/map/pdftex/updmap/pdftex.map}{/usr/l
ocal/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-t1.enc}])
[2] [3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}] [4]
Underfull \hbox (badness 1107) in paragraph at lines 264--264
[]|\T1/cmr/m/n/10.95 Strong heuris-tic representation-

Underfull \hbox (badness 1009) in paragraph at lines 265--265
[]|\T1/cmr/m/n/10.95 Speculative philo-soph-i-cal on-tol-
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd) [5] [6]
[7] [8]
Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
\T1/cmr/m/it/10.95 with tan-gen-tial reg-u-lar-iza-tion at any sin-gu-lar end-p
oint. Con-se-quently $[][]\OT1/cmr/m/n/10.95 (\OML/cmm/m/it/10.95 x\OT1/cmr/m/n
/10.95 ) = \OMS/cmsy/m/n/10.95 ^^@\OML/cmm/m/it/10.95 I\OT1/cmr/m/n/10.95 (0; 1
\OML/cmm/m/it/10.95 ; \OT1/cmr/m/n/10.95 0\OML/cmm/m/it/10.95 ; [] ; \OT1/cmr/m
/n/10.95 0; \OML/cmm/m/it/10.95 x\OT1/cmr/m/n/10.95 )$
[9] [10] [11] [12] [13] [14]
Overfull \hbox (1.47057pt too wide) detected at line 885
[]
[15]
Underfull \hbox (badness 2671) in paragraph at lines 973--973
[]|\T1/cmr/m/n/10.95 Loop depth / func-tional

Underfull \hbox (badness 10000) in paragraph at lines 976--976
[]|\T1/cmr/m/n/10.95 Constant term in

Underfull \hbox (badness 10000) in paragraph at lines 976--976
\T1/cmr/m/n/10.95 loop/amplitude ex-pan-

Underfull \hbox (badness 10000) in paragraph at lines 978--978
[]|\T1/cmr/m/n/10.95 Ordered prop-a-ga-tion

Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981
 [] [] [] [] 
[16] [17] [18] [19] [20]
(/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.aux) )
(see the transcript file for additional information) </Users/mlong/Library/texl
ive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.657pk> </Users/mlon
g/Library/texlive/2026/texmf-var/fonts/pk/ljfour/public/shuffle/shuffle10.480pk
></usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmex10.pfb>
</usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi10.pfb><
/usr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi6.pfb></u
sr/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi7.pfb></usr
/local/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmmi8.pfb></usr/l
ocal/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr10.pfb></usr/loc
al/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr12.pfb></usr/local
/texlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr6.pfb></usr/local/te
xlive/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr7.pfb></usr/local/texli
ve/2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmr8.pfb></usr/local/texlive/
2026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy6.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/amsfonts/cm/cmsy7.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/cm/cmsy8.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/amsfonts/euler/eufm10.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/amsfonts/symbols/msbm10.pfb></usr/local/texlive/2
026/texmf-dist/fonts/type1/public/cm-super/sfbx1000.pfb></usr/local/texlive/202
6/texmf-dist/fonts/type1/public/cm-super/sfbx1095.pfb></usr/local/texlive/2026/
texmf-dist/fonts/type1/public/cm-super/sfbx1200.pfb></usr/local/texlive/2026/te
xmf-dist/fonts/type1/public/cm-super/sfbx1440.pfb></usr/local/texlive/2026/texm
f-dist/fonts/type1/public/cm-super/sfbx1728.pfb></usr/local/texlive/2026/texmf-
dist/fonts/type1/public/cm-super/sfcc1000.pfb></usr/local/texlive/2026/texmf-di
st/fonts/type1/public/cm-super/sfcc1095.pfb></usr/local/texlive/2026/texmf-dist
/fonts/type1/public/cm-super/sfrm0800.pfb></usr/local/texlive/2026/texmf-dist/f
onts/type1/public/cm-super/sfrm1000.pfb></usr/local/texlive/2026/texmf-dist/fon
ts/type1/public/cm-super/sfrm1095.pfb></usr/local/texlive/2026/texmf-dist/fonts
/type1/public/cm-super/sfrm1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/t
ype1/public/cm-super/sfsi1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/typ
e1/public/cm-super/sfss1000.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1
/public/cm-super/sfss1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/p
ublic/cm-super/sfsx1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/pub
lic/cm-super/sfti1000.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/publi
c/cm-super/sfti1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/
cm-super/sfti1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm
-super/sftt1095.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-s
uper/sftt1200.pfb></usr/local/texlive/2026/texmf-dist/fonts/type1/public/cm-sup
er/sfxc1095.pfb>
Output written on /private/tmp/polylog-latexcheck/polylogarithms-iterated-propa
gation.pdf (20 pages, 651420 bytes).
Transcript written on /private/tmp/polylog-latexcheck/polylogarithms-iterated-p
ropagation.log.
Latexmk: Getting log file '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log'
Latexmk: Examining '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.fls'
Latexmk: Examining '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log'
Latexmk: Log file says output to '/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.pdf'
Latexmk: All targets (/private/tmp/polylog-latexcheck/polylogarithms-iterated-propagation.pdf) are up-to-date


codex
The paper compiles to a 20-page PDF; after reruns there are no fatal errors. I’m extracting the final log diagnostics now, focusing on unresolved refs/cites and box warnings that remain after references settle.
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '250,275p;486,503p;876,890p;960,982p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc 'rg -n "(''^!|Undefined control sequence|LaTeX Error|Package .* Error|Citation .*undefined|Reference .*undefined|There were undefined references|multiply defined|Overfull|Underfull|Label'"\\(s\\) may have changed|Rerun)\" /tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
399:Package: rerunfilecheck 2025-06-21 v1.11 Rerun checks for auxiliary files (HO)
565:Underfull \hbox (badness 1107) in paragraph at lines 264--264
570:Underfull \hbox (badness 1009) in paragraph at lines 265--265
580:Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
589:Overfull \hbox (1.47057pt too wide) detected at line 885
594:Underfull \hbox (badness 2671) in paragraph at lines 973--973
599:Underfull \hbox (badness 10000) in paragraph at lines 976--976
604:Underfull \hbox (badness 10000) in paragraph at lines 976--976
609:Underfull \hbox (badness 10000) in paragraph at lines 978--978
614:Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981

 succeeded in 0ms:
   250	%============================================================
   251	\section{The Epistemic Status System (S / H / P)}\label{sec:status}
   252	%============================================================
   253	
   254	Every dictionary entry and every claim below carries one of three labels. These are the library's core
   255	epistemic-honesty device.
   256	
   257	\begin{center}
   258	\renewcommand{\arraystretch}{1.3}
   259	\begin{tabular}{c p{0.35\textwidth} p{0.42\textwidth}}
   260	\toprule
   261	\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
   262	\midrule
   263	\stS & Standard use in mathematics or mathematical physics & The Goncharov coproduct on motivic polylogarithms \\
   264	\stH & Strong heuristic representation-dictionary entry & ``Weight $=$ loop order''; cobracket as ``cut'' \\
   265	\stP & Speculative philosophical ontology & Physical reality as motivic-categorical realization \\
   266	\bottomrule
   267	\end{tabular}
   268	\end{center}
   269	
   270	Composite labels \stS/\stH\ and \stH/\stP\ occur where an entry is standard as pure mathematics but
   271	heuristic or speculative in its \emph{physical} reading. We adopt the following rule without exception.
   272	
   273	\begin{definition}[Status monotonicity]\label{def:monotone}
   274	Order the labels by $\stS < \stH < \stP$. If two representation entries or theorems compose, the status
   275	of the composite is the \emph{minimum} of the two under this order: a chain of translations is only as
   486	
   487	\begin{theorem}[Chen path-independence for logarithmic forms; status \stS]\label{thm:chen}
   488	Let $a_1,\dots,a_N\in\CC$ and let $\gamma_0\simeq\gamma_1$ be homotopic paths in
   489	$\CC\setminus\{a_1,\dots,a_N\}$ with the same endpoints, the homotopy fixing the endpoints. Then the
   490	iterated integral \eqref{eq:chen} of the closed logarithmic forms $\omega_i=\mathrm{d}t/(t-a_i)$ is
   491	unchanged:
   492	\[
   493	I_{\gamma_0}(a_0;a_1,\dots,a_N;a_{N+1}) \;=\; I_{\gamma_1}(a_0;a_1,\dots,a_N;a_{N+1}),
   494	\]
   495	with tangential regularization at any singular endpoint. Consequently
   496	$\Li_n(x)=-I(0;1,0,\dots,0;x)$ of \eqref{eq:li-as-chen} is a well-defined multivalued analytic function
   497	on $\PP^1\setminus\{0,1,\infty\}$ whose monodromy is exactly the analytic-continuation data organized by
   498	the later cobracket.
   499	\end{theorem}
   500	
   501	\begin{proof}
   502	This is Chen's fundamental theorem of iterated path integrals (Chen, 1977). The key point is that the
   503	iterated integral of a collection of \emph{closed} $1$-forms along a path is invariant under homotopy of
   876	first genuinely multiple polylogarithm ($\Li_{2,1}$) appears and where the shuffle relation first
   877	becomes visible at the level of symbols.
   878	
   879	\begin{proposition}[Weight-three symbols; status \stS]\label{prop:weight3}
   880	\begin{align}
   881	\Symb(\Li_3(x)) &= -(1-x)\otimes x\otimes x, \label{eq:symb-li3}\\
   882	\Symb(\log x)\text{-shuffle:}\quad
   883	\Symb\!\big(\log(x)\,\Li_2(x)\big) &= -\big(x\otimes(1-x)\otimes x + (1-x)\otimes x\otimes x
   884	+ (1-x)\otimes x\otimes x\big)_{\!\Sh}, \label{eq:symb-shuffle}
   885	\end{align}
   886	where in \eqref{eq:symb-shuffle} the subscript $\Sh$ denotes the shuffle of the weight-one symbol $x$
   887	into the weight-two symbol $-(1-x)\otimes x$ of $\Li_2$.
   888	\end{proposition}
   889	
   890	\begin{proof}
   960	\section{Physical Interpretation via the Dictionary}\label{sec:physdict}
   961	%============================================================
   962	
   963	We collect the topic-specific dictionary for this rung, refining the seed table of \Cref{sec:dict}.
   964	
   965	\begin{center}
   966	\renewcommand{\arraystretch}{1.25}
   967	\begin{longtable}{p{0.26\textwidth} p{0.29\textwidth} p{0.29\textwidth} c}
   968	\toprule
   969	\textbf{Mathematics} & \textbf{Physical representation} & \textbf{Decomposition meaning} & \textbf{Status} \\
   970	\midrule
   971	Polylogarithm $\Li_n(x)$ & Layered propagation function & Iterated amplitude contribution & \stS \\
   972	Multiple polylogarithm & Multi-scale iterated propagation & Nested channel dependence & \stS \\
   973	Weight grading & Transcendental complexity & Loop depth / functional complexity & \stS/\stH \\
   974	Depth grading & Iterated-integral nesting & Number of nested propagation layers & \stS/\stH \\
   975	Symbol of polylogarithm & First-order function decomposition & Branch-cut / discontinuity data & \stS \\
   976	Multiple zeta value & Special period & Constant term in loop/amplitude expansions & \stS \\
   977	Shuffle relation & Product relation of iterated integrals & Equivalent propagation orderings & \stS \\
   978	Chen iterated integral & Ordered propagation against singularities & Rigorous incarnation of the generators & \stS \\
   979	Five-term relation & Universal $\Li_2$ identity & Weight-two cobracket kernel & \stS \\
   980	\bottomrule
   981	\end{longtable}
   982	\end{center}

exec
/usr/local/bin/zsh -lc "rg -n \"\\\\label\\{|\\\\ref\\{|\\\\Cref\\{|\\\\eqref\\{|\\\\cite\\{\" papers/latex/polylogarithms-iterated-propagation.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 2 in 0ms:
rg: regex parse error:
    (?:\label\{|\ref\{|\Cref\{|\eqref\{|\cite\{)
       ^^
error: unrecognized escape sequence

codex
The remaining compiler diagnostics are box-quality warnings, not unresolved references or missing citations. I’m doing one more source pass for notation-level inconsistencies that the compiler cannot catch.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'rg -n "(Undefined|undefined|LaTeX Warning|Package cleveref|cref|Citation|Reference|multiply|Overfull|Underfull|badness|Warning)" /tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
410:Package cleveref Info: `hyperref' support loaded on input line 2370.
411:LaTeX Info: Redefining \cref on input line 2370.
413:LaTeX Info: Redefining \crefrange on input line 2370.
419:LaTeX Info: Redefining \labelcref on input line 2370.
421:Package cleveref Info: `amsthm' support loaded on input line 3026.
565:Underfull \hbox (badness 1107) in paragraph at lines 264--264
570:Underfull \hbox (badness 1009) in paragraph at lines 265--265
580:Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
589:Overfull \hbox (1.47057pt too wide) detected at line 885
594:Underfull \hbox (badness 2671) in paragraph at lines 973--973
599:Underfull \hbox (badness 10000) in paragraph at lines 976--976
604:Underfull \hbox (badness 10000) in paragraph at lines 976--976
609:Underfull \hbox (badness 10000) in paragraph at lines 978--978
614:Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981

exec
/usr/local/bin/zsh -lc "rg -n \"transcendental depth|weight \\"'$='"\\"'$ loop order|depth '"\\"'$='"\\"'$ loop order|Weight grading|Depth grading|loop order|loop depth|loop-order|functional transcendentality" papers/latex/polylogarithms-iterated-propagation.tex' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
96:slogan: \textbf{transcendental depth $=$ loop order}. We prove Chen's path-independence theorem for
166:\fbox{\textbf{transcendental depth $=$ loop order}}
170:perturbative computation tracks the physical complexity (loop order, number of propagators) of that
189:``depth $=$ loop order'': complexity is bounded, finite, and reduces to elementary $\log$ data.
231:Weight grading & Complexity depth / loop order / transcendental depth \\
264:\stH & Strong heuristic representation-dictionary entry & ``Weight $=$ loop order''; cobracket as ``cut'' \\
280:We flag the reading ``weight $=$ loop order'' as \stS/\stH: the weight grading and its properties are
281:standard mathematics (\stS), while its identification with physical loop order is a strong heuristic
455:\text{weight} &= \text{loop order / functional transcendentality},\\
466:\begin{remark}[The emergent property: transcendental depth $=$ loop order; status \stS/\stH]
472:loop order is the emergent property this rung names. It is \emph{not} a theorem in the generality of all
534:We now state the fact that makes ``depth $=$ loop order'' a bounded, finite statement. We work in the
864:``transcendental depth $=$ loop order'', and \Cref{prop:termination} is its structural guarantee: each
935:The slogan ``weight $=$ loop order'' has a precise boundary, and intellectual honesty (and the status
949:full theorem belongs to Rung~IV. Here we record only the phenomenology: ``depth $=$ loop order'' is a
973:Weight grading & Transcendental complexity & Loop depth / functional complexity & \stS/\stH \\
974:Depth grading & Iterated-integral nesting & Number of nested propagation layers & \stS/\stH \\
1047:should be surveyed to pin down exactly where ``weight $=$ loop order'' begins to require a strictly larger
1049:loop-order correspondence.
1083:\Cref{rem:emergent},\,\Cref{rem:loopladder} & Weight $=$ loop order & \stS/\stH \\
1107:\paragraph{Scattering amplitudes.} The identification ``weight $=$ loop order'' is the working
1134:iterated integrals. The grading is physically meaningful --- weight tracks loop order, depth tracks

exec
/usr/local/bin/zsh -lc "rg -n -F '\\label{' papers/latex/polylogarithms-iterated-propagation.tex
rg -n -F '\\ref{' papers/latex/polylogarithms-iterated-propagation.tex
rg -n -F '\\Cref{' papers/latex/polylogarithms-iterated-propagation.tex
rg -n -F '\\eqref{' papers/latex/polylogarithms-iterated-propagation.tex
rg -n -F '\\cite{' papers/latex/polylogarithms-iterated-propagation.tex" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
113:\section{Introduction}\label{sec:intro}
211:\section{The Mathematics \texorpdfstring{$\leftrightarrow$}{<->} Physics Dictionary}\label{sec:dict}
251:\section{The Epistemic Status System (S / H / P)}\label{sec:status}
273:\begin{definition}[Status monotonicity]\label{def:monotone}
286:\section{Master Formulas}\label{sec:master}
291:\text{observable} &= \Real(\text{abstract structure}), \label{eq:master1}\\
292:\Amp &= \per(\Ampm), \label{eq:master2}\\
293:\Delta(\Ampm) &= \textstyle\sum_i \Ampm_{i,1}\otimes \Ampm_{i,2}, \label{eq:master3}\\
294:\delta &: \Lcoalg \longrightarrow \Lambda^2\Lcoalg, \label{eq:master4}\\
295:\wt(x) &= n \ \text{ for } x\in\Lcoalg{}_n, \qquad \dep(x)=\text{depth}, \label{eq:master5}\\
296:\per(\Pi) &= \int_\Gamma \omega, \qquad \Pi=(X,D,\omega,\Gamma). \label{eq:master6}
308:\section{Core Objects: Polylogarithms and Iterated Integrals}\label{sec:core}
313:\begin{definition}[Classical polylogarithm; status \stS]\label{def:classical}
323:\begin{equation}\label{eq:polydiff}
337:\begin{definition}[Multiple polylogarithm; status \stS]\label{def:mpl}
347:\begin{definition}[Multiple zeta values; status \stS]\label{def:mzv}
361:\begin{definition}[Chen iterated integral; status \stS]\label{def:chen}
365:\begin{equation}\label{eq:chen}
375:\begin{equation}\label{eq:li-as-chen}
383:\begin{example}[$\Li_2$ as a double iterated integral; status \stS]\label{ex:li2-iterated}
407:\begin{proposition}[Shuffle product; status \stS]\label{prop:shuffle}
409:\begin{equation}\label{eq:shuffle}
434:\begin{definition}[Symbol; status \stS]\label{def:symbol}
439:\begin{equation}\label{eq:symbol-rec}
448:\section{Weight, Depth, and the Emergent Property}\label{sec:grading}
451:\begin{definition}[Weight and depth grading; status \stS/\stH]\label{def:grading}
467:\label{rem:emergent}
482:\section{Chen's Theorem and Termination of the Coproduct}\label{sec:theorems}
487:\begin{theorem}[Chen path-independence for logarithmic forms; status \stS]\label{thm:chen}
539:\begin{proposition}[Termination at weight-one primitives; status \stS]\label{prop:termination}
573:\begin{theorem}[Symbol and cobracket of $\Li_2$; status \stS]\label{thm:symbol}
575:\begin{equation}\label{eq:dilog-coprod}
580:\begin{equation}\label{eq:dilog-symbol}
602:\section{Functional Identities and the Double-Shuffle Relations}\label{sec:identities}
614:\begin{proposition}[Reflection, inversion, Landen, duplication; status \stS]\label{prop:dilog-identities}
617:\Li_2(x) + \Li_2(1-x) &= \frac{\pi^2}{6} - \log(x)\log(1-x), \label{eq:reflection}\\
618:\Li_2(x) + \Li_2\!\left(\tfrac1x\right) &= -\frac{\pi^2}{6} - \tfrac12\log^2(-x), \label{eq:inversion}\\
619:\Li_2(x) + \Li_2\!\left(\frac{x}{x-1}\right) &= -\tfrac12\log^2(1-x), \label{eq:landen}\\
620:\Li_2(x^2) &= 2\big(\Li_2(x) + \Li_2(-x)\big). \label{eq:duplication}
654:\begin{proposition}[A double-shuffle relation; status \stS]\label{prop:doubleshuffle}
657:\begin{equation}\label{eq:z31}
666:\begin{equation}\label{eq:stuffle22}
671:\begin{equation}\label{eq:shuffle22}
688:\section{The Five-Term Relation: The Load-Bearing Example}\label{sec:fiveterm}
698:\begin{definition}[Rogers dilogarithm; status \stS]\label{def:rogers}
706:\begin{theorem}[Five-term relation, Rogers form; status \stS]\label{thm:fiveterm}
708:\begin{equation}\label{eq:rogers-5term}
730:\begin{definition}[Bloch--Wigner function; status \stS]\label{def:bw}
740:\begin{theorem}[Five-term relation, Bloch--Wigner form; status \stS]\label{thm:bw-5term}
742:\begin{equation}\label{eq:bw-5term}
763:\begin{theorem}[Five-term relation, cross-ratio form; status \stS]\label{thm:cr-5term}
767:\begin{equation}\label{eq:cr-5term}
793:\section{How the Example Threads the Ladder}\label{sec:threads}
813:\begin{equation}\label{eq:bloch-group}
822:\begin{equation}\label{eq:bloch-regulator}
836:\section{Weight Two from One Loop: The Box Function}\label{sec:box}
843:\begin{example}[The one-loop box function; status \stS\ (computation), \stH\ (reading)]\label{ex:box}
848:\begin{equation}\label{eq:box}
860:\begin{remark}[The loop-to-weight ladder; status \stS/\stH]\label{rem:loopladder}
872:\section{Higher Weight: The Symbols of \texorpdfstring{$\Li_3$}{Li3} and \texorpdfstring{$\Li_{2,1}$}{Li21}}\label{sec:higher}
879:\begin{proposition}[Weight-three symbols; status \stS]\label{prop:weight3}
881:\Symb(\Li_3(x)) &= -(1-x)\otimes x\otimes x, \label{eq:symb-li3}\\
884:+ (1-x)\otimes x\otimes x\big)_{\!\Sh}, \label{eq:symb-shuffle}
909:\section{Polylogarithms as Periods: The Forward Link to Motives}\label{sec:periods}
915:\begin{proposition}[Multiple polylogarithms are periods; status \stS, forward statement]\label{prop:periods}
932:\section{The Boundary of the Tame Story}\label{sec:boundary}
938:\begin{remark}[Where the mixed-Tate picture ends; status \stS\ as mathematics]\label{rem:elliptic}
960:\section{Physical Interpretation via the Dictionary}\label{sec:physdict}
985:\section{Numerical and Formal Verification}\label{sec:code}
1038:\section{Open Problems}\label{sec:open}
1057:\section{Epistemic-Status Summary}\label{sec:statussummary}
1092:\section{Context and Related Work}\label{sec:context}
1129:\section{Conclusion}\label{sec:concl}
1154:\begin{thebibliography}{99}\label{sec:refs}
183:\item \Cref{thm:chen} (Chen path-independence): iterated integrals of closed logarithmic $1$-forms
186:\item \Cref{prop:termination} (termination of the iterated coproduct): the reduced coproduct strictly
190:\item \Cref{thm:fiveterm} (the five-term relation, three forms): the fundamental functional equation of
193:\item \Cref{thm:symbol} (symbol and shuffle): the symbol of $\Li_2$ is $\Symb(\Li_2(x))=-(1-x)\otimes x$,
199:records the structural statements. \Cref{sec:code} describes both.
204:(\Cref{sec:refs}), and it makes its interpretive commitments explicit through a three-valued status
205:system, described in \Cref{sec:status}, that tags every dictionary entry and every claim as
283:where the boundary lies (\Cref{sec:boundary}).
332:we make precise in \Cref{def:chen} below. The number $n$ is the \emph{weight}; it counts the layers of
427:The series representation of \Cref{def:mzv} satisfies a second, distinct product (the \emph{stuffle} or
430:relations among MZVs; we use only the shuffle relation computationally (\Cref{sec:code}).
475:sunrise family up to its elliptic boundary, \Cref{sec:boundary}) and known exceptions once elliptic and
562:\Cref{prop:termination} is the precise fact behind the emergent property of \Cref{rem:emergent}:
625:Each is an equality of weight-two functions, so by \Cref{def:symbol} it suffices to check the symbols
632:using \Cref{thm:symbol} for the first term and the substitution $x\mapsto1-x$ (which also swaps the
643:combination $\arg(1-z)\log|z|$ in \Cref{def:bw} is chosen so that the multivalued pieces produced by
645:$\Dbw(z)=-\Dbw(1/z)=-\Dbw(1-z)$ recorded in \Cref{thm:bw-5term}. The reflection and duplication
646:identities are numerically certified by the \textsc{Haskell} code of \Cref{sec:code}.
655:In the summation convention of \Cref{def:mpl}--\Cref{def:mzv} (indices increasing, $\zeta(n_1,n_2)=
682:in \Cref{sec:code}. Physically (status \stH) the two products encode two ways of organizing the same
693:$\Li_2$, and (as we indicate in \Cref{sec:threads}) the coalgebraic and regulator-theoretic structure of
749:on the anharmonic orbit of a cross-ratio (\Cref{sec:threads}).
788:$\mathrm{Conf}_5(\PP^1)$. The \textsc{Haskell} code of \Cref{sec:code} verifies all three numerically to
817:$\Lcoalg(\FF)_2$. Concretely, using \Cref{thm:symbol}, the cobracket of the generator $\{x\}$ is
839:The emergent property of \Cref{rem:emergent} deserves a concrete physical anchor. The cleanest is the
863:\Cref{prop:doubleshuffle}); the $\ell$-loop ladder to weight $2\ell$. This is the empirical content of
864:``transcendental depth $=$ loop order'', and \Cref{prop:termination} is its structural guarantee: each
868:with the elliptic boundary of \Cref{sec:boundary} marking where the plain weight count must be refined.
875:The symbol calculus of \Cref{def:symbol} scales to all weights; we illustrate weight three, where the
906:\Cref{sec:open}. \end{remark}
916:The multiple polylogarithms $\Li_{n_1,\dots,n_d}(x_1,\dots,x_d)$ of \Cref{def:mpl} (and their cyclotomic
924:We do not prove \Cref{prop:periods} here --- the construction of the motivic fundamental group and the
939:The multiple polylogarithms of \Cref{def:mpl} are periods of a \emph{mixed Tate} object
940:(\Cref{prop:periods}). Not every Feynman integral stays inside this world. The simplest failure is the
945:polylogarithmic alphabet of \Cref{def:symbol} is no longer sufficient: one must enlarge the alphabet to
963:We collect the topic-specific dictionary for this rung, refining the seed table of \Cref{sec:dict}.
994:(iii) the shuffle product on words, with a test that \Cref{prop:shuffle} holds on random words; (iv) the
995:symbol of $\Li_2$ as the tensor $-(1-x)\otimes x$ of \Cref{thm:symbol}; and (v) numerical checks of all
996:three forms of the five-term relation (\Cref{thm:fiveterm,thm:bw-5term,thm:cr-5term}) on random
1004:\Cref{prop:termination} as a \texttt{theorem}; and the five-term relation as a \texttt{theorem} on a
1035:\Cref{sec:theorems,sec:identities,sec:fiveterm}.
1043:depth grading of \Cref{def:grading} and the number of independent Mandelstam-invariant channels a given
1060:Following the discipline of \Cref{sec:status}, we tabulate every numbered claim of this rung with its
1073:\Cref{prop:shuffle} & Shuffle product of iterated integrals & \stS\ (math), \stH\ (reading) \\
1074:\Cref{thm:chen} & Chen path-independence & \stS \\
1075:\Cref{prop:termination} & Termination at weight-one primitives & \stS \\
1076:\Cref{thm:symbol} & Symbol/cobracket of $\Li_2$ & \stS \\
1077:\Cref{prop:dilog-identities} & Reflection/inversion/Landen/duplication & \stS \\
1078:\Cref{prop:doubleshuffle} & Double-shuffle $\zeta(1,3)=\tfrac14\zeta(4)$ & \stS \\
1079:\Cref{thm:fiveterm} & Five-term relation (Rogers) & \stS \\
1080:\Cref{thm:bw-5term} & Five-term relation (Bloch--Wigner) & \stS \\
1081:\Cref{thm:cr-5term} & Five-term relation (cross-ratio) & \stS \\
1082:\Cref{ex:box} & One-loop box $=$ weight two & \stS\ (comp.), \stH\ (reading) \\
1083:\Cref{rem:emergent},\,\Cref{rem:loopladder} & Weight $=$ loop order & \stS/\stH \\
1084:\Cref{prop:weight3} & Weight-three symbols & \stS \\
1085:\Cref{prop:periods} & Multiple polylogs are periods & \stS\ (forward) \\
1086:\Cref{rem:elliptic} & Non-Tate / elliptic boundary & \stS \\
1104:the well-definedness of the Bloch--Wigner regulator on the Bloch group (our \Cref{sec:threads}) is the
1116:\paragraph{The elliptic frontier.} The boundary of \Cref{sec:boundary} is the subject of an active
1137:weight, so complexity is finitely generated by weight-one logarithms (\Cref{prop:termination}). The
1139:(\Cref{thm:fiveterm,thm:bw-5term,thm:cr-5term}), is the connective tissue of the whole library: it is at
1143:single pre-numerical object (\Cref{prop:periods}), which the next rung constructs: the amplitude
304:rather than $\Lcoalg\otimes\Lcoalg$. Rung~II is where the weight grading of \eqref{eq:master5} first
305:appears and where the functions realized by $\per$ in \eqref{eq:master2} are constructed.
331:Iterating \eqref{eq:polydiff} down to $\Li_1$ realizes $\Li_n$ as an $n$-fold iterated integral, which
384:We verify \eqref{eq:li-as-chen} for $n=2$ directly. By definition, with the innermost letter $a_1=1$ and
394:using $\Li_2(x)=-\int_0^x\log(1-t)\,\mathrm{d}t/t$ from \eqref{eq:polydiff}. This makes the ``iterated
402:The passage \eqref{eq:li-as-chen} is the bridge between the ``propagation'' picture (each factor
425:exactly one shuffle term \eqref{eq:shuffle}. \end{proof}
461:\eqref{eq:polydiff} lowers weight by one; the shuffle product \eqref{eq:shuffle} is weight-additive; the
462:symbol \eqref{eq:symbol-rec} of a weight-$n$ function is a length-$n$ tensor of weight-one letters. The
490:iterated integral \eqref{eq:chen} of the closed logarithmic forms $\omega_i=\mathrm{d}t/(t-a_i)$ is
496:$\Li_n(x)=-I(0;1,0,\dots,0;x)$ of \eqref{eq:li-as-chen} is a well-defined multivalued analytic function
515:For \eqref{eq:li-as-chen}: the forms $\mathrm{d}t/t$ and $\mathrm{d}t/(t-1)$ are closed on
529:period datum \eqref{eq:master6} that a later rung evaluates.
587:From \eqref{eq:polydiff}, $\mathrm{d}\Li_2(x)=\Li_1(x)\,\mathrm{d}x/x = -\log(1-x)\,\dlog x$. Applying
588:the symbol recursion \eqref{eq:symbol-rec} with the single term $F_1=\Li_1(x)=-\log(1-x)$ and
593:\eqref{eq:dilog-symbol}. Antisymmetrizing the two tensor slots (the map $a\otimes b\mapsto a\wedge b$)
596:The two tensor slots of \eqref{eq:dilog-symbol} are the two weight-one primitives $1-x$ and $x$;
608:are proved most cleanly at the level of the symbol \eqref{eq:symbol-rec}, which reduces a functional
627:one convenient point. We do the reflection identity \eqref{eq:reflection} in detail; the others are
644:\eqref{eq:reflection}--\eqref{eq:inversion} cancel, yielding the clean symmetries
650:Multiple zeta values carry \emph{two} products: the shuffle \eqref{eq:shuffle}, from their
676:\eqref{eq:stuffle22} from \eqref{eq:shuffle22} gives $4\zeta(1,3)=\zeta(4)$; with $\zeta(4)=\pi^4/90$
677:this is \eqref{eq:z31}. \end{proof}
679:Relation \eqref{eq:z31} is the smallest nontrivial member of the family of double-shuffle relations that
716:Fix $y$ and differentiate both sides of \eqref{eq:rogers-5term} with respect to $x$. Using
726:fixes the constant of integration to zero, proving \eqref{eq:rogers-5term}. \end{proof}
755:\eqref{eq:rogers-5term}; taking the imaginary part of the analytic five-term relation and adding the
756:correction terms cancels all elementary contributions, leaving \eqref{eq:bw-5term}. Single-valuedness of
775:\frac{1-v}{1-uv}$ of \eqref{eq:bw-5term} for appropriate $u=u(z_3,z_4)$, $v=v(z_3,z_4)$, with the signs
777:\eqref{eq:bw-5term} yields \eqref{eq:cr-5term}. Conversely, invariance of $\Dbw\circ r$ under the
785:five-term relation. The Rogers form \eqref{eq:rogers-5term} is the real-variable statement on $(0,1)$;
786:the Bloch--Wigner form \eqref{eq:bw-5term} is its single-valued, all-argument completion; the
787:cross-ratio form \eqref{eq:cr-5term} is its coordinate-free geometric statement on
801:\item \textbf{Rung~I (status \stS).} The arguments of $\Dbw$ in \eqref{eq:cr-5term} are literally
825:is well-defined precisely because $\Dbw$ respects the five-term relation \eqref{eq:bw-5term}. The
856:$\Amp=\per(\Ampm)$ of \eqref{eq:master2} made explicit at one loop: the amplitude \emph{is} a period of
886:where in \eqref{eq:symb-shuffle} the subscript $\Sh$ denotes the shuffle of the weight-one symbol $x$
891:For \eqref{eq:symb-li3}: from $\mathrm{d}\Li_3(x)=\Li_2(x)\,\dlog x$, the recursion \eqref{eq:symbol-rec}
892:gives $\Symb(\Li_3(x))=\Symb(\Li_2(x))\otimes x=-(1-x)\otimes x\otimes x$. For \eqref{eq:symb-shuffle}:
929:\eqref{eq:master2} first acquires content: the amplitude constants are periods.
1021:Reflection $\Li_2(x)+\Li_2(1-x)=\zeta(2)-\log x\log(1-x)$ & \eqref{eq:reflection} & $<10^{-12}$ \\
1022:Duplication $\Li_2(x^2)=2(\Li_2(x)+\Li_2(-x))$ & \eqref{eq:duplication} & $<10^{-12}$ \\
1023:Double shuffle $\zeta(1,3)=\tfrac14\zeta(4)$ & \eqref{eq:z31} & $<10^{-10}$ \\
1024:Shuffle product on random words & \eqref{eq:shuffle} & exact (rational) \\
1025:Symbol $\Symb(\Li_2(x))=-(1-x)\otimes x$ & \eqref{eq:dilog-symbol} & exact (formal) \\
1026:Five-term, Rogers form & \eqref{eq:rogers-5term} & $<10^{-11}$ \\
1027:Five-term, Bloch--Wigner form & \eqref{eq:bw-5term} & $<10^{-11}$ \\
1028:Five-term, cross-ratio form (5 random points) & \eqref{eq:cr-5term} & $<10^{-10}$ \\
1100:integrals~\cite{Goncharov2001,Goncharov2005}, Brown's proof that motivic MZVs over $\ZZ$ are generated
1101:by the $\zeta(2)$ and odd-weight generators~\cite{BrownMTZ}, and Zagier's dilogarithm
1102:survey~\cite{ZagierDilog,ZagierBWR} are the pillars. The five-term relation and the Bloch group belong
1103:to Zagier's programme relating polylogarithms to $K$-theory and Dedekind zeta values~\cite{ZagierK};
1110:$\mathcal N=4$ super Yang--Mills to a few lines~\cite{GSVV}; the polygon-to-symbol dictionary of Duhr,
1111:Gangl, and Rhodes~\cite{DuhrGanglRhodes} and Duhr's TASI lectures~\cite{DuhrTASI} are the standard
1114:periods~\cite{PanzerSchnetz} and in Brown's single-valued period programme~\cite{BrownSVMZV}.
1118:Duhr, Dulat, and Tancredi~\cite{BroedelDuhrDulatTancredi}, extend the alphabet beyond the mixed-Tate

codex
I found the main notation issue the compiler cannot catch: the paper repeatedly says “transcendental depth = loop order,” but the formal definitions use weight for loop order and depth for nesting/channel count. I’ll include that with the formatting fixes.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '560,620p' /tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:


[2] [3{/usr/local/texlive/2026/texmf-dist/fonts/enc/dvips/cm-super/cm-super-ts1
.enc}]
ignored: Infinite glue shrinkage found in box being split [4]
Underfull \hbox (badness 1107) in paragraph at lines 264--264
[]|\T1/cmr/m/n/10.95 Strong heuris-tic representation-
 []


Underfull \hbox (badness 1009) in paragraph at lines 265--265
[]|\T1/cmr/m/n/10.95 Speculative philo-soph-i-cal on-tol-
 []

LaTeX Font Info:    Trying to load font information for U+euf on input line 297
.
(/usr/local/texlive/2026/texmf-dist/tex/latex/amsfonts/ueuf.fd
File: ueuf.fd 2013/01/14 v3.01 Euler Fraktur
) [5] [6]
[7] [8]
Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
\T1/cmr/m/it/10.95 with tan-gen-tial reg-u-lar-iza-tion at any sin-gu-lar end-p
oint. Con-se-quently $[][]\OT1/cmr/m/n/10.95 (\OML/cmm/m/it/10.95 x\OT1/cmr/m/n
/10.95 ) = \OMS/cmsy/m/n/10.95 ^^@\OML/cmm/m/it/10.95 I\OT1/cmr/m/n/10.95 (0; 1
\OML/cmm/m/it/10.95 ; \OT1/cmr/m/n/10.95 0\OML/cmm/m/it/10.95 ; [] ; \OT1/cmr/m
/n/10.95 0; \OML/cmm/m/it/10.95 x\OT1/cmr/m/n/10.95 )$
 []

[9] [10] [11] [12] [13] [14]
Overfull \hbox (1.47057pt too wide) detected at line 885
[]
 []

[15]
Underfull \hbox (badness 2671) in paragraph at lines 973--973
[]|\T1/cmr/m/n/10.95 Loop depth / func-tional
 []


Underfull \hbox (badness 10000) in paragraph at lines 976--976
[]|\T1/cmr/m/n/10.95 Constant term in
 []


Underfull \hbox (badness 10000) in paragraph at lines 976--976
\T1/cmr/m/n/10.95 loop/amplitude ex-pan-
 []


Underfull \hbox (badness 10000) in paragraph at lines 978--978
[]|\T1/cmr/m/n/10.95 Ordered prop-a-ga-tion
 []


Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981
 [] [] [] [] 
 []

[16]
LaTeX Font Info:    Font shape `T1/cmtt/bx/n' in size <10.95> not available
(Font)              Font shape `T1/cmtt/m/n' tried instead on input line 992.

exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '88,102p;160,172p;448,458p;462,476p;530,545p;858,866p;932,951p;1129,1136p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
    88	constituents. The governing perspective treats a physical observable --- a scattering amplitude, a
    89	Feynman integral, a period --- as the numerical realization of a pre-numerical structured object, and
    90	asks not \emph{what is its value} but \emph{what is it made of}. Rung~I supplied the disciplined domain
    91	of observable ratios: a field $\FF$, its multiplicative group $\FF^\times$, cross-ratios, and the
    92	punctured projective line $\PP^1\setminus\{0,1,\infty\}$. This paper introduces the graded family of
    93	special functions defined on that domain: the classical polylogarithm $\Li_n$, the multiple
    94	polylogarithms, multiple zeta values, and Chen's iterated path integrals, organized by a
    95	\emph{weight} and \emph{depth} bigrading. The emergent structural property of this rung is a precise
    96	slogan: \textbf{transcendental depth $=$ loop order}. We prove Chen's path-independence theorem for
    97	iterated integrals of logarithmic forms, we establish that the iterated reduced coproduct of a
    98	weight-$n$ polylogarithm terminates after at most $n-1$ steps at weight-one logarithmic leaves, and we
    99	give a complete, three-form treatment (Rogers, Bloch--Wigner, cross-ratio) of the five-term relation
   100	for the dilogarithm --- the single load-bearing worked example that threads through the whole ladder,
   101	reappearing as the defining relation of the Bloch group (a later rung's cobracket kernel) and as the
   102	well-definedness condition for the Bloch--Wigner regulator. Every entry of the math$\leftrightarrow$physics
   160	Rung~II --- the present paper --- populates that domain with functions. We introduce the classical
   161	polylogarithm $\Li_n(x)=\sum_{k\ge1}x^k/k^n$, its multi-variable generalizations, the multiple zeta
   162	values, and their common analytic incarnation as Chen iterated path integrals. These carry a
   163	\emph{weight} and a \emph{depth} grading. The emergent property we name is the slogan
   164	
   165	\begin{center}
   166	\fbox{\textbf{transcendental depth $=$ loop order}}
   167	\end{center}
   168	
   169	the statement that the algebraic complexity (weight) of the special functions produced by a
   170	perturbative computation tracks the physical complexity (loop order, number of propagators) of that
   171	computation. This is the first appearance in the ladder of a \emph{graded} family of transcendental
   172	functions whose grading is physically meaningful, and it is the structural precondition for everything
   448	\section{Weight, Depth, and the Emergent Property}\label{sec:grading}
   449	%============================================================
   450	
   451	\begin{definition}[Weight and depth grading; status \stS/\stH]\label{def:grading}
   452	The \emph{weight} $n=n_1+\cdots+n_d$ measures transcendental complexity; the \emph{depth} $d$ counts
   453	the number of nested iterated-integration layers. The physical reading (status \stH) is:
   454	\begin{align*}
   455	\text{weight} &= \text{loop order / functional transcendentality},\\
   456	\text{depth} &= \text{number of independent kinematic channels}.
   457	\end{align*}
   458	\end{definition}
   462	symbol \eqref{eq:symbol-rec} of a weight-$n$ function is a length-$n$ tensor of weight-one letters. The
   463	grading is what makes ``how complicated is this function'' into a number rather than an impression, and
   464	the emergent property of the rung is the physical interpretation of that number.
   465	
   466	\begin{remark}[The emergent property: transcendental depth $=$ loop order; status \stS/\stH]
   467	\label{rem:emergent}
   468	Perturbative computations in quantum field theory produce, order by order in the loop expansion,
   469	transcendental functions of increasing weight: a one-loop finite integral is generically weight two
   470	(dilogarithms), an $\ell$-loop integral is generically weight $2\ell$ in four dimensions, and the
   471	constants appearing are MZVs of the corresponding weight. The empirical regularity that weight tracks
   472	loop order is the emergent property this rung names. It is \emph{not} a theorem in the generality of all
   473	QFTs: it is a strong heuristic (\stH) with a large body of confirming case studies (finite integrals in
   474	$\phi^4$ theory; the six-gluon remainder function in planar $\mathcal N=4$ super Yang--Mills; the
   475	sunrise family up to its elliptic boundary, \Cref{sec:boundary}) and known exceptions once elliptic and
   476	higher-genus geometry enters. The mathematical content that \emph{is} a theorem --- and that makes the
   530	\end{remark}
   531	
   532	\subsection{Termination of the iterated coproduct}
   533	
   534	We now state the fact that makes ``depth $=$ loop order'' a bounded, finite statement. We work in the
   535	connected graded Hopf algebra $\HH=\bigoplus_{n\ge0}\HH_n$ of motivic periods (weight grading,
   536	$\HH_0=\QQ\cdot1$), with reduced coproduct $\reduced(x)=\Delta(x)-x\otimes1-1\otimes x$ on the
   537	augmentation ideal $\overline\HH=\ker\varepsilon$.
   538	
   539	\begin{proposition}[Termination at weight-one primitives; status \stS]\label{prop:termination}
   540	Let $x\in\HH$ be a (motivic) polylogarithm of weight $n\ge1$. Then $\reduced$ is graded and strictly
   541	lowers weight in each tensor factor, and its iteration on $x$ terminates after at most $n-1$ steps, with
   542	terminal leaves of weight one. In symbols, the tower
   543	\[
   544	x \xmapsto{\reduced} \textstyle\sum x'\otimes x''
   545	\xmapsto{\reduced\otimes\mathrm{id},\ \mathrm{id}\otimes\reduced} \cdots
   858	\end{example}
   859	
   860	\begin{remark}[The loop-to-weight ladder; status \stS/\stH]\label{rem:loopladder}
   861	The pattern continues: the two-loop ladder (double box) evaluates to weight-four functions with the
   862	weight-four constant $\zeta(4)$ (and, in the on-shell limit, to combinations reducing via
   863	\Cref{prop:doubleshuffle}); the $\ell$-loop ladder to weight $2\ell$. This is the empirical content of
   864	``transcendental depth $=$ loop order'', and \Cref{prop:termination} is its structural guarantee: each
   865	of these weight-$2\ell$ functions, however it arises, decomposes into a finite tree of iterated single
   866	cuts terminating at weight-one logarithms of kinematic ratios. The correspondence is a theorem only in
   932	\section{The Boundary of the Tame Story}\label{sec:boundary}
   933	%============================================================
   934	
   935	The slogan ``weight $=$ loop order'' has a precise boundary, and intellectual honesty (and the status
   936	discipline) requires naming it.
   937	
   938	\begin{remark}[Where the mixed-Tate picture ends; status \stS\ as mathematics]\label{rem:elliptic}
   939	The multiple polylogarithms of \Cref{def:mpl} are periods of a \emph{mixed Tate} object
   940	(\Cref{prop:periods}). Not every Feynman integral stays inside this world. The simplest failure is the
   941	two-loop sunrise integral with generic masses, whose geometry involves an elliptic curve $E$; the
   942	relevant transcendental functions are \emph{elliptic} polylogarithms, iterated integrals of modular
   943	forms on $E$, and the period matrix contains the elliptic periods $\omega_1,\omega_2$ (and quasi-periods
   944	$\eta_1,\eta_2$) rather than $\QQ$-linear combinations of MZVs. On this locus the weight-graded
   945	polylogarithmic alphabet of \Cref{def:symbol} is no longer sufficient: one must enlarge the alphabet to
   946	the elliptic symbol calculus (Broedel--Duhr--Dulat--Tancredi and successors). The obstruction is
   947	fundamentally a statement about the coalgebra/comodule structure --- an $H^1$ of an elliptic curve
   948	appears as a subquotient and cannot be a comodule element over the mixed Tate Hopf algebra --- and its
   949	full theorem belongs to Rung~IV. Here we record only the phenomenology: ``depth $=$ loop order'' is a
   950	\emph{tame-sector} slogan, exact where the geometry is mixed Tate and requiring a strictly larger
   951	alphabet beyond it.
  1129	\section{Conclusion}\label{sec:concl}
  1130	%============================================================
  1131	
  1132	Rung~II populates the disciplined domain of Rung~I with a graded family of transcendental functions: the
  1133	classical and multiple polylogarithms, the multiple zeta values, and their common analytic form as Chen
  1134	iterated integrals. The grading is physically meaningful --- weight tracks loop order, depth tracks
  1135	nesting --- and the emergent property of this rung is precisely that correspondence, stated honestly as a
  1136	strong heuristic (\stS/\stH) with a precise mathematical core: the reduced coproduct strictly lowers

exec
/usr/local/bin/zsh -lc 'rg -n "Missing character|Font shape|Token not allowed|pdfTeX warning|Package hyperref Warning|Package .* Warning|LaTeX Font Warning|LaTeX Warning" /tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
619:LaTeX Font Info:    Font shape `T1/cmtt/bx/n' in size <10.95> not available
620:(Font)              Font shape `T1/cmtt/m/n' tried instead on input line 992.

codex
One non-fatal font substitution also remains in the log: a bold paragraph heading asks for bold monospace, but Computer Modern’s T1 `cmtt` has no bold shape here. I’ll treat it as a minor formatting issue with a simple heading fix.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/polylogarithms-iterated-propagation.tex | sed -n '986,1000p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
   986	%============================================================
   987	
   988	The claims of this paper that are amenable to computation are certified by an accompanying
   989	\textsc{Haskell} package and stated in a \textsc{Lean}~4 file.
   990	
   991	\paragraph{\textsc{Haskell} (\texttt{src/polylogarithms-iterated-propagation/}).}
   992	The package \texttt{Polylogarithms} provides: (i) numerically stable evaluation of $\Li_2$ and $\Li_n$
   993	by series acceleration and the inversion/reflection formulas; (ii) the Bloch--Wigner function $\Dbw$;
   994	(iii) the shuffle product on words, with a test that \Cref{prop:shuffle} holds on random words; (iv) the
   995	symbol of $\Li_2$ as the tensor $-(1-x)\otimes x$ of \Cref{thm:symbol}; and (v) numerical checks of all
   996	three forms of the five-term relation (\Cref{thm:fiveterm,thm:bw-5term,thm:cr-5term}) on random
   997	arguments, agreeing to better than $10^{-9}$. A \texttt{main} routine prints a labeled verification
   998	report. The code compiles under GHC with no external dependencies beyond \texttt{base}.
   999	
  1000	\paragraph{\textsc{Lean}~4 (\texttt{lean/polylogarithms-iterated-propagation/Polylogarithms.lean}).}

codex
The compiler evidence is enough for the main review. I’m checking whether a LaTeX linter is available for a quick second opinion, but I’ll keep the verdict tied to the actual `latexmk` log.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'which chktex || true
if command -v chktex >/dev/null 2>&1; then chktex -q -n 1 -n 8 -n 24 papers/latex/polylogarithms-iterated-propagation.tex | head -200; fi' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 401ms:
Warning 6 in papers/latex/polylogarithms-iterated-propagation.tex line 76: No italic correction (`\/') found.
{\normalsize\itshape Rung II of a Modular Ladder from Kinematic Domains to Measurement}}  
                                                                                      ^
Warning 38 in papers/latex/polylogarithms-iterated-propagation.tex line 128: You should not use punctuation in front of quotes.
question ``what is this observable made of?'' is then answered not by further computation but by a  
                                          ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 301: You should enclose the previous parenthesis with `{}'.
$\Lcoalg=\Lcoalg(\FF)=\bigoplus_{n\ge1}\Lcoalg(\FF)_n$ is the (Goncharov) Lie coalgebra of primitives,  
                                                  ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 304: Non-breaking space (`~') should have been used.
rather than $\Lcoalg\otimes\Lcoalg$. Rung~II is where the weight grading of \eqref{eq:master5} first  
                                                                           ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 305: Non-breaking space (`~') should have been used.
appears and where the functions realized by $\per$ in \eqref{eq:master2} are constructed.  
                                                     ^
Warning 9 in papers/latex/polylogarithms-iterated-propagation.tex line 318: `]' expected, found `)'.
continued analytically to $\CC\setminus[1,\infty)$. The first two cases are  
                                                ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 331: Non-breaking space (`~') should have been used.
Iterating \eqref{eq:polydiff} down to $\Li_1$ realizes $\Li_n$ as an $n$-fold iterated integral, which  
         ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 384: Non-breaking space (`~') should have been used.
We verify \eqref{eq:li-as-chen} for $n=2$ directly. By definition, with the innermost letter $a_1=1$ and  
         ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 394: Non-breaking space (`~') should have been used.
using $\Li_2(x)=-\int_0^x\log(1-t)\,\mathrm{d}t/t$ from \eqref{eq:polydiff}. This makes the ``iterated  
                                                       ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 402: Non-breaking space (`~') should have been used.
The passage \eqref{eq:li-as-chen} is the bridge between the ``propagation'' picture (each factor  
           ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 421: You should enclose the previous parenthesis with `{}'.
$r$-simplex and an $s$-simplex integral is an integral over $[0,1]^{r+s}$ intersected with the two  
                                                                 ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 422: You should enclose the previous parenthesis with `{}'.
independent orderings; decomposing $[0,1]^{r+s}$ into the $\binom{r+s}{r}$ chambers on which a single  
                                        ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 425: Non-breaking space (`~') should have been used.
exactly one shuffle term \eqref{eq:shuffle}. \end{proof}  
                        ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 425: Interword spacing (`\ ') should perhaps be used.
exactly one shuffle term \eqref{eq:shuffle}. \end{proof}  
                                            ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 436: You should enclose the previous parenthesis with `{}'.
$\Symb(F)\in(\FF^\times\otimes\QQ)^{\otimes n}$ obtained by maximally iterating the reduced coproduct  
                                 ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 461: Non-breaking space (`~') should have been used.
\eqref{eq:polydiff} lowers weight by one; the shuffle product \eqref{eq:shuffle} is weight-additive; the  
^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 461: Non-breaking space (`~') should have been used.
\eqref{eq:polydiff} lowers weight by one; the shuffle product \eqref{eq:shuffle} is weight-additive; the  
                                                             ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 462: Non-breaking space (`~') should have been used.
symbol \eqref{eq:symbol-rec} of a weight-$n$ function is a length-$n$ tensor of weight-one letters. The  
      ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 490: Non-breaking space (`~') should have been used.
iterated integral \eqref{eq:chen} of the closed logarithmic forms $\omega_i=\mathrm{d}t/(t-a_i)$ is  
                 ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 496: Non-breaking space (`~') should have been used.
$\Li_n(x)=-I(0;1,0,\dots,0;x)$ of \eqref{eq:li-as-chen} is a well-defined multivalued analytic function  
                                 ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 515: Non-breaking space (`~') should have been used.
For \eqref{eq:li-as-chen}: the forms $\mathrm{d}t/t$ and $\mathrm{d}t/(t-1)$ are closed on  
   ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 520: You should enclose the previous parenthesis with `{}'.
$\Li_n(x)\mapsto \Li_n(x) - 2\pi i\,\tfrac{(\log x)^{\,n-1}}{(n-1)!}$, while the loop around $x=0$ acts on  
                                                  ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 529: Non-breaking space (`~') should have been used.
period datum \eqref{eq:master6} that a later rung evaluates.  
            ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 559: Interword spacing (`\ ') should perhaps be used.
finite sum) and the depth is bounded by $n-1$. \end{proof}  
                                              ^
Warning 13 in papers/latex/polylogarithms-iterated-propagation.tex line 567: Intersentence spacing (`\@') should perhaps be used.
entire Goncharov Lie coalgebra, with $P_1\cong\FF^\times\otimes\QQ$ --- belongs to Rung~IV; here we need  
                                                                                          ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 587: Non-breaking space (`~') should have been used.
From \eqref{eq:polydiff}, $\mathrm{d}\Li_2(x)=\Li_1(x)\,\mathrm{d}x/x = -\log(1-x)\,\dlog x$. Applying  
    ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 588: Non-breaking space (`~') should have been used.
the symbol recursion \eqref{eq:symbol-rec} with the single term $F_1=\Li_1(x)=-\log(1-x)$ and  
                    ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 593: Non-breaking space (`~') should have been used.
\eqref{eq:dilog-symbol}. Antisymmetrizing the two tensor slots (the map $a\otimes b\mapsto a\wedge b$)  
^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 594: Interword spacing (`\ ') should perhaps be used.
gives $\delta\,\Li_2^{\mathfrak m}(x)= -\log(1-x)\wedge\log(x)=\log(x)\wedge\log(1-x)$. \end{proof}  
                                                                                       ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 596: Non-breaking space (`~') should have been used.
The two tensor slots of \eqref{eq:dilog-symbol} are the two weight-one primitives $1-x$ and $x$;  
                       ^
Warning 13 in papers/latex/polylogarithms-iterated-propagation.tex line 599: Intersentence spacing (`\@') should perhaps be used.
cut''; the full one-loop discontinuity computation belongs to Rung~IV.  
                                                                     ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 608: Non-breaking space (`~') should have been used.
are proved most cleanly at the level of the symbol \eqref{eq:symbol-rec}, which reduces a functional  
                                                  ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 627: Non-breaking space (`~') should have been used.
one convenient point. We do the reflection identity \eqref{eq:reflection} in detail; the others are  
                                                   ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 640: Interword spacing (`\ ') should perhaps be used.
respectively. \end{proof}  
             ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 644: Non-breaking space (`~') should have been used.
\eqref{eq:reflection}--\eqref{eq:inversion} cancel, yielding the clean symmetries  
^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 650: Non-breaking space (`~') should have been used.
Multiple zeta values carry \emph{two} products: the shuffle \eqref{eq:shuffle}, from their  
                                                           ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 663: You should enclose the previous parenthesis with `{}'.
The \emph{stuffle} product splits the double sum $\zeta(2)^2=\big(\sum_m m^{-2}\big)\big(\sum_n  
                                                         ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 667: You should enclose the previous parenthesis with `{}'.
\zeta(2)^2 \;=\; 2\,\zeta(2,2) + \zeta(4).  
       ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 672: You should enclose the previous parenthesis with `{}'.
\zeta(2)^2 \;=\; 2\,\zeta(2,2) + 4\,\zeta(1,3),  
       ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 676: Non-breaking space (`~') should have been used.
\eqref{eq:stuffle22} from \eqref{eq:shuffle22} gives $4\zeta(1,3)=\zeta(4)$; with $\zeta(4)=\pi^4/90$  
^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 676: Non-breaking space (`~') should have been used.
\eqref{eq:stuffle22} from \eqref{eq:shuffle22} gives $4\zeta(1,3)=\zeta(4)$; with $\zeta(4)=\pi^4/90$  
                         ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 677: Non-breaking space (`~') should have been used.
this is \eqref{eq:z31}. \end{proof}  
       ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 677: Interword spacing (`\ ') should perhaps be used.
this is \eqref{eq:z31}. \end{proof}  
                       ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 679: Non-breaking space (`~') should have been used.
Relation \eqref{eq:z31} is the smallest nontrivial member of the family of double-shuffle relations that  
        ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 716: Non-breaking space (`~') should have been used.
Fix $y$ and differentiate both sides of \eqref{eq:rogers-5term} with respect to $x$. Using  
                                       ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 726: Non-breaking space (`~') should have been used.
fixes the constant of integration to zero, proving \eqref{eq:rogers-5term}. \end{proof}  
                                                  ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 726: Interword spacing (`\ ') should perhaps be used.
fixes the constant of integration to zero, proving \eqref{eq:rogers-5term}. \end{proof}  
                                                                           ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 755: Non-breaking space (`~') should have been used.
\eqref{eq:rogers-5term}; taking the imaginary part of the analytic five-term relation and adding the  
^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 756: Non-breaking space (`~') should have been used.
correction terms cancels all elementary contributions, leaving \eqref{eq:bw-5term}. Single-valuedness of  
                                                              ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 759: Interword spacing (`\ ') should perhaps be used.
inversion and reflection formulas for $\Li_2$. \end{proof}  
                                              ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 768: You should enclose the previous parenthesis with `{}'.
\sum_{i=0}^{4}(-1)^i\,\Dbw\big([z_0:\cdots:\widehat{z_i}:\cdots:z_4]\big) \;=\; 0.  
                 ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 775: Non-breaking space (`~') should have been used.
\frac{1-v}{1-uv}$ of \eqref{eq:bw-5term} for appropriate $u=u(z_3,z_4)$, $v=v(z_3,z_4)$, with the signs  
                    ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 776: You should enclose the previous parenthesis with `{}'.
$(-1)^i$ matching the reflection symmetry $\Dbw(z)=-\Dbw(1-z)=-\Dbw(1/z)$. Substituting into  
    ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 777: Non-breaking space (`~') should have been used.
\eqref{eq:bw-5term} yields \eqref{eq:cr-5term}. Conversely, invariance of $\Dbw\circ r$ under the  
^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 777: Non-breaking space (`~') should have been used.
\eqref{eq:bw-5term} yields \eqref{eq:cr-5term}. Conversely, invariance of $\Dbw\circ r$ under the  
                          ^
Warning 12 in papers/latex/polylogarithms-iterated-propagation.tex line 781: Interword spacing (`\ ') should perhaps be used.
consequence of this single relation. \end{proof}  
                                    ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 785: Non-breaking space (`~') should have been used.
five-term relation. The Rogers form \eqref{eq:rogers-5term} is the real-variable statement on $(0,1)$;  
                                   ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 786: Non-breaking space (`~') should have been used.
the Bloch--Wigner form \eqref{eq:bw-5term} is its single-valued, all-argument completion; the  
                      ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 787: Non-breaking space (`~') should have been used.
cross-ratio form \eqref{eq:cr-5term} is its coordinate-free geometric statement on  
                ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 801: Non-breaking space (`~') should have been used.
\item \textbf{Rung~I (status \stS).} The arguments of $\Dbw$ in \eqref{eq:cr-5term} are literally  
                                                               ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 817: You should enclose the previous parenthesis with `{}'.
$\Lcoalg(\FF)_2$. Concretely, using \Cref{thm:symbol}, the cobracket of the generator $\{x\}$ is  
            ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 825: Non-breaking space (`~') should have been used.
is well-defined precisely because $\Dbw$ respects the five-term relation \eqref{eq:bw-5term}. The  
                                                                        ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 847: You should enclose the previous parenthesis with `{}'.
$\lambda=\sqrt{(1-x-y)^2-4xy}$, $\rho=2/(1-x-y+\lambda)$,  
                     ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 856: Non-breaking space (`~') should have been used.
$\Amp=\per(\Ampm)$ of \eqref{eq:master2} made explicit at one loop: the amplitude \emph{is} a period of  
                     ^
Warning 3 in papers/latex/polylogarithms-iterated-propagation.tex line 884: You should enclose the previous parenthesis with `{}'.
+ (1-x)\otimes x\otimes x\big)_{\!\Sh}, \label{eq:symb-shuffle}  
                             ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 886: Non-breaking space (`~') should have been used.
where in \eqref{eq:symb-shuffle} the subscript $\Sh$ denotes the shuffle of the weight-one symbol $x$  
        ^
Warning 2 in papers/latex/polylogarithms-iterated-propagation.tex line 891: Non-breaking space (`~') should have been used.
For \eqref{eq:symb-li3}: from $\mathrm{d}\Li_3(x)=\Li_2(x)\,\dlog x$, the recursion \eqref{eq:symbol-rec}  

codex
I’m at the close-out point. I’ll use the verification-before-completion checklist to make sure the final review only claims what was actually checked.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,260p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/verification-before-completion/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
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
Fresh verification is running now: one complete `latexmk` invocation plus a final log scan for fatal errors, unresolved refs/cites, and remaining warnings.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/polylog-latexcheck papers/latex/polylogarithms-iterated-propagation.tex >/tmp/polylog-latexcheck/final-latexmk.out 2>&1; status=$?; printf '"'latexmk_exit=%s\\n' \""'$status"; rg -n "(''^!|Undefined control sequence|LaTeX Error|Package .* Error|Citation .*undefined|Reference .*undefined|There were undefined references|multiply defined|Overfull|Underfull|Font shape)" /tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log; exit "$status"' in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 1 in 312ms:
zsh:1: read-only variable: status

codex
The verification wrapper used `status`, which is reserved in zsh; I’m rerunning the same check with a neutral variable name.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=/tmp/polylog-latexcheck papers/latex/polylogarithms-iterated-propagation.tex >/tmp/polylog-latexcheck/final-latexmk.out 2>&1; rc=$?; printf '"'latexmk_exit=%s\\n' \""'$rc"; rg -n "(''^!|Undefined control sequence|LaTeX Error|Package .* Error|Citation .*undefined|Reference .*undefined|There were undefined references|multiply defined|Overfull|Underfull|Font shape)" /tmp/polylog-latexcheck/polylogarithms-iterated-propagation.log; exit "$rc"' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 225ms:
latexmk_exit=0
565:Underfull \hbox (badness 1107) in paragraph at lines 264--264
570:Underfull \hbox (badness 1009) in paragraph at lines 265--265
580:Overfull \hbox (5.54102pt too wide) in paragraph at lines 494--499
589:Overfull \hbox (1.47057pt too wide) detected at line 885
594:Underfull \hbox (badness 2671) in paragraph at lines 973--973
599:Underfull \hbox (badness 10000) in paragraph at lines 976--976
604:Underfull \hbox (badness 10000) in paragraph at lines 976--976
609:Underfull \hbox (badness 10000) in paragraph at lines 978--978
614:Overfull \hbox (10.16223pt too wide) in alignment at lines 967--981
619:LaTeX Font Info:    Font shape `T1/cmtt/bx/n' in size <10.95> not available
620:(Font)              Font shape `T1/cmtt/m/n' tried instead on input line 992.

codex
Checked `papers/latex/polylogarithms-iterated-propagation.tex` with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error`; exit code was `0`. No undefined control sequences, missing local packages, math-mode errors, unresolved `\ref`/`\Cref`, or unresolved `\cite` remain after reruns.

Remaining fixes:

1. Lines 96, 166, 189, 466, 534, 864, 949: notation is inconsistent. The paper defines `weight` as tracking loop order and `depth` as nesting/channel count, but repeatedly says “transcendental depth = loop order” or “depth = loop order.” Replace those with “transcendental weight = loop order” / “weight = loop order,” and reserve `depth` for nesting.

2. Lines 494-499: overfull hbox, `5.54pt`, caused by the inline formula `$\Li_n(x)=-I(0;1,0,\dots,0;x)$`. Put the formula in display math and continue the sentence after it.

3. Lines 879-885: overfull hbox, `1.47pt`, and the shuffle expression is visually awkward. Replace the expanded long line with either a displayed shuffle form or combine duplicates:
```tex
\Symb(\log(x)\Li_2(x))
= -x\otimes(1-x)\otimes x - 2(1-x)\otimes x\otimes x.
```

4. Lines 967-981: the topic-specific dictionary table is too wide and also causes underfull boxes at lines 973, 976, and 978. Use narrower total column widths, `@{}` padding suppression, `\small`, and ragged-right `p{}` columns; alternatively switch to a `tabularx`-style table.

5. Lines 264-265: minor underfull boxes in the status table. Use ragged-right paragraph columns or shorten “Strong heuristic representation-dictionary entry” and “Speculative philosophical ontology.”

6. Lines 991 and 1000: paragraph headings containing `\texttt{...}` request bold monospace, producing a font substitution warning at line 992. Wrap paths as `{\normalfont\texttt{...}}` inside the `\paragraph{...}` heading, or load a font package with bold typewriter support.

VERDICT: NEEDS_FIX
hook: Stop
hook: Stop Completed
tokens used
96,983
Checked `papers/latex/polylogarithms-iterated-propagation.tex` with `latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error`; exit code was `0`. No undefined control sequences, missing local packages, math-mode errors, unresolved `\ref`/`\Cref`, or unresolved `\cite` remain after reruns.

Remaining fixes:

1. Lines 96, 166, 189, 466, 534, 864, 949: notation is inconsistent. The paper defines `weight` as tracking loop order and `depth` as nesting/channel count, but repeatedly says “transcendental depth = loop order” or “depth = loop order.” Replace those with “transcendental weight = loop order” / “weight = loop order,” and reserve `depth` for nesting.

2. Lines 494-499: overfull hbox, `5.54pt`, caused by the inline formula `$\Li_n(x)=-I(0;1,0,\dots,0;x)$`. Put the formula in display math and continue the sentence after it.

3. Lines 879-885: overfull hbox, `1.47pt`, and the shuffle expression is visually awkward. Replace the expanded long line with either a displayed shuffle form or combine duplicates:
```tex
\Symb(\log(x)\Li_2(x))
= -x\otimes(1-x)\otimes x - 2(1-x)\otimes x\otimes x.
```

4. Lines 967-981: the topic-specific dictionary table is too wide and also causes underfull boxes at lines 973, 976, and 978. Use narrower total column widths, `@{}` padding suppression, `\small`, and ragged-right `p{}` columns; alternatively switch to a `tabularx`-style table.

5. Lines 264-265: minor underfull boxes in the status table. Use ragged-right paragraph columns or shorten “Strong heuristic representation-dictionary entry” and “Speculative philosophical ontology.”

6. Lines 991 and 1000: paragraph headings containing `\texttt{...}` request bold monospace, producing a font substitution warning at line 992. Wrap paths as `{\normalfont\texttt{...}}` inside the `\paragraph{...}` heading, or load a font package with bold typewriter support.

VERDICT: NEEDS_FIX
