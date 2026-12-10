# PanPad — 24-Hour Auto-Expiring File Pad (Deployment Guide)

Developed by **Paneeth Sai**.

Every uploaded file automatically displays a 24-hour countdown timer and is deleted from both the database and storage bucket once 24 hours pass, keeping your free storage quota clean.

## Step 1: Set Up Free 1 GB Auto-Cleaning Storage (Supabase — No Credit Card)
1. Sign up at https://supabase.com and click **New Project**.
2. Open **SQL Editor**, paste the entire `supabase_setup.sql` file, and click **Run**.
   - *(Optional but recommended)* Go to **Database -> Extensions**, enable **pg_cron**, and run the last commented line of `supabase_setup.sql` so expired files are swept every hour automatically. Even without `pg_cron`, PanPad triggers `cleanup_expired_panpad_files()` whenever any room is opened.
3. Go to **Project Settings -> API** and copy your **Project URL** and **Publishable / Anon Key**.
4. Open `index.html`, find `PANPAD_CLOUD` near the top of `<script>`, and paste both values:
   ```js
   const PANPAD_CLOUD = {
     supabaseUrl: 'https://YOUR-PROJECT.supabase.co',
     supabaseAnonKey: 'YOUR-PUBLISHABLE-KEY',
     bucket: 'panpad-files'
   };
   ```

## Step 2: Deploy Free on Vercel or Netlify
- **Vercel:** Push this folder to a public GitHub repo named `panpad` and import it at https://vercel.com.
- **Netlify Drop:** Drag and drop this folder onto https://app.netlify.com/drop.

## Step 3: Make "PanPad" Visible on Google Search
1. Replace `https://panpad.vercel.app` inside `robots.txt` and `sitemap.xml` with your live URL and re-deploy.
2. Open Google Search Console, add your live URL, verify with the HTML meta tag, submit `sitemap.xml`, and click **Request Indexing**.
