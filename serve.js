const http = require("http");
const fs = require("fs");
const path = require("path");

const root = __dirname;
const port = 5174;

const COUNTRY_CODE_TO_SLUG = {};
const COUNTRY_OLD_SLUG_TO_SLUG = {};
try {
  const locSrc = fs.readFileSync(path.join(root, "js", "locations-data.js"), "utf8");
  const re = /code:\s*"([a-z]{2})"[\s\S]*?slug:\s*"([^"]+)"/g;
  let m;
  while ((m = re.exec(locSrc))) COUNTRY_CODE_TO_SLUG[m[1]] = m[2];
} catch (_) {}
try {
  const map = JSON.parse(fs.readFileSync(path.join(root, "scripts", "_country-slug-map.json"), "utf8"));
  for (const row of map) {
    if (row.oldSlug && row.newSlug) COUNTRY_OLD_SLUG_TO_SLUG[row.oldSlug] = row.newSlug;
  }
} catch (_) {}

const types = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "text/javascript; charset=utf-8",
  ".svg": "image/svg+xml",
  ".webp": "image/webp",
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".ico": "image/x-icon",
  ".woff2": "font/woff2",
  ".txt": "text/plain; charset=utf-8",
  ".xml": "application/xml; charset=utf-8",
  ".json": "application/json; charset=utf-8"
};

function send(res, code, data, type) {
  res.writeHead(code, { "Content-Type": type || "text/plain; charset=utf-8" });
  res.end(data);
}

function exists(rel) {
  try {
    return fs.existsSync(path.join(root, rel));
  } catch (_) {
    return false;
  }
}

function resolveFile(urlPath) {
  let filePath = decodeURIComponent((urlPath || "/").split("?")[0]);
  if (!filePath.startsWith("/")) filePath = "/" + filePath;
  if (filePath.length > 1 && filePath.endsWith("/")) filePath = filePath.slice(0, -1);

  if (filePath === "/" || filePath === "/index.html") {
    return path.join(root, "index.html");
  }

  /* SEO listing */
  if (filePath === "/tat-ca-san-pham") {
    return path.join(root, "tat-ca-san-pham.html");
  }

  /* Category listing: /tat-ca-san-pham/proxy or /tat-ca-san-pham/proxy/luna-proxy */
  const catMatch = filePath.match(/^\/tat-ca-san-pham\/([^/]+)(?:\/([^/]+))?\/?$/i);
  if (catMatch) {
    const a = catMatch[1];
    const b = catMatch[2];
    // Product detail: slug ending with -digits
    if (!b && /-\d+$/.test(a)) {
      const staticFile = path.join(root, "tat-ca-san-pham", a + ".html");
      if (fs.existsSync(staticFile)) return staticFile;
      return path.join(root, "__missing_product__.html");
    }
    // Parent or parent/child category → prerendered listing HTML when present
    const listingFile = b
      ? path.join(root, "tat-ca-san-pham", a, b + ".html")
      : path.join(root, "tat-ca-san-pham", a + ".html");
    if (fs.existsSync(listingFile)) return listingFile;
    return path.join(root, "tat-ca-san-pham.html");
  }

  /* Legacy /vi/tat-ca-san-pham/... */
  const prodVi = filePath.match(/^\/vi\/tat-ca-san-pham\/([^/]+?)(?:\.html)?\/?$/i);
  if (prodVi && prodVi[1] !== "index") {
    const staticFile = path.join(root, "vi", "tat-ca-san-pham", prodVi[1] + ".html");
    if (fs.existsSync(staticFile)) return staticFile;
    return path.join(root, "product.html");
  }

  /* Chia sẻ */
  if (filePath === "/chia-se" || filePath === "/blog") {
    return path.join(root, "chia-se.html");
  }
  const shareMatch = filePath.match(/^\/(?:vi\/)?chia-se\/([^/]+?)(?:\.html)?\/?$/i);
  if (shareMatch) {
    const staticFile = path.join(root, "chia-se", shareMatch[1] + ".html");
    if (fs.existsSync(staticFile)) return staticFile;
    return path.join(root, "chia-se-bai.html");
  }

  /* Danh sách SEO hubs */
  if (filePath === "/danh-sach-san-pham" || /^\/danh-sach-san-pham\/trang-\d+$/i.test(filePath)) {
    const paged = filePath.match(/trang-(\d+)$/i);
    if (paged) {
      const f = path.join(root, "vi", "danh-sach-san-pham", "trang-" + paged[1] + ".html");
      if (fs.existsSync(f)) return f;
    }
    const idx = path.join(root, "vi", "danh-sach-san-pham", "index.html");
    if (fs.existsSync(idx)) return idx;
  }
  if (filePath === "/danh-sach-chia-se" || /^\/danh-sach-chia-se\/trang-\d+$/i.test(filePath)) {
    const paged = filePath.match(/trang-(\d+)$/i);
    if (paged) {
      const f = path.join(root, "vi", "danh-sach-chia-se", "trang-" + paged[1] + ".html");
      if (fs.existsSync(f)) return f;
    }
    const idx = path.join(root, "vi", "danh-sach-chia-se", "index.html");
    if (fs.existsSync(idx)) return idx;
  }
  
  /* Chat peer routes */
  if (/^\/tin-nhan(\/|$)/i.test(filePath)) {
    return path.join(root, "tin-nhan.html");
  }

  if (filePath === "/shop" || /^\/gian-hang(\/|$)/i.test(filePath)) {
    return { redirect: "/tat-ca-san-pham" };
  }
  if (filePath === "/khu-vuc-quoc-gia") {
    return { redirect: "/tat-ca-khu-vuc" };
  }

  /* Country location pages: /tat-ca-khu-vuc/proxy-viet-nam or legacy /vn */
  const countrySeg = filePath.match(/^\/tat-ca-khu-vuc\/([a-z0-9-]+)\/?$/i);
  if (countrySeg) {
    const seg = countrySeg[1].toLowerCase();
    const slug = COUNTRY_CODE_TO_SLUG[seg] || COUNTRY_OLD_SLUG_TO_SLUG[seg];
    if (slug && slug !== seg) {
      return { redirect: "/tat-ca-khu-vuc/" + slug };
    }
    return path.join(root, "tat-ca-khu-vuc", seg + ".html");
  }

  /* Clean page URLs: /gioi-thieu → gioi-thieu.html */
  if (!path.extname(filePath)) {
    const htmlRel = filePath.slice(1) + ".html";
    if (exists(htmlRel)) return path.join(root, htmlRel);
  }

  /* Direct file */
  const direct = path.join(root, filePath);
  if (fs.existsSync(direct) && fs.statSync(direct).isFile()) return direct;

  /* Fallback: try .html */
  if (!path.extname(filePath) && exists(filePath.slice(1) + ".html")) {
    return path.join(root, filePath.slice(1) + ".html");
  }

  return direct;
}

