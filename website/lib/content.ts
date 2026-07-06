import fs from 'fs';
import path from 'path';
import DOMPurify from 'isomorphic-dompurify';
import { buildMacros } from './macros';
import { renderMath } from './render-math';
import manifest from '../papers.json';

export interface PaperMeta {
  slug: string;
  title: string;
  part: string;
  order: number;
  abstract: string;
  pages: number;
  hasCode: boolean;
  category: string;
  emergent: string;
}

export interface Heading {
  id: string;
  level: number;
  number: string;
  labelHtml: string;
}

export interface LoadedPaper {
  meta: PaperMeta;
  html: string;
  headings: Heading[];
}

const CONTENT_DIR = path.join(process.cwd(), 'content', 'papers');
const LATEX_DIR = path.join(process.cwd(), 'content', 'latex');

/** All papers, ordered I -> II -> III -> IV -> V -> Synthesis. */
export const papers: PaperMeta[] = (manifest as PaperMeta[])
  .slice()
  .sort((a, b) => a.order - b.order);

export function getPaper(slug: string): PaperMeta | undefined {
  return papers.find((p) => p.slug === slug);
}

export function neighbors(slug: string): {
  prev: PaperMeta | null;
  next: PaperMeta | null;
} {
  const i = papers.findIndex((p) => p.slug === slug);
  return {
    prev: i > 0 ? papers[i - 1] : null,
    next: i >= 0 && i < papers.length - 1 ? papers[i + 1] : null,
  };
}

/** Extract h1/h2 headings (with pre-rendered math) for the sidebar TOC. */
function extractHeadings(html: string): Heading[] {
  const headings: Heading[] = [];
  const re = /<(h[23])\b[^>]*\bid="([^"]*)"[^>]*>([\s\S]*?)<\/\1>/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(html)) !== null) {
    const level = m[1] === 'h2' ? 1 : 2;
    const id = m[2];
    let inner = m[3];
    let number = '';
    inner = inner.replace(
      /<span class="header-section-number">([\s\S]*?)<\/span>/,
      (_f, n: string) => {
        number = n.trim();
        return '';
      }
    );
    headings.push({ id, level, number, labelHtml: inner.trim() });
  }
  return headings;
}

/** Pre-process imported pandoc HTML: demote body headings by one level so the
 *  page has a single h1 (the title), and neutralize in-page anchors whose target
 *  id does not exist (dead \eqref/\cref links) by rendering them as plain spans. */
function preprocessPaperHtml(html: string): string {
  // Demote body headings h5->h6 ... h1->h2 (descending order avoids cascading).
  for (const t of [5, 4, 3, 2, 1]) {
    html = html
      .replace(new RegExp(`<h${t}\\b`, 'g'), `<h${t + 1}`)
      .replace(new RegExp(`</h${t}>`, 'g'), `</h${t + 1}>`);
  }
  // Collect every element id present, then drop anchors pointing at a missing target.
  const ids = new Set<string>();
  const idRe = /\bid="([^"]*)"/g;
  let im: RegExpExecArray | null;
  while ((im = idRe.exec(html)) !== null) ids.add(im[1]);
  html = html.replace(
    /<a\b[^>]*?href="#([^"]*)"[^>]*>([\s\S]*?)<\/a>/g,
    (full: string, target: string, text: string) =>
      ids.has(target) ? full : `<span>${text}</span>`
  );
  return html;
}

/** Load a paper: read pandoc HTML, pre-render math, sanitize, extract TOC. */
export function loadPaper(slug: string): LoadedPaper {
  const meta = getPaper(slug);
  if (!meta) throw new Error(`Unknown paper slug: ${slug}`);

  const rawHtml = preprocessPaperHtml(
    fs.readFileSync(path.join(CONTENT_DIR, `${slug}.html`), 'utf8')
  );
  const preamble = fs.readFileSync(path.join(LATEX_DIR, `${slug}.tex`), 'utf8');

  const macros = buildMacros(preamble);
  const withMath = renderMath(rawHtml, macros);
  const clean = DOMPurify.sanitize(withMath, {
    ADD_TAGS: ['math', 'semantics', 'annotation', 'mrow', 'mi', 'mo', 'mn', 'ms', 'mtext', 'msup', 'msub', 'msubsup', 'mfrac', 'mroot', 'msqrt', 'munder', 'mover', 'munderover', 'mtable', 'mtr', 'mtd', 'mspace', 'mpadded', 'mphantom', 'menclose', 'mstyle'],
    ADD_ATTR: ['mathvariant', 'encoding', 'display', 'aria-hidden', 'style', 'stretchy'],
  });

  const headings = extractHeadings(clean);
  return { meta, html: clean, headings };
}
