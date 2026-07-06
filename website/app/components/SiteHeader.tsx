import Link from 'next/link';

export function SiteHeader() {
  return (
    <header className="site-header">
      <div className="container">
        <Link href="/" className="brand" aria-label="Home">
          <span className="brand-mark">L</span>
          <span className="brand-text">
            <span className="brand-long">
              Mathematics <span aria-hidden="true">&#8596;</span> Physical Representation
            </span>
            <span className="brand-short" aria-hidden="true">
              Math <span>&#8596;</span> Physics
            </span>
            <span className="brand-sub">Motivic Bookkeeping of Observables</span>
          </span>
        </Link>
        <nav className="nav-links">
          <Link href="/">Library</Link>
          <a
            href="https://github.com/YonedaAI/mathematics-physical-representation"
            target="_blank"
            rel="noopener noreferrer"
          >
            Code
          </a>
        </nav>
      </div>
    </header>
  );
}
