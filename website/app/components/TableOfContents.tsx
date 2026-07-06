'use client';

import { useState, useEffect } from 'react';
import type { Heading } from '../../lib/content';

export function TableOfContents({ headings }: { headings: Heading[] }) {
  const [activeId, setActiveId] = useState('');
  const [open, setOpen] = useState(false);

  useEffect(() => {
    const onScroll = () => {
      const scrollY = window.scrollY + 120; // offset for sticky header
      let current = '';
      for (const { id } of headings) {
        const el = document.getElementById(id);
        if (el && el.offsetTop <= scrollY) {
          current = id;
        }
      }
      setActiveId(current);
    };
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll(); // initial state
    return () => window.removeEventListener('scroll', onScroll);
  }, [headings]);

  if (headings.length === 0) return null;

  const activeLabel = headings.find((h) => h.id === activeId);

  return (
    <div className="toc-wrap">
      <button
        className="toc-toggle"
        aria-expanded={open}
        onClick={() => setOpen((v) => !v)}
      >
        <span>
          {activeLabel ? (
            <span dangerouslySetInnerHTML={{ __html: activeLabel.labelHtml }} />
          ) : (
            'Contents'
          )}
        </span>
        <span className="chev" aria-hidden="true">&#9662;</span>
      </button>
      <p className="toc-title">On this page</p>
      <nav className={`toc ${open ? 'open' : ''}`} aria-label="Table of contents">
        {headings.map(({ id, labelHtml, level, number }) => (
          <a
            key={id}
            href={`#${id}`}
            onClick={() => setOpen(false)}
            className={`toc-item ${level === 2 ? 'toc-sub' : ''} ${
              activeId === id ? 'toc-active' : ''
            }`}
          >
            {number && <span className="toc-num">{number}</span>}
            <span dangerouslySetInnerHTML={{ __html: labelHtml }} />
          </a>
        ))}
      </nav>
    </div>
  );
}
