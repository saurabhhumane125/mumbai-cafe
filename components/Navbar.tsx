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
