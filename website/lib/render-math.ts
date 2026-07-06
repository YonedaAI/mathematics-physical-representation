/**
 * Build-time math renderer.
 *
 * Pandoc emits math wrapped in
 *   <span class="math inline">\(TEX\)</span>
 *   <span class="math display">\[TEX\]</span>
 * (HTML-entity-escaped). We replace each such span with the static HTML that
 * katex.renderToString produces, so the deployed static export ships fully
 * rendered math -- no client-side KaTeX pass, no flash of raw LaTeX, and
 * crawlers / OG scrapers see real markup.
 */

import katex from 'katex';
import type { MacroMap } from './macros';

/** Decode the small set of HTML entities pandoc emits inside math spans. */
function decodeEntities(s: string): string {
  return s
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .replace(/&#(\d+);/g, (_, d) => String.fromCodePoint(parseInt(d, 10)))
    .replace(/&#x([0-9a-fA-F]+);/g, (_, h) => String.fromCodePoint(parseInt(h, 16)));
}

/**
 * Normalise LaTeX that KaTeX does not accept verbatim but which is otherwise
 * equivalent to what the PDF renders.
 */
function preprocess(tex: string): string {
  let t = tex;
  // \label{...} / \notag / \nonumber are meaningless in KaTeX display math.
  t = t.replace(/\\label\s*\{[^{}]*\}/g, '');
  t = t.replace(/\\(notag|nonumber)\b/g, '');
  // multline (not a KaTeX env) -> gathered (centred multi-line display).
  t = t
    .replace(/\\begin\{multline\*?\}/g, '\\begin{gathered}')
    .replace(/\\end\{multline\*?\}/g, '\\end{gathered}');
  // Accent/decoration directly followed by a font command without braces,
  // e.g. `\overline\mathcal{H}` -> `\overline{\mathcal{H}}`.
  t = t.replace(
    /\\(overline|underline|widehat|widetilde|hat|bar|tilde|vec|overrightarrow|overbrace|underbrace)\\(mathcal|mathbb|mathrm|mathbf|mathfrak|mathsf|mathit|mathscr)\{([^{}]*)\}/g,
    '\\$1{\\$2{$3}}'
  );
  return t;
}

/** Styled fallback for constructs KaTeX cannot render (e.g. tikz-cd diagrams). */
function diagramFallback(): string {
  return (
    '<span class="diagram-fallback" role="img" aria-label="Commutative diagram (see PDF)">' +
    '<span class="diagram-fallback-icon" aria-hidden="true">&#8646;</span>' +
    '<span class="diagram-fallback-text">Commutative diagram &mdash; rendered in the PDF</span>' +
    '</span>'
  );
}

function renderOne(tex: string, displayMode: boolean, macros: MacroMap): string {
  try {
    return katex.renderToString(preprocess(tex), {
      displayMode,
      throwOnError: false,
      trust: true,
      strict: false,
      // clone so KaTeX's macro-expansion side effects never mutate our map
      macros: { ...macros },
    });
  } catch {
    // Fallback: leave the original TeX visible rather than crashing the build.
    return `<code class="math-error">${tex}</code>`;
  }
}

/**
 * Replace every pandoc math span in `html` with rendered KaTeX HTML.
 */
export function renderMath(html: string, macros: MacroMap): string {
  // Display math: <span class="math display">\[ ... \]</span>
  let out = html.replace(
    /<span class="math display">([\s\S]*?)<\/span>/g,
    (_full, inner: string) => {
      let tex = decodeEntities(inner).trim();
      if (tex.startsWith('\\[')) tex = tex.slice(2);
      if (tex.endsWith('\\]')) tex = tex.slice(0, -2);
      if (tex.startsWith('$$')) tex = tex.slice(2);
      if (tex.endsWith('$$')) tex = tex.slice(0, -2);
      tex = tex.trim();
      // KaTeX has no tikz-cd support: emit a clean diagram placeholder.
      if (/\\begin\{tikzcd\}/.test(tex)) return diagramFallback();
      return renderOne(tex, true, macros);
    }
  );

  // Inline math: <span class="math inline">\( ... \)</span>
  out = out.replace(
    /<span class="math inline">([\s\S]*?)<\/span>/g,
    (_full, inner: string) => {
      let tex = decodeEntities(inner).trim();
      if (tex.startsWith('\\(')) tex = tex.slice(2);
      if (tex.endsWith('\\)')) tex = tex.slice(0, -2);
      if (tex.startsWith('$') && tex.endsWith('$')) tex = tex.slice(1, -1);
      return renderOne(tex.trim(), false, macros);
    }
  );

  return out;
}