const LISTING_SEO = {
  "/tat-ca-san-pham/proxy": {
    title: "Tất cả Proxy — Datacenter, Dân cư & Proxy VN | Vua Proxy",
    crumb: "Tất cả Proxy",
    parent: false
  },
  "/tat-ca-san-pham/proxy/proxy-datacenter": {
    title: "Mua Proxy Datacenter giá rẻ | Vua Proxy",
    crumb: "Proxy Datacenter",
    parent: true
  },
  "/tat-ca-san-pham/proxy/proxy-dan-cu": {
    title: "Mua Proxy Dân cư giá rẻ | Vua Proxy",
    crumb: "Proxy Dân cư",
    parent: true
  },
  "/tat-ca-san-pham/proxy/proxy-dan-cu-viet-nam": {
    title: "Mua Proxy dân cư Việt Nam giá rẻ | Vua Proxy",
    crumb: "Proxy dân cư Việt Nam",
    parent: true
  },
  "/tat-ca-san-pham/proxy/luna-proxy": {
    title: "Mua Luna proxy giá rẻ | Vua Proxy",
    crumb: "Luna proxy",
    parent: true
  },
  "/tat-ca-san-pham/proxy/9proxy": {
    title: "Mua 9Proxy giá rẻ | Vua Proxy",
    crumb: "9Proxy",
    parent: true
  }
};

function rewriteListingHtml(html, pathname) {
  const info = LISTING_SEO[pathname];
  if (!info) return html;
  const url = "https://www.vuaproxy.cloud" + pathname;
  const items = [
    { "@type": "ListItem", position: 1, name: "Trang chủ", item: "https://www.vuaproxy.cloud/" },
    { "@type": "ListItem", position: 2, name: "Tất cả Proxy", item: "https://www.vuaproxy.cloud/tat-ca-san-pham" }
  ];
  if (info.parent) items.push({ "@type": "ListItem", position: 3, name: info.crumb, item: url });
  else {
    items[1].name = info.crumb;
    items[1].item = url;
  }
  const ld =
    '<script type="application/ld+json" id="listingBreadcrumbJsonLd">' +
    JSON.stringify({
      "@context": "https://schema.org",
      "@type": "BreadcrumbList",
      itemListElement: items
    }) +
    "</script>";
  return html
    .replace(/<title>[^<]*<\/title>/, "<title>" + info.title + "</title>")
    .replace(/<link rel="canonical" href="[^"]*">/, '<link rel="canonical" href="' + url + '">')
    .replace(/<meta property="og:url" content="[^"]*">/, '<meta property="og:url" content="' + url + '">')
    .replace(/<meta property="og:title" content="[^"]*">/, '<meta property="og:title" content="' + info.title + '">')
    .replace(/<meta name="twitter:title" content="[^"]*">/, '<meta name="twitter:title" content="' + info.title + '">')
    .replace(
      /<script type="application\/ld\+json" id="listingBreadcrumbJsonLd">[\s\S]*?<\/script>/,
      ld
    );
}

const server = http.createServer((req, res) => {
  try {
    const rawUrl = req.url || "/";
    const pathname = decodeURIComponent(rawUrl.split("?")[0]).replace(/\/+$/, "") || "/";
    if (pathname === "/serve.js" || pathname === "/images/faq/faq-support-red.png") {
      send(res, 404, "Not found");
      return;
    }
    const resolved = resolveFile(rawUrl);
    if (resolved && typeof resolved === "object" && resolved.redirect) {
      res.writeHead(301, { Location: resolved.redirect });
      res.end();
      return;
    }
    const fullPath = resolved;
    fs.readFile(fullPath, (err, data) => {
      if (err) {
        fs.readFile(path.join(root, "404.html"), (_, page) => send(res, 404, page || "Not found", types[".html"]));
        return;
      }
      const ext = path.extname(fullPath);
      let body = data;
      if (ext === ".html" && LISTING_SEO[pathname]) {
        body = Buffer.from(rewriteListingHtml(data.toString("utf8"), pathname), "utf8");
      }
      send(res, 200, body, types[ext] || "application/octet-stream");
    });
  } catch (e) {
    send(res, 500, "Server error");
  }
});

server.listen(port, () => {
  console.log(`Serving on http://localhost:${port}`);
});
