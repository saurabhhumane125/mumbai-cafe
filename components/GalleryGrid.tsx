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
