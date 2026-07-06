/**
 * Server-rendered paper body.
 *
 * The pandoc + KaTeX HTML is pre-rendered and sanitized at BUILD TIME, then
 * emitted directly into the static export via dangerouslySetInnerHTML. This is
 * safe: the markup is our own build-time output, not user input. React treats
 * dangerouslySetInnerHTML content as opaque and never reconciles/hydrates its
 * children, so the KaTeX spans are not mangled. Because the content lives in
 * the real, server-rendered DOM, crawlers and no-JS readers see fully rendered
 * math, and the TOC scroll-spy can locate headings by id via getElementById.
 */
export function PaperContent({ html }: { html: string }) {
  return (
    <div
      className="paper-content"
      dangerouslySetInnerHTML={{ __html: html }}
    />
  );
}
