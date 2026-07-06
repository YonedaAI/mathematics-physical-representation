import type { Metadata } from 'next';
import Link from 'next/link';
import { papers } from '../lib/content';

export const metadata: Metadata = {
  openGraph: {
    images: [{ url: '/og/og-default.png', width: 1200, height: 630 }],
  },
  twitter: {
    card: 'summary_large_image',
    images: ['/og/og-default.png'],
  },
};

function excerpt(text: string, n = 160): string {
  if (text.length <= n) return text;
  const cut = text.slice(0, n);
  const lastSpace = cut.lastIndexOf(' ');
  return cut.slice(0, lastSpace > 0 ? lastSpace : n).trimEnd() + '…';
}

const totalPages = papers.reduce((s, p) => s + p.pages, 0);

export default function Home() {
  return (
    <>
      <section className="hero">
        <div className="container">
          <span className="hero-eyebrow">
            <span className="dot" aria-hidden="true" />
            Modular Research Library
          </span>
          <h1>
            The motivic bookkeeping of{' '}
            <span className="grad">physical observables</span>
          </h1>
          <p className="hero-lede">
            A standalone six-part library developing a single thesis: a
            Goncharov-style <strong>Lie coalgebra</strong> is the bookkeeping
            system for how physical observables &mdash; amplitudes, Feynman
            periods, entropies &mdash; decompose into irreducible informational
            constituents. Each rung adds exactly one emergent structural
            property the level below cannot express.
          </p>
          <div className="hero-stats">
            <div className="hero-stat">
              <span className="num">{papers.length}</span>
              <span className="lbl">Papers</span>
            </div>
            <div className="hero-stat">
              <span className="num">{totalPages}</span>
              <span className="lbl">Pages</span>
            </div>
            <div className="hero-stat">
              <span className="num">5+1</span>
              <span className="lbl">Rungs &amp; Synthesis</span>
            </div>
          </div>
          <div className="hero-pipeline" aria-hidden="true">
            <span className="rung">Domain</span>
            <span className="arrow">&rarr;</span>
            <span className="rung">Functions</span>
            <span className="arrow">&rarr;</span>
            <span className="rung">Motive</span>
            <span className="arrow">&rarr;</span>
            <span className="rung">Coalgebra</span>
            <span className="arrow">&rarr;</span>
            <span className="rung">Period</span>
            <span className="arrow">&#8618;</span>
            <span className="rung">Measurement</span>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="container">
          <h2 className="section-title">
            The Ladder <span className="count">{papers.length} parts</span>
          </h2>
          <p className="section-sub">
            Read the papers in order &mdash; each is standalone, yet composes
            with its neighbour to build the pipeline{' '}
            observable&nbsp;=&nbsp;per(motive). The final rung closes the loop.
          </p>

          <div className="cards-grid">
            {papers.map((p) => (
              <article key={p.slug} className="paper-card">
                <Link href={`/papers/${p.slug}/`} className="card-cover" aria-label={p.title}>
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  <img
                    src={`/images/${p.slug}.png`}
                    alt={`Cover of ${p.part}: ${p.title}`}
                    loading="lazy"
                    width={1000}
                    height={625}
                  />
                  <span className="card-part">{p.part}</span>
                  <span className="card-cat">{p.category}</span>
                </Link>
                <div className="card-body">
                  <h3 className="card-title">
                    <Link href={`/papers/${p.slug}/`}>{p.title}</Link>
                  </h3>
                  <p className="card-emergent">{p.emergent}</p>
                  <p className="card-abstract">{excerpt(p.abstract)}</p>
                  <div className="card-meta">
                    <span>{p.pages} pp</span>
                    <span>{p.hasCode ? 'Haskell + Lean' : 'Theory'}</span>
                  </div>
                  <div className="card-actions">
                    <Link href={`/papers/${p.slug}/`} className="btn btn-primary">
                      Read
                    </Link>
                    <a
                      href={`/pdf/${p.slug}.pdf`}
                      className="btn btn-ghost"
                      target="_blank"
                      rel="noopener noreferrer"
                    >
                      PDF
                    </a>
                    <a
                      href="https://github.com/YonedaAI/mathematics-physical-representation"
                      className="btn btn-ghost"
                      target="_blank"
                      rel="noopener noreferrer"
                    >
                      Code
                    </a>
                  </div>
                </div>
              </article>
            ))}
          </div>
        </div>
      </section>
    </>
  );
}
