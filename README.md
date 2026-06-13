# Arvya Capital Final Website

Luxury black/gold/white Next.js website for Arvya Capital, Hattigauda, Kathmandu, Nepal.

## Includes
- Homepage, listings, category pages, listing detail pages
- User login/signup with Supabase Auth and Google OAuth support
- User listing submission
- Owner/admin-only dashboard guarded by `bhaxeno@gmail.com`
- Admin listing approval/rejection/deletion
- Editable content CMS table
- Contact/inquiry form
- Supabase SQL schema + RLS policies
- NPR / रु currency only
- WhatsApp, Instagram, Facebook buttons

## Free Hosting Stack
- GitHub: code storage
- Vercel: free website hosting
- Supabase: free database/auth/storage

## Deploy Steps
1. Upload all files to GitHub repo `arvya-capital`.
2. In Supabase SQL Editor, run `supabase/schema.sql`.
3. In Vercel import the GitHub repo.
4. Add Environment Variables:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - `NEXT_PUBLIC_ADMIN_EMAIL=bhaxeno@gmail.com`
5. Deploy.
6. In Supabase Auth > Providers, enable Google if you want Gmail login.
7. In Supabase Auth URL config, add your Vercel URL.

## Admin
Login with `bhaxeno@gmail.com`, then open `/admin`.

## Important
Never share your Supabase secret/service role key. Only use the public/anon/publishable key in Vercel.
