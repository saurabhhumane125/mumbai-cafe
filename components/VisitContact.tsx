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
