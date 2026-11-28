import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { chromium } from "playwright";

const PORT = 3456;
const OUT_DIR = path.resolve("out");
const SCREENSHOT_DIR = path.resolve("../docs/landing-screenshots");

if (!fs.existsSync(SCREENSHOT_DIR)) {
  fs.mkdirSync(SCREENSHOT_DIR, { recursive: true });
}

// Simple static file server for out/
const MIME_TYPES = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "text/javascript; charset=utf-8",
  ".json": "application/json",
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".svg": "image/svg+xml",
  ".woff2": "font/woff2",
};

const server = http.createServer((req, res) => {
  let reqPath = decodeURIComponent(req.url.split("?")[0]);
  if (reqPath.endsWith("/")) reqPath += "index.html";
  let filePath = path.join(OUT_DIR, reqPath);

  if (!fs.existsSync(filePath)) {
    if (fs.existsSync(filePath + ".html")) {
      filePath += ".html";
    } else if (fs.existsSync(path.join(filePath, "index.html"))) {
      filePath = path.join(filePath, "index.html");
    } else {
      filePath = path.join(OUT_DIR, "404.html");
    }
  }

  const ext = path.extname(filePath).toLowerCase();
  const contentType = MIME_TYPES[ext] || "application/octet-stream";

  try {
    const data = fs.readFileSync(filePath);
    res.writeHead(200, { "Content-Type": contentType });
    res.end(data);
  } catch (err) {
    res.writeHead(500);
    res.end("Internal Server Error");
  }
});

server.listen(PORT, async () => {
  console.log(`Static server running on http://localhost:${PORT}`);

  const browser = await chromium.launch({
    executablePath: "C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe",
    headless: true,
  });

  const targets = [
    { lang: "ar", path: "/", viewports: [1440, 390], schemes: ["light", "dark"] },
    { lang: "en", path: "/en/", viewports: [1440, 390], schemes: ["light", "dark"] },
  ];

  for (const t of targets) {
    for (const vp of t.viewports) {
      for (const scheme of t.schemes) {
        const context = await browser.newContext({
          viewport: { width: vp, height: vp === 1440 ? 900 : 844 },
          colorScheme: scheme,
          isMobile: vp === 390,
          hasTouch: vp === 390,
        });

        const page = await context.newPage();
        const errors = [];
        page.on("pageerror", (err) => errors.push(err));
        page.on("console", (msg) => {
          if (msg.type() === "error") errors.push(msg.text());
        });

        await page.goto(`http://localhost:${PORT}${t.path}`, { waitUntil: "networkidle" });

        // Check horizontal scroll
        const scrollWidth = await page.evaluate(() => document.documentElement.scrollWidth);
        const clientWidth = await page.evaluate(() => document.documentElement.clientWidth);
        const hasHorizontalScroll = scrollWidth > clientWidth;

        const filename = `${t.lang}-${vp}-${scheme}.png`;
        const filepath = path.join(SCREENSHOT_DIR, filename);
        await page.screenshot({ path: filepath, fullPage: true });

        console.log(`Saved: ${filename} (Horizontal scroll: ${hasHorizontalScroll ? "YES (FAIL)" : "NO (OK)"}, Console errors: ${errors.length})`);

        await context.close();
      }
    }
  }

  await browser.close();
  server.close();
  console.log("All screenshots captured successfully.");
});
