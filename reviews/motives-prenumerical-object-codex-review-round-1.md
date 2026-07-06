---
reviewer: codex (gpt-5.5)
type: formatting
paper: motives-prenumerical-object
round: 1
date: 2026-07-05T23:35:02Z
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
session id: 019f34a2-a730-7f33-b1c9-e35f348937c8
--------
user
Review this arXiv LaTeX paper (piped on stdin; also at papers/latex/motives-prenumerical-object.tex) for LaTeX formatting/compilation issues: undefined control sequences, missing packages, broken \ref/\cref/\cite, math-mode errors, overfull/underfull boxes, inconsistent notation. Give concrete fixes with line numbers. End with exactly one line: 'VERDICT: PASS' or 'VERDICT: NEEDS_FIX'.

<stdin>
\documentclass[12pt]{article}

% ---------- Core math ----------
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{mathtools}
\usepackage{amsthm}

% ---------- Page layout ----------
\usepackage[margin=1in]{geometry}
\emergencystretch=3em % absorb minor overfull boxes from long inline math

% ---------- Graphics / colour / diagrams ----------
\usepackage{graphicx}
\usepackage{xcolor}
\usepackage{tikz}
\usepackage{tikz-cd}
\usetikzlibrary{arrows.meta,positioning}

% ---------- GrokRxiv sidebar: uses the built-in LaTeX kernel shipout hook ----------

% ---------- References (load hyperref then cleveref LAST) ----------
\usepackage{hyperref}
\hypersetup{
  colorlinks=true,
  linkcolor=blue!55!black,
  citecolor=green!45!black,
  urlcolor=blue!60!black,
  bookmarksnumbered=true,
  pdftitle={Motives as the Pre-Numerical Object},
  pdfauthor={Matthew Long}
}
\usepackage{cleveref}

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

% ---------- Operators ----------
\DeclareMathOperator{\Real}{Real}
\DeclareMathOperator{\per}{per}
\DeclareMathOperator{\Mot}{Mot}
\DeclareMathOperator{\comp}{comp}
\DeclareMathOperator{\Ext}{Ext}
\DeclareMathOperator{\Homop}{Hom}
\DeclareMathOperator{\Endop}{End}
\DeclareMathOperator{\wt}{wt}
\DeclareMathOperator{\dep}{dep}
\DeclareMathOperator{\Galois}{Gal}
\DeclareMathOperator{\Autop}{Aut}
\DeclareMathOperator{\Spec}{Spec}
\DeclareMathOperator{\Disc}{Disc}
\DeclareMathOperator{\FE}{FE}
\DeclareMathOperator{\dRham}{dR}
\DeclareMathOperator{\Betti}{B}
\DeclareMathOperator{\rk}{rank}
\DeclareMathOperator{\Li}{Li}
\DeclareMathOperator{\gr}{gr}

% ---------- Shorthands ----------
\newcommand{\bQ}{\mathbb{Q}}
\newcommand{\bZ}{\mathbb{Z}}
\newcommand{\bR}{\mathbb{R}}
\newcommand{\bC}{\mathbb{C}}
\newcommand{\bP}{\mathbb{P}}
\newcommand{\bG}{\mathbb{G}}
\newcommand{\Fx}{F^{\times}}
\newcommand{\kx}{k^{\times}}
\newcommand{\cA}{\mathcal{A}}
\newcommand{\cH}{\mathcal{H}}
\newcommand{\cL}{\mathcal{L}}
\newcommand{\cP}{\mathcal{P}}
\newcommand{\cT}{\mathcal{T}}
\newcommand{\cO}{\mathcal{O}}
\newcommand{\cM}{\mathcal{M}}
\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
\newcommand{\MTMcat}{\mathrm{MTM}}
\newcommand{\MMcat}{\mathrm{MM}}
\newcommand{\MRcat}{\mathrm{MR}}
\newcommand{\DMcat}{\mathrm{DM}}
\newcommand{\Tw}[1]{\bQ(#1)}
\newcommand{\pimot}{\pi_1^{\mathrm{mot}}}
\newcommand{\statusS}{\textbf{\textup{S}}}
\newcommand{\statusH}{\textbf{\textup{H}}}
\newcommand{\statusP}{\textbf{\textup{P}}}
\newcommand{\statusSH}{\textbf{\textup{S/H}}}
\newcommand{\statusHP}{\textbf{\textup{H/P}}}

% ---------- Caution box (base LaTeX only) ----------
\newcommand{\cautionbox}[1]{%
  \par\medskip\noindent
  \begin{center}
  \fbox{\parbox{0.94\linewidth}{\small #1}}
  \end{center}
  \par\medskip}

% ---------- GrokRxiv sidebar hook (built-in kernel hook, first page only) ----------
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
      {GrokRxiv:2026.07.motives-prenumerical-object\quad
       [\,math.AG\,]\quad
       05 Jul 2026};
    \end{tikzpicture}
  \fi
}

% ---------- Title ----------
\title{\bfseries Motives as the Pre-Numerical Object:\\
Betti, de Rham, and Hodge Realizations of Physical Information}

\author{Matthew Long \\
\textit{The YonedaAI Collaboration} \\
\textit{YonedaAI Research Collective} \\
Chicago, IL \\
\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}

\date{05 July 2026}

\begin{document}
\maketitle

\begin{abstract}
A recurring puzzle in the mathematics of scattering amplitudes and Feynman
integrals is that the \emph{same} transcendental constants --- $\pi$, $\zeta(3)$,
logarithms, multiple polylogarithm values --- reappear across physically
unrelated computations. This paper advances a structural explanation from the
theory of motives: those constants are not independent numerical facts but
\emph{periods}, the numerical shadows of a single, deeper, pre-numerical object.
Adopting the governing perspective of a standalone modular library --- that a
Goncharov-style Lie coalgebra is a bookkeeping system for how physical
observables decompose into irreducible informational constituents --- we treat
the motive $\Mot(X)$ of a variety as the invariant object from which every
cohomological reading, and hence every measured number, is \emph{realized}. We
develop the four classical realization functors (Betti, de Rham, Hodge, and
\'etale), the comparison isomorphism relating them, and the interpretation of
periods as its matrix entries. Two rigorous anchors are given: the existence of
a Tannakian category of mixed realizations with functorial Betti/de~Rham/\'etale
images and their comparisons (after Huber), and the unconditional construction
of the category $\MTMcat(k)$ of mixed Tate motives over a number field (after
Levine, Deligne--Goncharov, and Bloch--Kriz). We work the Kummer motive in
detail, exhibiting $\log x$ as the period of a nonsplit extension of $\Tw{0}$ by
$\Tw{1}$ classified by $\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})\cong \Fx\otimes\bQ$,
and we identify multiple polylogarithms as periods of the motivic fundamental
group $\pimot(\bP^1\setminus\{0,1,\infty\})$. Throughout we apply a verbatim
mathematics-to-physics dictionary and a three-tier epistemic status system
(Standard / Heuristic / Philosophical), so that the rigorous mathematical
content is never conflated with its proposed physical reading. The emergent
property named by this rung of the ladder is precisely \emph{the pre-numerical
object behind measurement}: the recognition that a measured amplitude is
$\per(\Am)$, the period of a motivic object $\Am$, and that the object --- not
the number --- is the primary carrier of physical information.
\end{abstract}

\tableofcontents

\section{Introduction}
\label{sec:intro}

\subsection{The recurrence puzzle}

Perturbative quantum field theory produces numbers. A Feynman integral, once
regularized and renormalized, evaluates to a definite real (or complex)
constant; a scattering amplitude at a fixed kinematic point is likewise a
number. What is striking --- and what motivates this paper --- is that the
numbers are not arbitrary. Across computations with no obvious common structure,
the same constants recur: powers of $\pi$, the Riemann zeta values $\zeta(3)$,
$\zeta(5)$, $\ldots$, ordinary logarithms of kinematic ratios, and the values of
classical and multiple polylogarithms. The constants form a small, structured,
arithmetically special set. Why should this be so?

The thesis of this paper is that the recurrence is not a coincidence of
computation but a shadow of geometry. The transcendental constants of
perturbative physics are \emph{periods}: numbers obtained by integrating an
algebraic differential form over a cycle in an algebraic variety. And periods,
in turn, are the numerical realizations of a single pre-numerical object attached
to that variety --- its \emph{motive}. Two computations produce the same
constant because they are pairing (possibly different) forms and cycles that
descend from the same underlying motivic structure. The number is a projection;
the motive is what is projected.

\subsection{The governing perspective}

This paper is the third rung of a modular research library whose organizing
sentence is:

\begin{quote}
A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a
\emph{bookkeeping system} for how physical quantities break apart into
irreducible informational constituents.
\end{quote}

A physical observable is treated as the numerical realization of a deeper,
structured, pre-numerical object, and the question ``what is this observable made
of?'' is to be answered not by further computation but by a coalgebraic
decomposition law. The full library builds this apparatus rung by rung. Rung~I
supplies the disciplined \emph{domain} of observable values --- fields,
multiplicative groups, cross-ratios, moduli of marked points. Rung~II supplies
the \emph{functions} on that domain: classical and multiple polylogarithms,
Chen's iterated integrals, and the weight/depth grading that tracks loop order.
The present Rung~III supplies the \emph{object} whose numerical shadows those
functions' special values are. Rung~IV (the core) supplies the
\emph{decomposition law} --- the Hopf-algebraic coproduct and the Goncharov Lie
coalgebra's cobracket. Rung~V supplies the \emph{evaluation} --- the regulator
and period pairing that turn the object back into a measurable number. A
synthesis rung recomposes the ladder and identifies measurement as its closure.

This is a \emph{modular} framework, not a unified one. Each rung is a standalone,
defensible development; each composes with its neighbour to add one emergent
structural property the level below cannot express. The emergent property of the
present rung is stated plainly in its title: the motive is the pre-numerical
object behind measurement.

\subsection{What this paper contributes}

We do not claim new theorems of pure motive theory. Our contribution is
threefold and expository-structural in character.

\begin{enumerate}
\item We assemble, in a single self-contained treatment aimed at a
mathematically literate physics readership, the realization picture of motives:
the four classical realization functors, the comparison isomorphism, and the
period interpretation, anchored to two genuine existence theorems
(\Cref{thm:huber,thm:mtm}).
\item We work the two load-bearing examples of the whole library from the
motivic side: the Kummer motive, whose period is $\log x$ and which is classified
by $\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})\cong \Fx\otimes\bQ$
(\Cref{ex:kummer}), and the motivic fundamental group of the thrice-punctured
line, whose periods are the multiple polylogarithms (\Cref{ex:pi1mot}).
\item We articulate --- with explicit epistemic status labels throughout --- the
proposed physical semantics of these objects, being scrupulous never to conflate
the ``functional-essence'' reading of a motive (our heuristic) with
Grothendieck's actual definition (standard mathematics). This discipline is the
subject of \Cref{sec:dictionary,sec:status}.
\end{enumerate}

