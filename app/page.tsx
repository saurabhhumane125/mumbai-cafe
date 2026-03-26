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
