import type { Metadata } from 'next';
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { papers, getPaper, loadPaper, neighbors } from '../../../lib/content';
import { PaperContent } from '../../components/PaperContent';
import { TableOfContents } from '../../components/TableOfContents';

export function generateStaticParams() {
  return papers.map((p) => ({ slug: p.slug }));
}

export function generateMetadata({
  params,
}: {
  params: { slug: string };
}): Metadata {
  const paper = getPaper(params.slug);
  if (!paper) return {};
  const ogImage = `/og/${paper.slug}.png`;
  const url = `/papers/${paper.slug}/`;
  const title = `${paper.part}: ${paper.title}`;
  return {
    title: paper.title,
    description: paper.abstract,
    openGraph: {
      title,
      description: paper.abstract,
      type: 'article',
      url,
      images: [{ url: ogImage, width: 1200, height: 630, alt: paper.title }],
    },
    twitter: {
      card: 'summary_large_image',
      title,
      description: paper.abstract,
      images: [ogImage],
    },
  };
}

export default function PaperPage({ params }: { params: { slug: string } }) {
  const paper = getPaper(params.slug);
  if (!paper) notFound();

  const { html, headings } = loadPaper(params.slug);
  const { prev, next } = neighbors(params.slug);

  return (
    <div className="container">
      <div className="paper-layout">
        <aside>
          <TableOfContents headings={headings} />
        </aside>

        <article>
          <header className="paper-header">
            <span className="part-badge">{paper.part}</span>
            <h1>{paper.title}</h1>
            <div className="paper-meta">
              <span>Matthew Long</span>
              <span className="em">{paper.category}</span>
              <span>{paper.pages} pages</span>
              <span>{paper.hasCode ? 'Haskell + Lean 4' : 'Theory'}</span>
            </div>
            <div className="paper-abstract-box">
              <div className="lbl">Abstract</div>
              <p>{paper.abstract}</p>
            </div>
          </header>

          <PaperContent html={html} />

          <nav className="paper-nav">
            {prev ? (
              <Link href={`/papers/${prev.slug}/`} className="prev">
                <span className="dir">&larr; Previous &middot; {prev.part}</span>
                <span className="ttl">{prev.title}</span>
              </Link>
            ) : (
              <span />
            )}
            {next ? (
              <Link href={`/papers/${next.slug}/`} className="next">
                <span className="dir">Next &middot; {next.part} &rarr;</span>
                <span className="ttl">{next.title}</span>
              </Link>
            ) : (
              <span />
            )}
          </nav>
        </article>
      </div>

      <a
        className="pdf-fab"
        href={`/pdf/${paper.slug}.pdf`}
        target="_blank"
        rel="noopener noreferrer"
        aria-label="Download PDF"
      >
        <span aria-hidden="true">&#8595;</span> PDF
      </a>
    </div>
  );
}
