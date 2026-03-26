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
