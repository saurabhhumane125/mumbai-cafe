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
