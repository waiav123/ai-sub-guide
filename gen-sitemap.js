// 生成 sitemap.xml + robots.txt；发布后改 BASE 即可
const fs = require("fs");
const path = require("path");
const BASE = "https://waiav123.github.io/ai-sub-guide/";
const dir = __dirname;
const pages = fs.readdirSync(dir).filter((f) => f.endsWith(".html"));
const today = new Date().toISOString().slice(0, 10);
const urls = pages
  .map((f) => {
    const loc = BASE + (f === "index.html" ? "" : f);
    return `  <url><loc>${loc}</loc><lastmod>${today}</lastmod><changefreq>weekly</changefreq><priority>${f === "index.html" ? "1.0" : "0.8"}</priority></url>`;
  })
  .join("\n");
const xml = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls}\n</urlset>\n`;
fs.writeFileSync(path.join(dir, "sitemap.xml"), xml, "utf8");
fs.writeFileSync(path.join(dir, "robots.txt"), `User-agent: *\nAllow: /\nSitemap: ${BASE}sitemap.xml\n`, "utf8");
console.log(`sitemap.xml 已生成，收录 ${pages.length} 页：${pages.join(", ")}`);