\subsection{Outline}

\Cref{sec:dictionary} reproduces the verbatim mathematics-to-physics dictionary.
\Cref{sec:status} sets out the Standard/Heuristic/Philosophical status system and
its composition rule. \Cref{sec:master} fixes the master formulas and notation
shared across the library. \Cref{sec:framework} develops motives, Tannakian
categories, and the realization functors, and states the boxed caution on the
functional-essence reading. \Cref{sec:realization} defines the realization chain
and the period interpretation of the comparison isomorphism. \Cref{sec:results}
states and proves (or cites with proof sketch) the core results, including the
two worked examples. \Cref{sec:prenumerical} draws out the emergent property ---
the pre-numerical object behind measurement --- and its physical reading.
\Cref{sec:nontate} records the Non-Tate boundary of the tame story.
\Cref{sec:ladder} places the rung in the ladder. \Cref{sec:discussion} discusses
limitations and tabulates the status statistics of the paper.
\Cref{sec:conclusion} concludes.

\section{The Mathematics \texorpdfstring{$\to$}{->} Physics Dictionary}
\label{sec:dictionary}

Every paper of this library opens with the same translation table, reproduced
verbatim. It is the seed dictionary from which the topic-specific refinements
(\Cref{sec:framework,sec:results}) descend; the refinements extend it, they do
not replace it.

\begin{center}
\renewcommand{\arraystretch}{1.25}
\begin{tabular}{p{0.42\linewidth} p{0.5\linewidth}}
\hline
\textbf{Mathematics} & \textbf{Physical representation} \\
\hline
Field $F$ & Kinematic/coordinate domain of possible values \\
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
\end{center}

\noindent Central slogans that recur across all papers of the library:
\begin{quote}
\begin{tabular}{@{}p{0.92\linewidth}@{}}
$\mathrm{observable} = \mathrm{realization}(\mathrm{motivic\ information})$ \\
$\mathrm{coalgebra} = \mathrm{grammar\ of\ physical\ decomposition}$ \\
Physics observes numerical shadows of deeper motivic structures. \\
Physical reality is the realization layer of structured mathematical information.
\end{tabular}
\end{quote}

\section{The Epistemic Status System (S / H / P)}
\label{sec:status}

Because this library proposes a semantic bridge between rigorous mathematics and
physical interpretation, it is essential to mark, at every step, how load-bearing
each claim is. We tag every dictionary entry and every mathematical statement
with one of three status labels. The labels are part of the formalism, not
decoration.

\begin{center}
\renewcommand{\arraystretch}{1.3}
\begin{tabular}{c p{0.44\linewidth} p{0.4\linewidth}}
\hline
\textbf{Label} & \textbf{Meaning} & \textbf{Canonical example} \\
\hline
\statusS & Standard use in mathematics or mathematical physics & The comparison
isomorphism between de Rham and Betti cohomology \\
\statusH & Strong heuristic representation-dictionary entry & Motive as
``functional essence''; period as ``measured number'' \\
\statusP & Speculative philosophical ontology & Physical reality as
motivic-categorical realization \\
\hline
\end{tabular}
\end{center}

Composite labels \statusSH{} and \statusHP{} occur where an entry is standard as
pure mathematics but heuristic or speculative in its \emph{physical} reading. We
preserve composite labels wherever they occur.

\begin{remark}[Status monotonicity]
\label{rem:monotone}
If two representation entries or theorems compose, the status of the composite is
the minimum under the order $\statusS < \statusH < \statusP$: a chain of
translations is only as reliable as its weakest link. A \statusP-labeled step
cannot be upgraded to \statusS{} merely by composing it with otherwise-rigorous
results. This rule is applied when we tabulate the paper's status statistics in
\Cref{sec:discussion}.
\end{remark}

\section{Master Formulas and Notation}
\label{sec:master}

The following notation is fixed across the entire library and used without
further comment.

\begin{align}
\mathrm{observable} &= \Real(\text{abstract structure})
   && \text{compressed master slogan}\label{eq:master1}\\
\cA &= \per(\Am)
   && \text{amplitude} = \text{period of motivic amplitude object}\label{eq:master2}\\
\Delta(\Am) &= \textstyle\sum_i \Am_{i,1}\otimes \Am_{i,2}
   && \text{coproduct / full hierarchical decomposition}\label{eq:master3}\\
\delta &: \cL \to \bigwedge\nolimits^2\cL
   && \text{cobracket / primitive antisymmetric split}\label{eq:master4}\\
\per(\Pi) &= \textstyle\int_\Gamma \omega,\quad \Pi=(X,D,\omega,\Gamma)
   && \text{period pairing: form paired with cycle}\label{eq:master5}
\end{align}

Reading guide, fixed for the whole project:
\begin{itemize}
\item $F$ is a field --- typically a number field, or a field of kinematic
invariants and rational functions of momenta; $\Fx$ its multiplicative group.
\item $X$ is a variety, $D\subset X$ a boundary divisor, $\omega$ an algebraic
differential form on $X\setminus D$, and $\Gamma$ a relative homology cycle of
complementary dimension.
\item $\Am$ is a \emph{motivic amplitude object}: a pre-numerical element of a
Hopf algebra $\cH$ of motivic periods; $\per$ is the period map sending it to the
physical number $\cA$.
\item $\cL=\bigoplus_{n\ge1}\cL_n$ is the (Goncharov) Lie coalgebra of
primitives, graded by weight $n$; its construction and cobracket $\delta$ belong
to Rung~IV and are used here only as forward pointers.
\item $\Tw{n}$ denotes the $n$-th Tate twist, the pure motive with de Rham
realization $\bC$, Betti realization $(2\pi i)^n\bQ$, and period $(2\pi i)^n$.
\end{itemize}

The present rung is responsible for the object $\Am$ appearing in
\eqref{eq:master2}: for explaining what kind of thing a ``motivic amplitude
object'' is, why the specific numbers of Rung~II are its periods, and in what
precise sense it is prior to the number $\cA$.

\section{Mathematical Framework: Motives and Their Realizations}
\label{sec:framework}

