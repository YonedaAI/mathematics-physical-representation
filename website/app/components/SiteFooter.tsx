export function SiteFooter() {
  return (
    <footer className="site-footer">
      <div className="container">
        <div className="footer-col">
          <h4>The Library</h4>
          <p>
            A standalone modular library reading a Goncharov-style Lie
            coalgebra as the bookkeeping system for how physical observables
            decompose into irreducible informational constituents.
          </p>
          <p style={{ color: 'var(--text-dim)', fontFamily: 'var(--font-mono-stack)', fontSize: '0.8rem' }}>
            I &rarr; II &rarr; III &rarr; IV &rarr; V &rarr; Synthesis
          </p>
        </div>
        <div className="footer-col">
          <h4>Author</h4>
          <p>Matthew Long</p>
          <p>The YonedaAI Collaboration</p>
          <p>
            <a href="https://yonedaai.com" target="_blank" rel="noopener noreferrer">
              yonedaai.com
            </a>
          </p>
        </div>
        <div className="footer-col">
          <h4>Links</h4>
          <p>
            <a
              href="https://github.com/YonedaAI/mathematics-physical-representation"
              target="_blank"
              rel="noopener noreferrer"
            >
              Source &amp; code (GitHub)
            </a>
          </p>
          <p style={{ color: 'var(--text-dim)', fontSize: '0.8rem', marginTop: '14px' }}>
            &copy; 2026 Matthew Long. Chicago, IL.
          </p>
        </div>
      </div>
    </footer>
  );
}
