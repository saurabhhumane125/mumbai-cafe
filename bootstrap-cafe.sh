#!/usr/bin/env bash
set -e

# Ensure we're in repo root
[ -f .git ] && { echo "Run from repo root, not .git"; exit 1; } || true

cat > package.json <<'JSON'
{
  "name": "mumbai-cafe",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "next": "14.2.5",
    "react": "18.3.1",
    "react-dom": "18.3.1"
  },
  "devDependencies": {
    "@types/node": "20.14.12",
    "@types/react": "18.3.3",
    "@types/react-dom": "18.3.0",
    "autoprefixer": "10.4.19",
    "eslint": "8.57.0",
    "eslint-config-next": "14.2.5",
    "postcss": "8.4.39",
    "tailwindcss": "3.4.7",
    "typescript": "5.5.4"
  }
}
JSON

cat > tsconfig.json <<'JSON'
{
  "compilerOptions": {
    "target": "ES2017",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": false,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [{ "name": "next" }],
    "paths": { "@/*": ["./*"] }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
JSON

cat > next-env.d.ts <<'TS'
/// <reference types="next" />
/// <reference types="next/image-types/global" />

// NOTE: This file should not be edited
TS

cat > next.config.mjs <<'JS'
/** @type {import('next').NextConfig} */
const nextConfig = {
  images: {
    remotePatterns: [
      { protocol: "https", hostname: "images.unsplash.com" }
    ]
  }
};

export default nextConfig;
JS

cat > postcss.config.js <<'JS'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {}
  }
};
JS

cat > tailwind.config.ts <<'TS'
import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}",
    "./data/**/*.{js,ts,jsx,tsx,mdx}"
  ],
  theme: {
    extend: {
      colors: {
        bg: "#0f0f10",
        card: "#171719",
        text: "#f5f2ea",
        muted: "#b7b1a6",
        accent: "#d6a56d"
      },
      boxShadow: {
        soft: "0 10px 30px rgba(0,0,0,0.25)"
      }
    }
  },
  plugins: []
};

export default config;
TS

mkdir -p app components data public

cat > app/globals.css <<'CSS'
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  color-scheme: dark;
}

html {
  scroll-behavior: smooth;
}

body {
  @apply bg-bg text-text antialiased;
}

.container {
  @apply mx-auto w-full max-w-6xl px-5 md:px-8;
}

.section {
  @apply py-16 md:py-24;
}

.fade-up {
  animation: fadeUp 0.8s ease both;
}

@keyframes fadeUp {
  from { opacity: 0; transform: translateY(14px); }
  to { opacity: 1; transform: translateY(0); }
}
CSS

cat > app/layout.tsx <<'TSX'
import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Aroma House Mumbai | Minimal Cafe Experience",
  description:
    "Aesthetic modern minimal cafe in Mumbai. Handcrafted coffee, all-day brunch, and warm design for your perfect Instagram moment.",
  openGraph: {
    title: "Aroma House Mumbai",
    description:
      "Aesthetic modern minimal cafe in Mumbai with handcrafted coffee and curated brunch.",
    url: "https://example.com",
    siteName: "Aroma House Mumbai",
    type: "website"
  },
  metadataBase: new URL("https://example.com")
};