\subsection{Grothendieck's motives, informally}

Grothendieck introduced motives to explain a structural regularity of algebraic
geometry: the various cohomology theories of a smooth projective variety
$X$ --- singular (Betti) cohomology of $X(\bC)$, algebraic de Rham cohomology,
$\ell$-adic \'etale cohomology for each prime $\ell$, crystalline cohomology in
positive characteristic --- are not independent. They share Betti numbers, they
carry compatible cup products, they satisfy the same formal properties (a
\emph{Weil cohomology theory}). Grothendieck's proposal was that each is a
different \emph{realization} of one universal object, the motive $\Mot(X)$, which
sits above them all and through which every reasonable cohomology theory factors.

\begin{definition}[Motive, informal; status \statusS]
\label{def:motive}
Grothendieck introduced \emph{pure} (Chow) motives for smooth projective
varieties as the universal cohomological invariant through which every Weil
cohomology theory factors. The abelian category $\MMcat(k)$ of \emph{mixed}
motives over a base field $k\subset\bC$ of characteristic zero --- accommodating
arbitrary varieties and carrying a functorial weight filtration --- was
conjectured and developed later by Beilinson, Deligne, and others. We write
$\Mot(X)$ for the motive of $X$ in this extended sense; it is designed so that
every reasonable cohomology theory factors through a realization functor out of
$\MMcat(k)$.
\end{definition}

We emphasize at the outset the exact mathematical content of the word ``motive,''
because the physical reading we will attach to it (\Cref{def:fe}) is easy to
misconstrue.

\cautionbox{%
\textbf{Caution (to be kept in mind throughout).} \emph{Mathematically}, a motive
is \textbf{not} ``the functions of'' an object, and it is not the ring of
functions $\cO(X)$ or any of its variants. A motive is a universal object
unifying the different cohomology theories of $X$; it is the source of $X$'s
cohomological realizations, not its algebra of functions. The reading ``functional
essence'' introduced in \Cref{def:fe} below is a \emph{proposed semantic layer}
of this project (status \statusH), adopted to align motives with the pipeline
slogan $\mathrm{observable}=\Real(\text{abstract structure})$. This distinction is
the origin of the entire S/H/P status discipline and must never be conflated with
Grothendieck's standard mathematical definition.}

\subsection{Tannakian categories and Tate twists}

The realization picture is cleanest in the Tannakian framework.

\begin{definition}[Tannakian category; status \statusS]
\label{def:tannakian}
A neutral Tannakian category over $\bQ$ is a $\bQ$-linear abelian rigid tensor
category $\cT$ with a fibre functor $\omega:\cT\to\mathrm{Vec}_\bQ$ (an exact,
faithful tensor functor to finite-dimensional $\bQ$-vector spaces). Tannakian
duality then gives a pro-algebraic group $G=\Autop^\otimes(\omega)$, the
\emph{Tannaka group}, such that $\cT$ is equivalent to the category of
finite-dimensional $\bQ$-representations of $G$.
\end{definition}

For motives, the relevant categories are $\MMcat(k)$ (mixed motives over $k$) and
its subcategory $\MTMcat(k)$ of \emph{mixed Tate} motives, built from the Tate
twists $\Tw{n}$ by iterated extension.

\begin{definition}[Tate twist; status \statusS]
\label{def:tate}
The Tate motive $\Tw{1}$ is the dual of $H^2(\bP^1)$ (equivalently $H_2(\bP^1)$);
it is pure of \emph{motivic weight} $-2$ and Hodge type $(-1,-1)$, with
one-dimensional de Rham and Betti realizations. Its $n$-th tensor power is
$\Tw{n}$, of motivic weight $-2n$ and with period $(2\pi i)^n$. A mixed Tate
motive is an object of $\MMcat(k)$ all of whose subquotients are isomorphic to
Tate twists; $\MTMcat(k)$ is the full subcategory they generate. The simple
objects of $\MTMcat(k)$ are exactly the $\Tw{n}$, $n\in\bZ$.
\end{definition}

\begin{remark}[Two gradings, do not conflate; status \statusS]
\label{rem:twoweights}
Two distinct gradings appear in this library and must be kept apart. The
\emph{motivic (Hodge) weight} of $\Tw{n}$ is $-2n$, as just defined. The
\emph{transcendental weight} used pervasively in Rungs~II and IV is the positive
grading with $\log$ in weight $1$, $\Li_2$ in weight $2$, and in general
$\Li_n$ in weight $n$; it tracks loop order and functional complexity. When we
speak of ``weight-one primitives $\Fx\otimes\bQ$'' we mean the transcendental
grading; when we assign a motive a negative weight we mean the motivic grading.
\end{remark}

\subsection{The four realization functors}

\begin{definition}[Realization functor; status \statusS]
\label{def:real}
A realization is an exact $\otimes$-functor $\Real_\alpha:\MMcat(k)\to\cT_\alpha$
to a Tannakian target category $\cT_\alpha$. The four classical realizations are:
\begin{itemize}
\item \emph{Betti}, $\Real_{\Betti}$: singular cohomology $H^\bullet(X(\bC),\bQ)$
of the complex points, valued in $\bQ$-vector spaces equipped with a weight and
(via comparison) a Hodge filtration --- the \emph{topological/path/cycle} side.
\item \emph{de Rham}, $\Real_{\dRham}$: algebraic de Rham cohomology
$H^\bullet_{\dRham}(X/k)$, valued in filtered $k$-vector spaces --- the
\emph{analytic/form/integrand} side.
\item \emph{Hodge}, $\Real_{\mathrm{Hdg}}$: the mixed Hodge structure on
$H^\bullet(X(\bC))$, valued in the Tannakian category of mixed Hodge structures.
\item \emph{\'Etale}, $\Real_{\text{\'et},\ell}$: $\ell$-adic cohomology
$H^\bullet_{\text{\'et}}(X_{\bar k},\bQ_\ell)$ with its $\Galois(\bar
k/k)$-action, valued in $\ell$-adic Galois representations --- the
\emph{arithmetic/discrete} side.
\end{itemize}
\end{definition}

\begin{definition}[Comparison isomorphism; status \statusS]
\label{def:comp}
For a smooth variety $X$ over $k\subset\bC$, the Betti and de Rham realizations of
$\Mot(X)$ become isomorphic after extension of scalars to $\bC$:
\begin{equation}
\comp:\ \Real_{\dRham}(M)\otimes_k\bC \ \xrightarrow{\ \sim\ }\
\Real_{\Betti}(M)\otimes_\bQ\bC ,
\label{eq:comp}
\end{equation}
natural in the motive $M$ and compatible with tensor products and the weight and
Hodge filtrations. Concretely, $\comp$ is the integration pairing: a de Rham
class (an algebraic form) is paired against a Betti class (a topological cycle)
by integration.
\end{definition}

\begin{definition}[Period; status \statusS]
\label{def:period}
Fix a $k$-rational basis of $\Real_{\dRham}(M)$ and a $\bQ$-rational basis of
$\Real_{\Betti}(M)$. The matrix of the comparison isomorphism \eqref{eq:comp} in
these bases is the \emph{period matrix} of $M$; its entries are the
\emph{periods} of $M$. Each entry is a number of the form $\int_\Gamma\omega$ for
$\omega$ a de Rham basis form and $\Gamma$ a Betti basis cycle.
\end{definition}

Periods are, by \Cref{def:period}, exactly the numerical content of the
comparison isomorphism. The Kontsevich--Zagier period ring $\cP$
\cite{KontsevichZagier2001} is the $\bQ$-algebra generated by all such numbers as
$M$ ranges over motives of varieties over $\overline{\bQ}$; it contains
$\overline{\bQ}$, $\log 2$, $\pi$, $\zeta(3)$, and the amplitude constants of
perturbative QFT.

\section{The Realization Chain and the Period Interpretation}
\label{sec:realization}

\subsection{The functional-essence reading}

We now attach the physical semantics. It is a proposed reading, status \statusH,
and \Cref{def:motive}'s caution box governs it.

\begin{definition}[Functional-essence interpretation; status \statusH]
\label{def:fe}
Write $\FE(X):=\Mot(X)$, read as ``the invariant, pre-numerical structure from
which the various functional readings, cohomological realizations, periods, and
numerical shadows of $X$ are realized.'' Under this reading the motive is the
\emph{object} of physical information, and each realization functor is a
particular \emph{channel} through which that information is presented for
calculation or measurement.
\end{definition}

\begin{definition}[Realization chain; status \statusS{} as mathematics,
\statusH{} in its physical reading]
\label{def:chain}
The realization chain is the composite
\begin{equation}
X \ \xmapsto{\ \Mot\ }\ \Mot(X) \ \xmapsto{\ \Real_\alpha\ }\
\Real_\alpha(\Mot(X)) \ \xmapsto{\ \per\ }\ \text{physical observable}.
\label{eq:chain}
\end{equation}
Mathematically each arrow is a functor or a pairing; physically (status
\statusH), the chain reads as ``geometry $\to$ pre-numerical object $\to$
channel-specific presentation $\to$ measured number.''
\end{definition}

The commuting square that makes ``two calculations, one number'' precise is:
\[
\begin{tikzcd}[column sep=large, row sep=large]
\Real_{\dRham}(M)\otimes_k\bC \arrow[r, "\comp", "\sim"'] \arrow[d, "\text{choose } \omega"']
  & \Real_{\Betti}(M)\otimes_\bQ\bC \arrow[d, "\text{choose } \Gamma"] \\
\text{form side} \arrow[r, "\int_\Gamma\,\cdot\,"'] & \text{number } \per(\Pi)\in\bC
\end{tikzcd}
\]
Reading the square: whether one starts from the analytic (de Rham) side by
choosing a form $\omega$, or from the topological (Betti) side by choosing a
cycle $\Gamma$, the pairing $\int_\Gamma\omega$ produces the \emph{same} complex
number. This is the motivic content of the physical statement that two different
computational routes to an amplitude must agree.

\subsection{The sculpture and its shadows}

A useful and honest picture: the motive is a sculpture, and the realizations are
its shadows cast on different walls. The Betti shadow records how cycles wind; the
de Rham shadow records how forms integrate; the \'etale shadow records how Galois
acts. The shadows look different, but they are functorial images of one object,
not merely analogous descriptions --- this is exactly what \Cref{thm:huber} below
makes rigorous. The period is the measurement that reconciles two of the shadows:
it is the entry of the dictionary $\comp$ translating de Rham coordinates into
Betti coordinates.

\begin{center}
\begin{tikzcd}[column sep=2.2em, row sep=1.6em]
& \Mot(X) \arrow[dl, "\Real_{\Betti}"'] \arrow[d, "\Real_{\dRham}"]
  \arrow[dr, "\Real_{\text{\'et}}"] & \\
\text{cycles/paths} & \text{forms/integrands} & \text{Galois data} \\
& \per(\Pi)=\int_\Gamma\omega \arrow[u, dashed] & \\
\end{tikzcd}
\end{center}

\section{Core Results}
\label{sec:results}

We now state the two structural existence theorems that license the whole
picture, and then work the two examples that anchor the library.

\subsection{Existence of comparison realizations}

\begin{theorem}[Existence of mixed realizations; status \statusS, after Huber]
\label{thm:huber}
There is a Tannakian category $\MRcat(k)$ of mixed realizations and a functor
\[
\Real:\ \DMcat_{\mathrm{gm}}(k)\ \longrightarrow\ D^b(\MRcat(k))
\]
from Voevodsky's triangulated category of geometric motives, inducing on
cohomology the classical Betti, de Rham, and $\ell$-adic \'etale realizations
together with their comparison isomorphisms.
\end{theorem}

\begin{proof}[Discussion and reference]
This is the content of Huber's construction of the realization functor for
Voevodsky's motives \cite{Huber2000}, with its published corrigendum; see also
Andr\'e's monograph \cite{Andre2004} for the surrounding theory of motives and
periods. The theorem is what upgrades the informal ``sculpture and shadows''
picture of \Cref{sec:realization} to a mathematical fact: the shadows
(Betti/de~Rham/\'etale) are honestly \emph{functorial} images of one object in a
triangulated category of motives, and the comparison isomorphisms between them
are morphisms in $\MRcat(k)$, not merely numerical coincidences. We do not
reproduce the construction; the point for this paper is that the object at the
top of \eqref{eq:chain} exists and its realizations are functorial.
\end{proof}

\subsection{Unconditional mixed Tate motives}

\begin{theorem}[Unconditional $\MTMcat$ over number fields; status \statusS,
after Levine, Deligne--Goncharov, Bloch--Kriz]
\label{thm:mtm}
Let $k$ be a number field, or the ring $\cO_{k,S}$ of $S$-integers for a finite
set of places $S$. Then the category $\MTMcat(k)$ of mixed Tate motives
unramified outside $S$ is a neutral Tannakian category, unconditionally
constructed --- independent of the standard (still open) conjectures on general
motives --- via an explicit differential graded algebra model built from
Bloch's higher Chow groups (the Bloch--Kriz construction). For $k=\bQ$
(unramified over $\bZ$) this category is generated by the motivic fundamental
group of $\bP^1\setminus\{0,1,\infty\}$, whose periods are the multiple zeta
values (Brown); a general number field $k$ requires the cyclotomic variants of
that fundamental group (punctures at roots of unity) or, equivalently, the full
higher-Chow DGA. Its Tannaka group is an extension
\[
1\ \to\ U\ \to\ G_{\MTMcat(k)}\ \to\ \bG_m\ \to\ 1,
\]
where $\bG_m$ acts by the weight grading and $U$ is pro-unipotent with graded Lie
algebra free on generators dual to $\Ext^1_{\MTMcat(k)}(\Tw{0},\Tw{n})$.
\end{theorem}

\begin{proof}[Discussion and reference]
The construction is due to Bloch--Kriz \cite{BlochKriz1994}, with the Tannakian
and fundamental-group formulation developed by Deligne--Goncharov
\cite{DeligneGoncharov2005} and Levine; Brown's work over $\bZ$
\cite{Brown2012ann} is the arithmetic capstone. The extension structure of
$G_{\MTMcat(k)}$ is what makes Rung~IV's Goncharov Lie coalgebra --- built as the
graded dual of the Lie algebra of the pro-unipotent radical $U$ --- an
actually-constructed object rather than a conjectural one. The freeness of the
graded Lie algebra of $U$, which underlies Rung~IV's structural theorem, is a
consequence of Borel's computation of the ranks of
$\Ext^1_{\MTMcat(k)}(\Tw{0},\Tw{n})\cong K_{2n-1}(k)\otimes\bQ$ (dimensions
governed by Borel's regulator, the subject of Rung~V). We take the theorem as a
citable input.
\end{proof}

\begin{remark}[Why unconditionality matters here; status \statusH]
For a physics-facing reader the significance of \Cref{thm:mtm} is that the
pre-numerical object we are invoking is not vaporware. One does not need to
assume the standard conjectures to have a well-defined Tannakian category housing
the motivic lifts of multiple polylogarithms and multiple zeta values. The
``object behind the number'' is, in the mixed Tate world relevant to most known
amplitude computations, an object one can actually construct and compute with.
\end{remark}

\subsection{The Kummer motive: \texorpdfstring{$\log x$}{log x} as a period}

We now work in full the smallest nontrivial example, which is also one of the
three load-bearing worked examples threaded through the whole library.

\begin{example}[Kummer motive; status \statusS]
\label{ex:kummer}
Let $X=\bG_m=\bP^1\setminus\{0,\infty\}$ over a field $k\subset\bC$ and fix
$x\in\kx$. Consider the relative \emph{homology} motive
\[
M \ :=\ H_1\big(\bG_m,\ \{1,x\}\big),
\]
the motive of $\bG_m$ relative to the two points $1$ and $x$. (We take homology
rather than cohomology precisely so that the period pairing below evaluates a de
Rham \emph{cohomology} class on a Betti \emph{homology} cycle, and so that the
weight filtration comes out as $-2,0$ in the normalization of \Cref{def:tate}.)
We compute its period.

\emph{De Rham side.} The period pairing evaluates algebraic de Rham cohomology
classes on the Betti homology of the pair. $H^1_{\dRham}(\bG_m)$ is
one-dimensional, spanned by the logarithmic form $\tfrac{dt}{t}$; the relative
pair adds the weight-$0$ unit class $e_0$ dual to the $0$-cycle $\{1,x\}$. A
convenient dual pairing basis is thus indexed by $\{\,[\tfrac{dt}{t}],\ e_0\,\}$.

\emph{Betti side.} $H_1$ of the pair is spanned by the class of a path $\gamma$
from $1$ to $x$ in $\bC^\times$, together with the class of the small loop around
$0$. A basis of $\Real_{\Betti}(M)$ is $\{\,[\gamma],\ [\text{loop}]\,\}$.

\emph{The period.} Pairing the form $\tfrac{dt}{t}$ with the path $\gamma$ gives
\begin{equation}
\per(M)\ =\ \int_{\gamma}\frac{dt}{t}\ =\ \log x .
\label{eq:logperiod}
\end{equation}
The loop around $0$ pairs with $\tfrac{dt}{t}$ to give $2\pi i$, the period of the
Tate twist $\Tw{1}$ sitting inside $M$. Thus the period matrix of $M$ is, in the
chosen bases,
\[
\begin{pmatrix} 1 & 0 \\ \log x & 2\pi i \end{pmatrix},
\]
whose upper-left $1$ records the motivic-weight-$0$ part $\Tw{0}$, whose
lower-right $2\pi i$ records the motivic-weight-$(-2)$ part $\Tw{1}$, and whose
off-diagonal entry $\log x$ records the nontrivial \emph{extension} gluing them.
\end{example}

\begin{proposition}[The Kummer motive is a classified extension; status \statusS]
\label{prop:ext}
Throughout this subsection the base field is $k=F$, i.e.\ Rung~I's kinematic
domain regarded as a number field. The motive $M=H_1(\bG_m,\{1,x\})$ of
\Cref{ex:kummer} is a nonsplit extension
\[
0\ \to\ \Tw{1}\ \to\ M\ \to\ \Tw{0}\ \to\ 0,
\]
and the assignment $x\mapsto[M]$ induces a canonical isomorphism of abelian
groups
\begin{equation}
\Ext^1_{\MTMcat(F)}\!\big(\Tw{0},\Tw{1}\big)\ \cong\ \Fx\otimes\bQ ,
\label{eq:extF}
\end{equation}
under which the class attached to $x\in\Fx$ has period $\log x$. The extension is
split if and only if $x$ is a root of unity (so $\log x\in 2\pi i\,\bQ$, i.e.\
zero in $\Fx\otimes\bQ$).
\end{proposition}

\begin{proof}
Weight considerations force any extension of $\Tw{0}$ by $\Tw{1}$ in
$\MTMcat(F)$ to be a Kummer motive of the above shape; the weight filtration has
$\gr^W_0 M=\Tw{0}$ and $\gr^W_{-2}M=\Tw{1}$ (with the normalization of
\Cref{def:tate}). The extension class is precisely the obstruction to a motivic
splitting, and Yoneda's description of $\Ext^1$ as isomorphism classes of such
extensions gives a homomorphism $\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})\to$ (Kummer
motives). That this is an isomorphism onto $\Fx\otimes\bQ$ is the motivic
incarnation of Kummer theory: $H^1$ of $\bG_m$ with its Galois/Hodge structure
computes $\Fx\otimes\bQ$, and multiplicativity $\log(xy)=\log x+\log y$ matches
the group law on extensions (Baer sum). Splitting exactly when $\log x\in
2\pi i\,\bQ$ is the statement that $x$ is a root of unity. See
\cite{DeligneGoncharov2005,Andre2004}. \end{proof}

\begin{remark}[The ground floor of the hierarchy; status \statusH]
\label{rem:groundfloor}
Equation \eqref{eq:extF} is the precise sense in which Rung~I's raw ratios $\Fx$
are not merely ``inputs'' to the later machinery but are \emph{literally} the
irreducible weight-one building blocks --- the primitives --- of the entire
coalgebraic edifice that Rung~IV erects. As pure mathematics \eqref{eq:extF} is
status \statusS; the physical reading ``the domain of observable ratios is the
ground floor of the whole informational hierarchy'' is status \statusH. In the
functional-essence language (\Cref{def:fe}), $\log x$ is a numerical shadow of the
Kummer motive, and the Kummer motive is the pre-numerical source common to every
way of presenting $\log x$.
\end{remark}

\subsection{The motivic fundamental group: multiple polylogarithms as periods}

\begin{example}[Periods of $\pimot(\bP^1\setminus\{0,1,\infty\})$; status
\statusS]
\label{ex:pi1mot}
The single-variable multiple polylogarithms
\[
\Li_{n_1,\dots,n_d}(x)
 \ =\ \sum_{0<k_1<\cdots<k_d} \frac{x^{k_d}}
      {k_1^{n_1}\cdots k_d^{n_d}}
\]
of Rung~II are periods of the motivic fundamental group
$\pimot(\bP^1\setminus\{0,1,\infty\})$ \cite{Goncharov2001}. (More precisely,
since the iterated integration runs from $0$ to a variable endpoint $x$, these
are periods of the motivic fundamental \emph{groupoid} with a tangential
basepoint at $0$; the fundamental group is recovered as the automorphisms of a
single fibre, and the mixed Hodge structure on this object is due to Hain
\cite{Hain1987}.) Concretely, the pro-unipotent de Rham
fundamental group of the thrice-punctured line has coordinate ring the shuffle
algebra on two generators $\{\omega_0,\omega_1\}$ with $\omega_0=\tfrac{dt}{t}$,
$\omega_1=\tfrac{dt}{1-t}$; iterated integration of words in $\omega_0,\omega_1$
along the straight path from $0$ to $x$ produces exactly these single-variable
multiple polylogarithms (hyperlogarithms), and the comparison with the Betti
fundamental group realizes them as periods. The multiple zeta values arise as
their regularized values at $x=1$. The fully multivariable multiple
polylogarithms $\Li_{n_1,\dots,n_d}(x_1,\dots,x_d)$ are not periods of the
thrice-punctured line alone: they require the motivic fundamental groups of
configuration spaces $\cM_{0,n}$ (equivalently, of $\bP^1$ with additional
punctures), a larger but structurally parallel object. In all cases the motivic
lifts $\Li^{\mathfrak m}_{n_1,\dots,n_d}$ generate the mixed Tate part of the
Hopf algebra $\cH$ on which Rung~IV's coproduct acts.
\end{example}

\begin{proposition}[Weight-one periods are logarithms; status \statusS]
\label{prop:weightone}
The weight-one part of the mixed Tate story reduces to \Cref{ex:kummer}:
the only weight-one framed mixed Tate motives over $F$ are the Kummer motives,
their periods are the logarithms $\log x$ for $x\in\Fx$, and
$\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})\cong\Fx\otimes\bQ$ by \Cref{prop:ext}.
Consequently the weight-one primitives of the library's coalgebra are canonically
$\Fx\otimes\bQ$, a fact that Rung~IV promotes to the base case of its structural
induction.
\end{proposition}

\begin{proof}
Weight one cannot split as a sum of two positive weights, so a weight-one framed
mixed Tate motive is an extension of $\Tw{0}$ by $\Tw{1}$ up to twist; these are
exactly the Kummer motives of \Cref{prop:ext}, with periods $\log x$. The
identification of primitives with $\Fx\otimes\bQ$ is then \eqref{eq:extF}.
\end{proof}

\begin{example}[The dilogarithm motive; status \statusS]
\label{ex:dilog}
The classical dilogarithm $\Li_2(x)=\sum_{k\ge1}x^k/k^2$
\cite{Zagier2007} is the weight-two period attached to a framed mixed Tate
motive $\Li_2^{\mathfrak m}(x)$ whose period matrix, in a suitable basis, takes
the block form
\[
\begin{pmatrix}
1 & 0 & 0 \\
-\log(1-x) & 2\pi i & 0 \\
\Li_2(x) & 2\pi i\log x & (2\pi i)^2
\end{pmatrix},
\]
a unipotent lower-triangular matrix with $1,2\pi i,(2\pi i)^2$ on the diagonal
recording the Tate twists $\Tw{0},\Tw{1},\Tw{2}$ (of motivic weights $0,-2,-4$)
and the entries $\log(1-x)$, $\log x$, $\Li_2(x)$ recording the successive
extensions. The presence of $\log(1-x)$ and $\log x$ in
the first column is the motivic origin of the branch loci $x=1$ and $x=0$ of the
dilogarithm; that these two weight-one logarithms are the ``constituents'' of
$\Li_2$ is exactly what Rung~IV's cobracket $\delta\,\Li_2^{\mathfrak
m}(x)=\log(1-x)\wedge\log(x)$ records. Here we only note that the entries are all
periods of one motive: the dilogarithm's transcendental value and the two
logarithms are shadows of a single pre-numerical object.
\end{example}

\Cref{ex:dilog} previews the payoff of the whole ladder. In Rung~II the
five-term relation constrains $\Li_2$ evaluated at cross-ratios; in Rung~IV the
same data becomes the cobracket into $\bigwedge^2$ of weight-one primitives; in
Rung~V the Bloch--Wigner single-valued version becomes a regulator producing a
real number. The present rung's job is only to certify that all of these live
over one motive.

\section{The Emergent Property: The Pre-Numerical Object Behind Measurement}
\label{sec:prenumerical}

\subsection{Statement of the emergent property}

Each rung of the library names one emergent structural property that the level
below cannot express. Rung~I disciplines a \emph{domain} of values; it cannot say
which \emph{functions} live on that domain. Rung~II supplies the functions ---
polylogarithms and iterated integrals --- and their weight grading; but it treats
the special constants those functions produce (the values $\zeta(3)$, $\log 2$,
$\Li_2(1/2)$, and so on) as brute transcendental facts, with no explanation of
why the \emph{same} constants recur across unrelated computations. The emergent
property of the present rung is exactly that explanation.

\begin{quote}
\textbf{Emergent property (Rung~III).} The specific transcendental numbers of
Rung~II are \emph{periods}: numerical shadows of one underlying
geometric-arithmetic object, the motive. Physics observes the shadow; the motive
is the pre-numerical object behind the measurement.
\end{quote}

Formally, this is the passage from the number $\cA$ to the object $\Am$ in the
master formula \eqref{eq:master2}, $\cA=\per(\Am)$. Rung~II wrote down $\cA$ as a
value of a special function. Rung~III asserts, and \Cref{thm:huber,thm:mtm} and
\Cref{ex:kummer,ex:pi1mot} substantiate, that $\cA$ is the period of a genuine
object $\Am$ in a Tannakian category, and that the object --- not the number ---
is the primary carrier of the physical information.

\subsection{Why the same numbers recur}

The recurrence puzzle of \Cref{sec:intro} now has a structural answer, status
\statusS{} as mathematics and \statusH{} in its physical reading.

\begin{proposition}[Recurrence via shared motives; status \statusS/\statusH]
\label{prop:recur}
Suppose two period data $\Pi_1=(X_1,D_1,\omega_1,\Gamma_1)$ and
$\Pi_2=(X_2,D_2,\omega_2,\Gamma_2)$ have motives $M_1=\Mot(X_1,D_1)$,
$M_2=\Mot(X_2,D_2)$ that share a common subquotient motive $N$ in
$\MTMcat(F)$. Then the periods of $N$ appear as $\bQ$-linear combinations among
both $\per(\Pi_1)$ and $\per(\Pi_2)$. In particular, two physically unrelated
Feynman integrals whose motivic lifts both contain the Tate motive $\Tw{n}$ (or a
common polylogarithm motive) will exhibit the same constants ($\pi^{2n}$, the
same $\zeta$-values, and so on) in their evaluations.
\end{proposition}

\begin{proof}
Periods are functorial: a morphism of motives $N\hookrightarrow M_i$ induces, via
the comparison isomorphism \eqref{eq:comp} and \Cref{thm:huber}, an inclusion of
period matrices, so the period matrix of $N$ is a submatrix (up to $\bQ$-linear
change of basis) of that of $M_i$. Hence the numbers realizing $N$ occur in both
$\per(\Pi_1)$ and $\per(\Pi_2)$. The physical reading --- that this is
\emph{why} amplitudes share constants --- is status \statusH{} because it
presumes each amplitude admits a motivic lift, which is established for mixed
Tate cases (e.g.\ $\phi^4$ periods) but open in general
\cite{Brown2009feyn,Brown2012ann}. \end{proof}

The mathematical content of \Cref{prop:recur} is modest --- functoriality of
periods --- but the shift in viewpoint is the whole point of the rung. Before
Rung~III, ``$\zeta(3)$ appears again'' is a coincidence to be checked case by
case. After Rung~III, it is the visible trace of a shared pre-numerical object,
and the right question becomes ``\emph{which} motive is common, and what is its
structure?'' --- a question Rung~IV answers with the coproduct.

\subsection{Measurement as realization}

Under the functional-essence reading (\Cref{def:fe}), a measurement is the
evaluation of the realization chain \eqref{eq:chain}: an experiment fixes a
kinematic configuration (Rung~I), the theory attaches an amplitude object $\Am$
(Rung~III), and the number the experiment reports is $\per(\Am)$ (Rung~V). The
motive is prior to the number in the strong sense that the same motive supports
\emph{all} of the number's presentations: its de Rham integrand, its Betti
integration cycle, its Galois symmetries. The number is the value of one pairing;
the object is what makes all the pairings cohere.

\cautionbox{%
\textbf{Epistemic status of the emergent property.} The mathematical
statements underpinning this section --- \Cref{thm:huber,thm:mtm},
\Cref{prop:ext,prop:recur} --- are status \statusS. The claim that \emph{physical
measurement in general} is the realization of a motivic object is status
\statusH, and its strongest ontological form (``physical reality is the
realization layer of structured mathematical information'') is status \statusP.
By the monotonicity rule (\Cref{rem:monotone}) the composite claim inherits the
weakest link: we assert the mathematics as \statusS{} and the universal physical
reading as \statusH{}, never upgrading the latter.}

\section{The Non-Tate Boundary}
\label{sec:nontate}

The tame story of this paper --- everything expressible through mixed Tate
motives, hence through logarithms, polylogarithms, and multiple zeta values ---
has a precise boundary, and honesty requires marking it here even though its full
statement and proof belong to Rung~IV.

\begin{proposition}[Non-Tate obstruction, forward statement; status \statusS]
\label{prop:nontate}
There exist motivic amplitude objects whose motivic lift contains, as a
subquotient, the motive $H^1(E)$ of an elliptic curve $E/k$ with
$\Endop(E)=\bZ$ (or, more generally, a non-Tate simple motive). For such an
object:
\begin{enumerate}
\item its motivic lift is \emph{not} a comodule element over the mixed Tate Hopf
algebra of iterated integrals of $d\log$-forms;
\item the weight-graded polylogarithmic anatomy of the tame theory is
unavailable: the period matrix contains the elliptic periods $\omega_1,\omega_2$
and quasi-periods $\eta_1,\eta_2$ of $E$, not $\bQ$-linear combinations of
multiple zeta values;
\item one must replace the mixed Tate Hopf algebra by an elliptic-polylogarithm
coalgebra, over which the decomposition machinery is restored.
\end{enumerate}
\end{proposition}

\begin{proof}[Sketch; full proof is Rung~IV's]
The simple objects of $\MTMcat(k)$ are only the Tate twists $\Tw{n}$, of Hodge
type $(p,p)$; but $H^1(E)$ is simple of rank two with $h^{1,0}=h^{0,1}=1$, hence
not Tate. Its period matrix
$\left(\begin{smallmatrix}\omega_1&\omega_2\\\eta_1&\eta_2\end{smallmatrix}\right)$
satisfies the Legendre relation $\omega_1\eta_2-\omega_2\eta_1=2\pi i$, and for
$E$ without complex multiplication $\omega_1$ is not a $\bQ$-linear combination of
powers of $\pi$ and multiple zeta values --- a structural consequence of the
non-mixed-Tate Tannakian/Galois type of $H^1(E)$ (its Hodge and $\ell$-adic
realizations lie outside the Tate sub-Tannakian category), independently of
classical transcendence bounds. Were the object a comodule element
over the mixed Tate Hopf algebra, its coaction would express all its ``anatomy''
using only Tate generators, contradicting the presence of $H^1(E)$ with its
genuinely modular ($\mathrm{SL}_2(\bZ)$) monodromy. The correct home is the Hopf
algebra of iterated integrals of modular forms on $E$
\cite{LevinRacinet2007,BroedelDuhrDulatTancredi2018}. \end{proof}

\begin{remark}[Status of the boundary; status \statusS]
\Cref{prop:nontate} is the precise, citable form of the standard limitation ``not
every physical observable is known to be a period expressible in the tame (mixed
Tate) coalgebra.'' It is \emph{not} a defect of the realization picture of this
paper: elliptic and modular motives are perfectly good motives with perfectly
good realizations and periods. What fails at the boundary is only the
\emph{tameness} that makes the weight-graded polylogarithmic bookkeeping
finite-dimensional in each weight. The realization chain \eqref{eq:chain}
survives the boundary; the mixed Tate simplification does not.
\end{remark}

\section{Placement in the Modular Ladder}
\label{sec:ladder}

We record how this rung receives from Rung~II and hands off to Rungs~IV and V.
The library is modular: each of these hand-offs is a concrete mathematical fact,
not a promissory note.

\paragraph{Received from Rung~II.} Rung~II produces the multiple polylogarithms
and their special values as the transcendental functions and constants of
perturbative computation, graded by weight. \Cref{ex:pi1mot} is the hand-off: those
functions' values are periods of $\pimot(\bP^1\setminus\{0,1,\infty\})$. Rung~III
explains \emph{why} particular numbers recur across unrelated calculations
(\Cref{prop:recur}): they are shadows of the same pre-numerical source.

\paragraph{Handed to Rung~IV.} \Cref{thm:mtm} supplies the actually-constructed
Hopf algebra $\cH$ of motivic periods on which Rung~IV's coproduct $\Delta$ and
cobracket $\delta$ act. Without Rung~III, the coproduct of Rung~IV would be a
purely formal operation on an unconstructed object; with it, $\Delta$ acts on a
real Tannakian object whose primitives are $\Fx\otimes\bQ$ (\Cref{prop:weightone}).

\paragraph{Handed to Rung~V.} The period map $\per$ of \eqref{eq:master2} and
\eqref{eq:master5} is the specific realization $\alpha=\per$ that Rung~V
evaluates against a concrete integration cycle to produce a measurable real (or
complex) number. \Cref{def:period}'s period matrix is exactly the datum Rung~V's
regulator refines. The closure of the ladder --- that the number Rung~V produces
is itself a new element of Rung~I's domain $\Fx$ --- is the synthesis rung's
concern; here we only note that \Cref{ex:kummer}'s $\log x$ is manifestly such a
number.

\begin{center}
{\footnotesize
\begin{tikzcd}[column sep=1em, row sep=tiny]
\text{Rung I} \arrow[r] & \text{Rung II} \arrow[r] & \boxed{\text{Rung III}}
  \arrow[r] & \text{Rung IV} \arrow[r] & \text{Rung V} \arrow[r] & \text{Synth.}\\
F,\ \Fx & \Li_n,\ \text{iter.} & \Mot(X),\ \Real_\alpha
  & \Delta,\ \delta,\ \cL & \per,\ \text{reg.} & \cA=\per(\Am)
\end{tikzcd}%
}
\end{center}

\section{Discussion and Limitations}
\label{sec:discussion}

\subsection{What is and is not claimed}

The mathematics assembled here is standard: \Cref{thm:huber} (Huber),
\Cref{thm:mtm} (Bloch--Kriz, Deligne--Goncharov, Levine, Brown),
\Cref{ex:kummer}/\Cref{prop:ext} (Kummer theory, classical), and
\Cref{ex:pi1mot} (Goncharov's multiple polylogarithms as periods) are all
established results, cited to primary sources. Our contribution is their
assembly around the perspective of the pre-numerical object, and the explicit
status labelling of the physical reading.

We reiterate the four standing limitations of the library, as they bear on this
rung:
\begin{enumerate}
\item \emph{Analogy is not theory.} The S/H/P labels are part of the formalism.
The strongest claims here are status \statusS{} as mathematics; their universal
physical reading is labelled \statusH.
\item \emph{Motives are not ``the functions of'' an object.} The
functional-essence reading (\Cref{def:fe}) is status \statusH{} throughout and
must never be presented as Grothendieck's definition (see the caution box after
\Cref{def:motive}).
\item \emph{No single universal functor $\mathrm{Math}\to\mathrm{Phys}$.} Each
realization is a local, channel-specific construction, not a global claim.
\item \emph{Not every observable is a tame period.} \Cref{prop:nontate} (the
Non-Tate obstruction) makes this a precise, citable limitation rather than a
vague caveat.
\end{enumerate}

\subsection{Status statistics of this paper}

Following the discipline of \Cref{sec:status}, we tabulate the status labels
attached to the paper's numbered mathematical statements and to the dictionary
entries most specific to this rung.

\begin{center}
\renewcommand{\arraystretch}{1.2}
\begin{tabular}{l c c}
\hline
\textbf{Item} & \textbf{Kind} & \textbf{Status} \\
\hline
\Cref{thm:huber} (mixed realizations) & theorem & \statusS \\
\Cref{thm:mtm} (unconditional $\MTMcat$) & theorem & \statusS \\
\Cref{prop:ext} ($\Ext^1\cong\Fx\otimes\bQ$) & proposition & \statusS \\
\Cref{prop:weightone} (weight-one $=$ logs) & proposition & \statusS \\
\Cref{prop:recur} (recurrence via shared motives) & proposition & \statusSH \\
\Cref{prop:nontate} (Non-Tate obstruction) & proposition & \statusS \\
\Cref{def:fe} (functional essence) & definition & \statusH \\
\Cref{def:chain} (realization chain) & definition & \statusS/\statusH \\
Motive as pre-numerical essence & dictionary & \statusSH \\
Betti / de Rham / Hodge realization & dictionary & \statusS \\
\'Etale realization & dictionary & \statusSH \\
Comparison isomorphism & dictionary & \statusS \\
Physical reality as realization layer & ontology & \statusP \\
\hline
\end{tabular}
\end{center}

The distribution is deliberately weighted toward \statusS: the rung's job is to
supply a \emph{well-founded object}, and well-foundedness is a mathematical
matter. The single \statusP{} entry is the library's standing ontological
proposal, retained here only in the caution box of \Cref{sec:prenumerical} and
never used as a premise in a proof.

\subsection{Open questions for downstream work}

Two questions flagged in the library's knowledge base bear directly on this rung.
First, the precise conditions under which $\MTMcat(k)$ is well-behaved for a
\emph{general} field $k$ (not a number field) remain subtle; the unconditional
construction of \Cref{thm:mtm} is a number-field statement. Second, a fully
worked, elementary (non-Tannakian) exposition of Huber's comparison functor,
built upward from \Cref{ex:kummer,ex:dilog}, would make the realization picture
accessible to physicists without the machinery of triangulated categories; the
present paper takes a step in that direction but does not complete it.

\section{Conclusion}
\label{sec:conclusion}

We have developed the third rung of a modular library: the recognition that the
transcendental constants of perturbative physics are periods, the numerical
shadows of motives, and that the motive --- a pre-numerical object in a Tannakian
category --- is the primary carrier of physical information. The realization
functors (Betti, de Rham, Hodge, \'etale) and the comparison isomorphism make
``two calculations, one number'' a functorial fact; the Kummer motive exhibits
$\log x$ as a period of a classified extension, and the motivic fundamental group
of the thrice-punctured line exhibits the multiple polylogarithms as periods.
The emergent property named by the rung is the pre-numerical object behind
measurement: the shift from asking ``what number is this?'' to asking ``what
object is this the shadow of?''

The next rung supplies the decomposition law that acts on this object --- the
Hopf-algebraic coproduct and the Goncharov Lie coalgebra's cobracket --- turning
``what is this amplitude made of?'' into a provable statement about iterated cuts
terminating at the weight-one primitives $\Fx\otimes\bQ$ this paper has
identified. The rung after that evaluates the object against a cycle, producing
the number an experiment could compare to data, and closing the ladder into a
loop.

\appendix

\section{Notation Reference}
\label{app:notation}

\begin{center}
\renewcommand{\arraystretch}{1.2}
\begin{tabular}{l l}
\hline
\textbf{Symbol} & \textbf{Meaning} \\
\hline
$F,\ \Fx$ & field and its multiplicative group (kinematic domain) \\
$k$ & base field, $k\subset\bC$, characteristic zero \\
$\Mot(X)$ & motive of a variety $X$ \\
$\MMcat(k),\ \MTMcat(k)$ & mixed motives; mixed Tate motives over $k$ \\
$\Tw{n}$ & $n$-th Tate twist, period $(2\pi i)^n$ \\
$\Real_\alpha$ & realization functor, $\alpha\in\{\Betti,\dRham,\mathrm{Hdg},\text{\'et}\}$ \\
$\comp$ & comparison isomorphism, \eqref{eq:comp} \\
$\per(\Pi)=\int_\Gamma\omega$ & period of a period datum $\Pi=(X,D,\omega,\Gamma)$ \\
$\Am$ & motivic amplitude object; $\cA=\per(\Am)$ \\
$\cH$ & Hopf algebra of motivic periods (Rung~IV) \\
$\cL$ & Goncharov Lie coalgebra (Rung~IV) \\
$\pimot(\bP^1\setminus\{0,1,\infty\})$ & motivic fundamental group of the punctured line \\
$\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})$ & $\cong\Fx\otimes\bQ$, Kummer classes \\
\hline
\end{tabular}
\end{center}

\section{The Comparison Isomorphism as ``One Number, Two Routes''}
\label{app:worked}

We give the smallest fully explicit instance of \Cref{def:comp}, complementary to
\Cref{ex:kummer}. Take $M=\Tw{1}=H_1(\bG_m)$, the homology motive whose period is
$2\pi i$. Its de Rham realization pairs against the one-dimensional space
$H^1_{\dRham}(\bG_m)$ spanned by the algebraic class $[\tfrac{dt}{t}]$; its Betti
realization is the one-dimensional $\bQ$-vector space spanned by the class
$[\sigma]$ of the unit circle $\sigma:\theta\mapsto e^{2\pi i\theta}$,
$\theta\in[0,1]$. The comparison isomorphism \eqref{eq:comp} is the pairing of
$[\tfrac{dt}{t}]$ against $[\sigma]$, and
\[
\int_\sigma \frac{dt}{t}
 \ =\ \int_0^1 \frac{2\pi i\, e^{2\pi i\theta}}{e^{2\pi i\theta}}\,d\theta
 \ =\ 2\pi i .
\]
Thus the single period of $\Tw{1}$ is $2\pi i$, exactly as asserted in
\Cref{def:tate}, and the ``two routes'' --- the algebraic form $\tfrac{dt}{t}$ and
the topological loop $\sigma$ --- meet in the one number $2\pi i$. Every higher
Tate period $(2\pi i)^n$ is the period of $\Tw{n}=\Tw{1}^{\otimes n}$ by
multiplicativity of periods under tensor product, the multiplicativity that
Rung~V promotes to a theorem about the period pairing.

\begin{thebibliography}{99}

\bibitem{KontsevichZagier2001}
M.~Kontsevich and D.~Zagier,
``Periods,'' in \emph{Mathematics Unlimited --- 2001 and Beyond},
Springer, 2001, pp.~771--808.

\bibitem{Andre2004}
Y.~Andr\'e,
\emph{Une introduction aux motifs (motifs purs, motifs mixtes, p\'eriodes)},
Panoramas et Synth\`eses \textbf{17}, Soci\'et\'e Math\'ematique de France, 2004.

\bibitem{Huber2000}
A.~Huber,
``Realization of Voevodsky's motives,''
\emph{J. Algebraic Geom.} \textbf{9} (2000), 755--799 (with corrigendum).

\bibitem{BlochKriz1994}
S.~Bloch and I.~Kriz,
``Mixed Tate Motives,''
\emph{Ann. of Math.} \textbf{140} (1994), 557--605.

\bibitem{DeligneGoncharov2005}
P.~Deligne and A.~B.~Goncharov,
``Groupes fondamentaux motiviques de Tate mixte,''
\emph{Ann. Sci. \'Ecole Norm. Sup.} \textbf{38} (2005), 1--56;
arXiv:math/0302267.

\bibitem{Brown2012ann}
F.~Brown,
``Mixed Tate motives over $\mathbb{Z}$,''
\emph{Ann. of Math.} \textbf{175} (2012), 949--976; arXiv:1102.1312.

\bibitem{Brown2009feyn}
F.~Brown,
``On the periods of some Feynman integrals,''
arXiv:0910.0114 (2009).

\bibitem{Goncharov2001}
A.~B.~Goncharov,
``Multiple polylogarithms and mixed Tate motives,''
arXiv:math/0103059 (2001).

\bibitem{Hain1987}
R.~Hain,
``The geometry of the mixed Hodge structure on the fundamental group,''
\emph{Proc. Sympos. Pure Math.} \textbf{46} (1987), 247--282.

\bibitem{LevinRacinet2007}
A.~Levin and G.~Racinet,
``Towards multiple elliptic polylogarithms,''
arXiv:math/0703237 (2007).

\bibitem{BroedelDuhrDulatTancredi2018}
J.~Broedel, C.~Duhr, F.~Dulat, and L.~Tancredi,
``Elliptic polylogarithms and iterated integrals on elliptic curves,''
\emph{JHEP} \textbf{05} (2018) 093; arXiv:1712.07089.

\bibitem{Zagier2007}
D.~Zagier,
``The Dilogarithm Function,''
in \emph{Frontiers in Number Theory, Physics, and Geometry II},
Springer, 2007, pp.~3--65.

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
I’ll verify against the checked-in `.tex` and the LaTeX log, then map any findings back to source line numbers. Since this is a formatting/compilation review, I’m not applying the GrokRxiv schema-only JSON block.
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,220p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/using-superpowers/SKILL.md && rg -n \"mathematics-physical-representation|motives-prenumerical-object|GrokRxiv codex review agent|LaTeX\" /Users/mlong/.codex/memories/MEMORY.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 1 in 0ms:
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
Using `superpowers:systematic-debugging` for the compile/log triage and `pdf:pdf` for the LaTeX/PDF inspection boundary. I’ll keep the review grounded in the generated log rather than relying only on visual reading.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '1,260p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/using-superpowers/references/codex-tools.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "sed -n '1,260p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/systematic-debugging/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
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

exec
/usr/local/bin/zsh -lc "sed -n '1,260p' /Users/mlong/.codex/plugins/cache/openai-primary-runtime/pdf/26.630.12135/skills/pdf/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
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

codex
I’m going to compile from a clean auxiliary directory so stale `.aux` or `.bbl` files do not hide broken references. After that I’ll inspect the log for actual errors/warnings and render-check pages that contain any reported bad boxes.
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse
hook: PreToolUse Completed
hook: PreToolUse Completed
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc "sed -n '261,520p' /Users/mlong/.codex/plugins/cache/claude-plugins-official/superpowers/6.1.1/skills/systematic-debugging/SKILL.md" in /Users/mlong/Documents/Development/mathematics-physical-representation
exec
/usr/local/bin/zsh -lc "nl -ba papers/latex/motives-prenumerical-object.tex | sed -n '1,260p'" in /Users/mlong/Documents/Development/mathematics-physical-representation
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

 succeeded in 0ms:
     1	\documentclass[12pt]{article}
     2	
     3	% ---------- Core math ----------
     4	\usepackage{amsmath}
     5	\usepackage{amssymb}
     6	\usepackage{mathtools}
     7	\usepackage{amsthm}
     8	
     9	% ---------- Page layout ----------
    10	\usepackage[margin=1in]{geometry}
    11	\emergencystretch=3em % absorb minor overfull boxes from long inline math
    12	
    13	% ---------- Graphics / colour / diagrams ----------
    14	\usepackage{graphicx}
    15	\usepackage{xcolor}
    16	\usepackage{tikz}
    17	\usepackage{tikz-cd}
    18	\usetikzlibrary{arrows.meta,positioning}
    19	
    20	% ---------- GrokRxiv sidebar: uses the built-in LaTeX kernel shipout hook ----------
    21	
    22	% ---------- References (load hyperref then cleveref LAST) ----------
    23	\usepackage{hyperref}
    24	\hypersetup{
    25	  colorlinks=true,
    26	  linkcolor=blue!55!black,
    27	  citecolor=green!45!black,
    28	  urlcolor=blue!60!black,
    29	  bookmarksnumbered=true,
    30	  pdftitle={Motives as the Pre-Numerical Object},
    31	  pdfauthor={Matthew Long}
    32	}
    33	\usepackage{cleveref}
    34	
    35	% ---------- Theorem environments ----------
    36	\newtheorem{theorem}{Theorem}[section]
    37	\newtheorem{proposition}[theorem]{Proposition}
    38	\newtheorem{lemma}[theorem]{Lemma}
    39	\newtheorem{corollary}[theorem]{Corollary}
    40	\theoremstyle{definition}
    41	\newtheorem{definition}[theorem]{Definition}
    42	\newtheorem{example}[theorem]{Example}
    43	\theoremstyle{remark}
    44	\newtheorem{remark}[theorem]{Remark}
    45	
    46	% ---------- Operators ----------
    47	\DeclareMathOperator{\Real}{Real}
    48	\DeclareMathOperator{\per}{per}
    49	\DeclareMathOperator{\Mot}{Mot}
    50	\DeclareMathOperator{\comp}{comp}
    51	\DeclareMathOperator{\Ext}{Ext}
    52	\DeclareMathOperator{\Homop}{Hom}
    53	\DeclareMathOperator{\Endop}{End}
    54	\DeclareMathOperator{\wt}{wt}
    55	\DeclareMathOperator{\dep}{dep}
    56	\DeclareMathOperator{\Galois}{Gal}
    57	\DeclareMathOperator{\Autop}{Aut}
    58	\DeclareMathOperator{\Spec}{Spec}
    59	\DeclareMathOperator{\Disc}{Disc}
    60	\DeclareMathOperator{\FE}{FE}
    61	\DeclareMathOperator{\dRham}{dR}
    62	\DeclareMathOperator{\Betti}{B}
    63	\DeclareMathOperator{\rk}{rank}
    64	\DeclareMathOperator{\Li}{Li}
    65	\DeclareMathOperator{\gr}{gr}
    66	
    67	% ---------- Shorthands ----------
    68	\newcommand{\bQ}{\mathbb{Q}}
    69	\newcommand{\bZ}{\mathbb{Z}}
    70	\newcommand{\bR}{\mathbb{R}}
    71	\newcommand{\bC}{\mathbb{C}}
    72	\newcommand{\bP}{\mathbb{P}}
    73	\newcommand{\bG}{\mathbb{G}}
    74	\newcommand{\Fx}{F^{\times}}
    75	\newcommand{\kx}{k^{\times}}
    76	\newcommand{\cA}{\mathcal{A}}
    77	\newcommand{\cH}{\mathcal{H}}
    78	\newcommand{\cL}{\mathcal{L}}
    79	\newcommand{\cP}{\mathcal{P}}
    80	\newcommand{\cT}{\mathcal{T}}
    81	\newcommand{\cO}{\mathcal{O}}
    82	\newcommand{\cM}{\mathcal{M}}
    83	\newcommand{\Am}{\mathcal{A}^{\mathfrak{m}}}
    84	\newcommand{\MTMcat}{\mathrm{MTM}}
    85	\newcommand{\MMcat}{\mathrm{MM}}
    86	\newcommand{\MRcat}{\mathrm{MR}}
    87	\newcommand{\DMcat}{\mathrm{DM}}
    88	\newcommand{\Tw}[1]{\bQ(#1)}
    89	\newcommand{\pimot}{\pi_1^{\mathrm{mot}}}
    90	\newcommand{\statusS}{\textbf{\textup{S}}}
    91	\newcommand{\statusH}{\textbf{\textup{H}}}
    92	\newcommand{\statusP}{\textbf{\textup{P}}}
    93	\newcommand{\statusSH}{\textbf{\textup{S/H}}}
    94	\newcommand{\statusHP}{\textbf{\textup{H/P}}}
    95	
    96	% ---------- Caution box (base LaTeX only) ----------
    97	\newcommand{\cautionbox}[1]{%
    98	  \par\medskip\noindent
    99	  \begin{center}
   100	  \fbox{\parbox{0.94\linewidth}{\small #1}}
   101	  \end{center}
   102	  \par\medskip}
   103	
   104	% ---------- GrokRxiv sidebar hook (built-in kernel hook, first page only) ----------
   105	\definecolor{grokgray}{RGB}{110,110,110}
   106	\AddToHook{shipout/background}{%
   107	  \ifnum\value{page}=1
   108	    \begin{tikzpicture}[remember picture, overlay]
   109	      \node[
   110	        rotate=90,
   111	        anchor=south,
   112	        font=\Large\sffamily\bfseries\color{grokgray},
   113	        inner sep=0pt
   114	      ] at ([xshift=38pt, yshift=0.52\paperheight]current page.south west)
   115	      {GrokRxiv:2026.07.motives-prenumerical-object\quad
   116	       [\,math.AG\,]\quad
   117	       05 Jul 2026};
   118	    \end{tikzpicture}
   119	  \fi
   120	}
   121	
   122	% ---------- Title ----------
   123	\title{\bfseries Motives as the Pre-Numerical Object:\\
   124	Betti, de Rham, and Hodge Realizations of Physical Information}
   125	
   126	\author{Matthew Long \\
   127	\textit{The YonedaAI Collaboration} \\
   128	\textit{YonedaAI Research Collective} \\
   129	Chicago, IL \\
   130	\texttt{matthew@yonedaai.com} $\cdot$ \url{https://yonedaai.com}}
   131	
   132	\date{05 July 2026}
   133	
   134	\begin{document}
   135	\maketitle
   136	
   137	\begin{abstract}
   138	A recurring puzzle in the mathematics of scattering amplitudes and Feynman
   139	integrals is that the \emph{same} transcendental constants --- $\pi$, $\zeta(3)$,
   140	logarithms, multiple polylogarithm values --- reappear across physically
   141	unrelated computations. This paper advances a structural explanation from the
   142	theory of motives: those constants are not independent numerical facts but
   143	\emph{periods}, the numerical shadows of a single, deeper, pre-numerical object.
   144	Adopting the governing perspective of a standalone modular library --- that a
   145	Goncharov-style Lie coalgebra is a bookkeeping system for how physical
   146	observables decompose into irreducible informational constituents --- we treat
   147	the motive $\Mot(X)$ of a variety as the invariant object from which every
   148	cohomological reading, and hence every measured number, is \emph{realized}. We
   149	develop the four classical realization functors (Betti, de Rham, Hodge, and
   150	\'etale), the comparison isomorphism relating them, and the interpretation of
   151	periods as its matrix entries. Two rigorous anchors are given: the existence of
   152	a Tannakian category of mixed realizations with functorial Betti/de~Rham/\'etale
   153	images and their comparisons (after Huber), and the unconditional construction
   154	of the category $\MTMcat(k)$ of mixed Tate motives over a number field (after
   155	Levine, Deligne--Goncharov, and Bloch--Kriz). We work the Kummer motive in
   156	detail, exhibiting $\log x$ as the period of a nonsplit extension of $\Tw{0}$ by
   157	$\Tw{1}$ classified by $\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})\cong \Fx\otimes\bQ$,
   158	and we identify multiple polylogarithms as periods of the motivic fundamental
   159	group $\pimot(\bP^1\setminus\{0,1,\infty\})$. Throughout we apply a verbatim
   160	mathematics-to-physics dictionary and a three-tier epistemic status system
   161	(Standard / Heuristic / Philosophical), so that the rigorous mathematical
   162	content is never conflated with its proposed physical reading. The emergent
   163	property named by this rung of the ladder is precisely \emph{the pre-numerical
   164	object behind measurement}: the recognition that a measured amplitude is
   165	$\per(\Am)$, the period of a motivic object $\Am$, and that the object --- not
   166	the number --- is the primary carrier of physical information.
   167	\end{abstract}
   168	
   169	\tableofcontents
   170	
   171	\section{Introduction}
   172	\label{sec:intro}
   173	
   174	\subsection{The recurrence puzzle}
   175	
   176	Perturbative quantum field theory produces numbers. A Feynman integral, once
   177	regularized and renormalized, evaluates to a definite real (or complex)
   178	constant; a scattering amplitude at a fixed kinematic point is likewise a
   179	number. What is striking --- and what motivates this paper --- is that the
   180	numbers are not arbitrary. Across computations with no obvious common structure,
   181	the same constants recur: powers of $\pi$, the Riemann zeta values $\zeta(3)$,
   182	$\zeta(5)$, $\ldots$, ordinary logarithms of kinematic ratios, and the values of
   183	classical and multiple polylogarithms. The constants form a small, structured,
   184	arithmetically special set. Why should this be so?
   185	
   186	The thesis of this paper is that the recurrence is not a coincidence of
   187	computation but a shadow of geometry. The transcendental constants of
   188	perturbative physics are \emph{periods}: numbers obtained by integrating an
   189	algebraic differential form over a cycle in an algebraic variety. And periods,
   190	in turn, are the numerical realizations of a single pre-numerical object attached
   191	to that variety --- its \emph{motive}. Two computations produce the same
   192	constant because they are pairing (possibly different) forms and cycles that
   193	descend from the same underlying motivic structure. The number is a projection;
   194	the motive is what is projected.
   195	
   196	\subsection{The governing perspective}
   197	
   198	This paper is the third rung of a modular research library whose organizing
   199	sentence is:
   200	
   201	\begin{quote}
   202	A Goncharov-style Lie coalgebra is not merely a formal algebraic object; it is a
   203	\emph{bookkeeping system} for how physical quantities break apart into
   204	irreducible informational constituents.
   205	\end{quote}
   206	
   207	A physical observable is treated as the numerical realization of a deeper,
   208	structured, pre-numerical object, and the question ``what is this observable made
   209	of?'' is to be answered not by further computation but by a coalgebraic
   210	decomposition law. The full library builds this apparatus rung by rung. Rung~I
   211	supplies the disciplined \emph{domain} of observable values --- fields,
   212	multiplicative groups, cross-ratios, moduli of marked points. Rung~II supplies
   213	the \emph{functions} on that domain: classical and multiple polylogarithms,
   214	Chen's iterated integrals, and the weight/depth grading that tracks loop order.
   215	The present Rung~III supplies the \emph{object} whose numerical shadows those
   216	functions' special values are. Rung~IV (the core) supplies the
   217	\emph{decomposition law} --- the Hopf-algebraic coproduct and the Goncharov Lie
   218	coalgebra's cobracket. Rung~V supplies the \emph{evaluation} --- the regulator
   219	and period pairing that turn the object back into a measurable number. A
   220	synthesis rung recomposes the ladder and identifies measurement as its closure.
   221	
   222	This is a \emph{modular} framework, not a unified one. Each rung is a standalone,
   223	defensible development; each composes with its neighbour to add one emergent
   224	structural property the level below cannot express. The emergent property of the
   225	present rung is stated plainly in its title: the motive is the pre-numerical
   226	object behind measurement.
   227	
   228	\subsection{What this paper contributes}
   229	
   230	We do not claim new theorems of pure motive theory. Our contribution is
   231	threefold and expository-structural in character.
   232	
   233	\begin{enumerate}
   234	\item We assemble, in a single self-contained treatment aimed at a
   235	mathematically literate physics readership, the realization picture of motives:
   236	the four classical realization functors, the comparison isomorphism, and the
   237	period interpretation, anchored to two genuine existence theorems
   238	(\Cref{thm:huber,thm:mtm}).
   239	\item We work the two load-bearing examples of the whole library from the
   240	motivic side: the Kummer motive, whose period is $\log x$ and which is classified
   241	by $\Ext^1_{\MTMcat(F)}(\Tw{0},\Tw{1})\cong \Fx\otimes\bQ$
   242	(\Cref{ex:kummer}), and the motivic fundamental group of the thrice-punctured
   243	line, whose periods are the multiple polylogarithms (\Cref{ex:pi1mot}).
   244	\item We articulate --- with explicit epistemic status labels throughout --- the
   245	proposed physical semantics of these objects, being scrupulous never to conflate
   246	the ``functional-essence'' reading of a motive (our heuristic) with
   247	Grothendieck's actual definition (standard mathematics). This discipline is the
   248	subject of \Cref{sec:dictionary,sec:status}.
   249	\end{enumerate}
   250	
   251	\subsection{Outline}
   252	
   253	\Cref{sec:dictionary} reproduces the verbatim mathematics-to-physics dictionary.
   254	\Cref{sec:status} sets out the Standard/Heuristic/Philosophical status system and
   255	its composition rule. \Cref{sec:master} fixes the master formulas and notation
   256	shared across the library. \Cref{sec:framework} develops motives, Tannakian
   257	categories, and the realization functors, and states the boxed caution on the
   258	functional-essence reading. \Cref{sec:realization} defines the realization chain
   259	and the period interpretation of the comparison isomorphism. \Cref{sec:results}
   260	states and proves (or cites with proof sketch) the core results, including the

exec
/usr/local/bin/zsh -lc "rg --files -g 'AGENTS.md' -g '"'!tmp/**'"' -g '"'!target/**'"'" in /Users/mlong/Documents/Development/mathematics-physical-representation
 exited 1 in 0ms:
hook: PreToolUse
hook: PreToolUse Completed
exec
/usr/local/bin/zsh -lc 'mktemp -d tmp/pdfs/latex-review.XXXXXX' in /Users/mlong/Documents/Development/mathematics-physical-representation
 succeeded in 0ms:
tmp/pdfs/latex-review.tEKHnU

