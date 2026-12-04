import type { Metadata } from "next";

// Private link pages (token in the URL): keep them out of search engines.
export const metadata: Metadata = {
  robots: { index: false, follow: false, nocache: true },
};

export default function TokenLayout({ children }: { children: React.ReactNode }) {
  return children;
}
