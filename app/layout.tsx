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