export default function RootLayout({
  children
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
TSX

cat > data/menu.ts <<'TS'
export type MenuItem = {
  name: string;
  description: string;
  price: string;
};

export const menuHighlights: MenuItem[] = [
  { name: "Saffron Cold Brew", description: "Single-origin brew, saffron foam, orange zest.", price: "₹320" },
  { name: "Truffle Mushroom Croissant", description: "Buttery layers, wild mushrooms, truffle cream.", price: "₹410" },
  { name: "Rose Pistachio Latte", description: "Espresso, rose milk, pistachio dust.", price: "₹290" },
  { name: "Bombay Burrata Toast", description: "Sourdough, burrata, cherry tomato masala.", price: "₹460" }
];
TS

cat > data/gallery.ts <<'TS'
export const galleryImages = [
  "https://images.unsplash.com/photo-1509042239860-f550ce710b93?q=80&w=1200&auto=format&fit=crop",
  "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?q=80&w=1200&auto=format&fit=crop",
  "https://images.unsplash.com/photo-1504753793650-d4a2b783c15e?q=80&w=1200&auto=format&fit=crop",
  "https://images.unsplash.com/photo-1466978913421-dad2ebd01d17?q=80&w=1200&auto=format&fit=crop",
  "https://images.unsplash.com/photo-1447933601403-0c6688de566e?q=80&w=1200&auto=format&fit=crop",
  "https://images.unsplash.com/photo-1470337458703-46ad1756a187?q=80&w=1200&auto=format&fit=crop"
];
TS

cat > components/Navbar.tsx <<'TSX'
export default function Navbar() {
  return (
    <header className="sticky top-0 z-50 border-b border-white/10 bg-bg/80 backdrop-blur">
      <div className="container flex h-16 items-center justify-between">
        <a href="#" className="text-sm font-semibold tracking-[0.2em]">AROMA HOUSE</a>
        <nav className="hidden gap-6 text-sm text-muted md:flex">
          <a href="#story" className="hover:text-text">Story</a>
          <a href="#menu" className="hover:text-text">Menu</a>
          <a href="#gallery" className="hover:text-text">Gallery</a>
          <a href="#visit" className="hover:text-text">Visit</a>
        </nav>
      </div>
    </header>
  );
}
TSX

cat > components/Hero.tsx <<'TSX'
export default function Hero() {
  return (
    <section className="section">
      <div className="container grid items-end gap-10 md:grid-cols-2">
        <div className="fade-up space-y-6">
          <p className="text-xs uppercase tracking-[0.25em] text-accent">Mumbai • Since 2021</p>
          <h1 className="text-4xl font-semibold leading-tight md:text-6xl">
            Minimal Space.<br />Maximum Flavor.
          </h1>
          <p className="max-w-md text-muted">
            A modern cafe experience inspired by Mumbai’s energy — artisanal coffee,
            elegant brunch plates, and an aesthetic made for your feed.
          </p>
          <a
            href="#menu"
            className="inline-flex rounded-full border border-accent px-6 py-3 text-sm font-medium text-accent transition hover:bg-accent hover:text-bg"
          >
            Explore Menu
          </a>
        </div>
        <div className="fade-up rounded-3xl border border-white/10 bg-card p-3 shadow-soft">
          <img
            src="https://images.unsplash.com/photo-1498804103079-a6351b050096?q=80&w=1400&auto=format&fit=crop"
            alt="Aesthetic coffee setup"
            className="h-[420px] w-full rounded-2xl object-cover"
          />
        </div>
      </div>
    </section>
  );
}
TSX

cat > components/Story.tsx <<'TSX'
export default function Story() {
  return (
    <section id="story" className="section border-y border-white/10 bg-card/40">
      <div className="container grid gap-8 md:grid-cols-2">
        <h2 className="text-3xl font-semibold md:text-4xl">Crafted for slow mornings & long conversations.</h2>
        <p className="text-muted">
          Aroma House is a design-forward cafe in Mumbai blending specialty coffee with globally inspired comfort food.
          Every corner is intentionally minimal, warm, and camera-ready — but what keeps people returning is the taste.
        </p>
      </div>
    </section>
  );
}
TSX

cat > components/MenuHighlights.tsx <<'TSX'
import { menuHighlights } from "@/data/menu";

export default function MenuHighlights() {
  return (
    <section id="menu" className="section">
      <div className="container">
        <div className="mb-8 flex items-end justify-between">
          <h2 className="text-3xl font-semibold md:text-4xl">Menu Highlights</h2>
          <span className="text-sm text-muted">Seasonal Edit</span>
        </div>
        <div className="grid gap-4 md:grid-cols-2">
          {menuHighlights.map((item) => (
            <article key={item.name} className="rounded-2xl border border-white/10 bg-card p-6">
              <div className="mb-2 flex items-start justify-between gap-4">
                <h3 className="text-lg font-medium">{item.name}</h3>
                <span className="text-accent">{item.price}</span>
              </div>
              <p className="text-sm text-muted">{item.description}</p>
            </article>
          ))}
        </div>
      </div>
    </section>
  );
}
TSX

cat > components/GalleryGrid.tsx <<'TSX'
import { galleryImages } from "@/data/gallery";

export default function GalleryGrid() {
  return (
    <section id="gallery" className="section">
      <div className="container">
        <h2 className="mb-8 text-3xl font-semibold md:text-4xl">Instagram Moments</h2>
        <div className="grid grid-cols-2 gap-3 md:grid-cols-3">
          {galleryImages.map((src, i) => (
            <img
              key={src}
              src={src}
              alt={`Cafe gallery image ${i + 1}`}
              className="aspect-square w-full rounded-2xl border border-white/10 object-cover"
            />
          ))}
        </div>
      </div>
    </section>
  );
}
TSX

cat > components/VisitContact.tsx <<'TSX'
export default function VisitContact() {
  return (
    <section id="visit" className="section border-t border-white/10">
      <div className="container grid gap-6 md:grid-cols-3">
        <div className="rounded-2xl border border-white/10 bg-card p-6">
          <h3 className="mb-2 text-lg font-medium">Visit</h3>
          <p className="text-sm text-muted">Aroma House, Bandra West, Mumbai, Maharashtra</p>
        </div>
        <div className="rounded-2xl border border-white/10 bg-card p-6">
          <h3 className="mb-2 text-lg font-medium">Hours</h3>
          <p className="text-sm text-muted">Mon–Thu: 8 AM – 10 PM<br/>Fri–Sun: 8 AM – 11 PM</p>
        </div>
        <div className="rounded-2xl border border-white/10 bg-card p-6">
          <h3 className="mb-2 text-lg font-medium">Contact</h3>
          <p className="text-sm text-muted">+91 90000 00000<br/>@aromahousemumbai</p>
        </div>
      </div>
    </section>
  );
}
TSX

cat > components/Footer.tsx <<'TSX'
export default function Footer() {
  return (
    <footer className="border-t border-white/10 py-8">
      <div className="container flex flex-col items-center justify-between gap-2 text-sm text-muted md:flex-row">
        <p>© {new Date().getFullYear()} Aroma House Mumbai</p>
        <p>Made with minimal elegance.</p>
      </div>
    </footer>
  );
}
TSX

cat > app/page.tsx <<'TSX'
import Footer from "@/components/Footer";
import GalleryGrid from "@/components/GalleryGrid";
import Hero from "@/components/Hero";
import MenuHighlights from "@/components/MenuHighlights";
import Navbar from "@/components/Navbar";
import Story from "@/components/Story";
import VisitContact from "@/components/VisitContact";

export default function HomePage() {
  return (
    <main>
      <Navbar />
      <Hero />
      <Story />
      <MenuHighlights />
      <GalleryGrid />
      <VisitContact />
      <Footer />
    </main>
  );
}
TSX

cat > .gitignore <<'TXT'
node_modules
.next
out
dist
.env*
npm-debug.log*
yarn-debug.log*
yarn-error.log*
pnpm-debug.log*
TXT

cat > README.md <<'MD'
# Mumbai Cafe – Modern Minimal Website

A full-fledged modern cafe website built with **Next.js (App Router)**, **TypeScript**, and **Tailwind CSS**.

## Stack
- Next.js 14
- TypeScript
- Tailwind CSS

## Run locally
```bash
npm install
npm run dev

run this in terminal
