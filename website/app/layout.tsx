import type { Metadata } from 'next';
import { Space_Grotesk, Spectral, JetBrains_Mono } from 'next/font/google';
import 'katex/dist/katex.min.css';
import './globals.css';
import { SiteHeader } from './components/SiteHeader';
import { SiteFooter } from './components/SiteFooter';

const displayFont = Space_Grotesk({
  subsets: ['latin'],
  variable: '--font-display',
  weight: ['400', '500', '600', '700'],
  display: 'swap',
});

const bodyFont = Spectral({
  subsets: ['latin'],
  variable: '--font-body',
  weight: ['300', '400', '500', '600', '700'],
  display: 'swap',
});

const monoFont = JetBrains_Mono({
  subsets: ['latin'],
  variable: '--font-mono',
  weight: ['400', '500', '600'],
  display: 'swap',
});

const siteUrl = process.env.VERCEL_PROJECT_PRODUCTION_URL
  ? `https://${process.env.VERCEL_PROJECT_PRODUCTION_URL}`
  : process.env.NEXT_PUBLIC_SITE_URL || 'https://mathematics-physical-representation.vercel.app';

const SITE_TITLE = 'Mathematics ↔ Physical Representation';
const SITE_DESC =
  'A modular research library reading a Goncharov-style Lie coalgebra as the bookkeeping system for how physical observables decompose into irreducible informational constituents.';

export const metadata: Metadata = {
  metadataBase: new URL(siteUrl),
  title: {
    default: SITE_TITLE,
    template: `%s | ${SITE_TITLE}`,
  },
  description: SITE_DESC,
  keywords: [
    'motives',
    'periods',
    'polylogarithms',
    'Lie coalgebra',
    'Goncharov',
    'scattering amplitudes',
    'Feynman integrals',
    'regulators',
    'mixed Tate motives',
    'mathematical physics',
  ],
  authors: [{ name: 'Matthew Long', url: 'https://yonedaai.com' }],
  openGraph: {
    type: 'website',
    siteName: SITE_TITLE,
    title: SITE_TITLE,
    description: SITE_DESC,
    url: '/',
    images: [{ url: '/og/og-default.png', width: 1200, height: 630, alt: SITE_TITLE }],
  },
  twitter: {
    card: 'summary_large_image',
    title: SITE_TITLE,
    description: SITE_DESC,
    images: ['/og/og-default.png'],
  },
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body
        className={`${displayFont.variable} ${bodyFont.variable} ${monoFont.variable}`}
      >
        <div className="bg-lattice" aria-hidden="true" />
        <SiteHeader />
        <main className="site-main">{children}</main>
        <SiteFooter />
      </body>
    </html>
  );
}
