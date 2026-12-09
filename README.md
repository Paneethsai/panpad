# PanPad — Deployment & Google Search Guide

Developed by **Paneeth Sai**.

## 1. Deploy for Free (2 Minutes)
- **Vercel (Recommended):** Go to [vercel.com](https://vercel.com), create a free account, and upload this folder (or push to a GitHub repo named `panpad` and import it). Your site will be live at `https://panpad.vercel.app`.
- **Netlify:** Go to [app.netlify.com/drop](https://app.netlify.com/drop) and drag & drop this folder.
- **GitHub Pages:** Push these files to a public repository and enable **Settings → Pages → Deploy from branch**.

## 2. Make "PanPad" Appear on Google Search
1. Update the URL inside `robots.txt` and `sitemap.xml` to your live domain (for example, `https://panpad.vercel.app`).
2. Open [Google Search Console](https://search.google.com/search-console), click **Add Property**, and enter your live URL.
3. Verify ownership, then open **Sitemaps** and submit `sitemap.xml`.
4. Use **URL Inspection → Request Indexing** on your homepage so Google crawls and lists PanPad.
