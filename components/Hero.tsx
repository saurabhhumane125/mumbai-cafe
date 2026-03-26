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
