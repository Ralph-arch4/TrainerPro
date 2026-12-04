import type { MetadataRoute } from "next";

export default function robots(): MetadataRoute.Robots {
  return {
    rules: {
      userAgent: "*",
      allow: "/",
      disallow: ["/dashboard", "/admin", "/api/", "/cliente/", "/scheda/", "/intake/", "/demo/", "/reset-password"],
    },
  };
}
