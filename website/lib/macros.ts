/**
 * Build-time KaTeX macro map.
 *
 * We auto-extract every \newcommand / \renewcommand / \providecommand /
 * \DeclareMathOperator from a paper's LaTeX preamble and merge with a base
 * set of Dirac / operator macros. The extraction is done per-paper so that
 * conflicting definitions across papers (e.g. \F = \mathbb{F} vs \F = F)
 * never clash: each paper renders with exactly its own macros.
 */

export type MacroMap = Record<string, string>;

/**
 * Base macros always available, regardless of paper preamble. These cover
 * common physics / category-theory commands that a pandoc HTML body may use
 * even if a preamble omitted them, plus the specific ones the spec calls out.
 */
export const baseMacros: MacroMap = {
  '\\slashed': '\\not{#1}',
  '\\bra': '\\left\\langle #1\\right|',
  '\\ket': '\\left| #1\\right\\rangle',
  '\\braket': '\\left\\langle #1\\right\\rangle',
  '\\Hom': '\\operatorname{Hom}',
  '\\Tr': '\\operatorname{Tr}',
  '\\Lan': '\\operatorname{Lan}',
  '\\Ran': '\\operatorname{Ran}',
  '\\Spec': '\\operatorname{Spec}',
  '\\shuffle': '\\mathbin{\\char"E020}',
  '\\llbracket': '[\\![',
  '\\rrbracket': ']\\!]',
  // safe fallbacks for text-mode helper macros that may leak into math spans
  '\\eg': '\\textit{e.g.}',
  '\\ie': '\\textit{i.e.}',
};

/**
 * Read a balanced {...} group starting at index `open` (which must point at
 * the opening brace). Returns [content, indexAfterClosingBrace] or null.
 */
function readGroup(src: string, open: number): [string, number] | null {
  if (src[open] !== '{') return null;
  let depth = 0;
  for (let i = open; i < src.length; i++) {
    const c = src[i];
    if (c === '\\') {
      i++; // skip escaped char
      continue;
    }
    if (c === '{') depth++;
    else if (c === '}') {
      depth--;
      if (depth === 0) return [src.slice(open + 1, i), i + 1];
    }
  }
  return null;
}

/** Skip whitespace starting at i, return next non-space index. */
function skipWs(src: string, i: number): number {
  while (i < src.length && /\s/.test(src[i])) i++;
  return i;
}

/**
 * Extract macros from a LaTeX preamble string.
 */
export function extractMacros(tex: string): MacroMap {
  const macros: MacroMap = {};

  // --- \newcommand / \renewcommand / \providecommand ---
  const cmdRe = /\\(?:re)?newcommand|\\providecommand/g;
  let m: RegExpExecArray | null;
  while ((m = cmdRe.exec(tex)) !== null) {
    let i = skipWs(tex, m.index + m[0].length);
    // name: either {\name} or \name
    let name: string | null = null;
    if (tex[i] === '{') {
      const g = readGroup(tex, i);
      if (!g) continue;
      name = g[0].trim();
      i = g[1];
    } else if (tex[i] === '\\') {
      const nm = /^\\[A-Za-z]+/.exec(tex.slice(i));
      if (!nm) continue;
      name = nm[0];
      i += nm[0].length;
    } else {
      continue;
    }
    i = skipWs(tex, i);
    // optional [nargs]
    let nargs = 0;
    if (tex[i] === '[') {
      const close = tex.indexOf(']', i);
      if (close !== -1) {
        const n = parseInt(tex.slice(i + 1, close).trim(), 10);
        if (!Number.isNaN(n)) nargs = n;
        i = close + 1;
      }
    }
    i = skipWs(tex, i);
    // optional default value [..] -> skip (KaTeX cannot express default here)
    if (tex[i] === '[') {
      const close = tex.indexOf(']', i);
      if (close !== -1) i = close + 1;
      i = skipWs(tex, i);
    }
    // body {...}
    if (tex[i] !== '{') continue;
    const bg = readGroup(tex, i);
    if (!bg) continue;
    const body = bg[0];
    // Skip obviously text-mode / box macros that would confuse KaTeX and are
    // never used inside math spans (heuristic: contains tcolorbox / \begin{).
    if (/\\begin\{/.test(body) && nargs === 0 && body.length > 200) continue;
    if (name && /^\\[A-Za-z]+$/.test(name)) {
      macros[name] = body;
    }
  }

  // --- \DeclareMathOperator{\name}{text}  ->  \operatorname{text} ---
  const opRe = /\\DeclareMathOperator\*?\s*/g;
  while ((m = opRe.exec(tex)) !== null) {
    let i = skipWs(tex, m.index + m[0].length);
    let name: string | null = null;
    if (tex[i] === '{') {
      const g = readGroup(tex, i);
      if (!g) continue;
      name = g[0].trim();
      i = g[1];
    } else continue;
    i = skipWs(tex, i);
    if (tex[i] !== '{') continue;
    const bg = readGroup(tex, i);
    if (!bg) continue;
    if (name && /^\\[A-Za-z]+$/.test(name)) {
      macros[name] = `\\operatorname{${bg[0]}}`;
    }
  }

  return macros;
}

/**
 * Build the full macro map for a paper: base macros overlaid with the paper's
 * own extracted definitions (paper definitions win on conflict).
 */
export function buildMacros(preamble: string): MacroMap {
  return { ...baseMacros, ...extractMacros(preamble) };
}
