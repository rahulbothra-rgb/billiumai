# Billium

Proposals, GST invoices, CRM and receivables/payables for Indian solo businesses and small teams.

Stack: React + Vite, Supabase (auth and database), Netlify (hosting and one serverless function).

## Features
1. AI drafted proposals (intro, scope, terms, closing) in a chosen tone
2. GST compliant invoices (CGST/SGST or IGST, HSN/SAC, amount in words), editable, with discounts
3. Partial and full payments, automatic paid / partial / overdue status
4. Clients (CRM), services catalogue, expenses and accounts payable
5. Dashboard: receivables, payables, pending work, win rate, CSV export
6. Light and dark themes, printable documents
7. Email verified accounts, password reset, cloud data per user

## Security model
1. Supabase Auth with email verification
2. Row Level Security on every table: a user can only read or write their own rows
3. The Supabase anon key is public by design; the database policies are the protection
4. The Anthropic key lives only in a Netlify function, never in the browser

## Project structure
```
src/App.jsx              the whole app (landing, auth, dashboard, documents)
src/supabase.js          Supabase client (reads config.js or env vars)
src/storage-shim.js      local fallback used only when Supabase is not configured
public/config.js         runtime keys for drag and drop deploys
netlify/functions/       generate.js, server side AI proposal drafting
supabase-schema.sql      database table and security policies
netlify.toml             build and function settings
```

## Setup

### 1. Supabase
1. Create a project at supabase.com
2. SQL Editor, new query, paste supabase-schema.sql, Run (use Chrome or Edge if the editor will not submit)
3. Authentication, Providers, Email: keep "Confirm email" ON
4. Project Settings, API: copy the Project URL and the anon public key

### 2. Run locally
```
npm install
cp .env.example .env     # then fill in the values
npm run dev
```

### 3. Deploy on Netlify from this repo
1. Netlify, Add new site, Import from Git, choose this repo
2. Build command: npm run build. Publish directory: dist (already in netlify.toml)
3. Site settings, Environment variables, add:
   VITE_SUPABASE_URL, VITE_SUPABASE_ANON_KEY, ANTHROPIC_API_KEY
4. Deploy
5. Supabase, Authentication, URL Configuration: set Site URL and Redirect URLs to your Netlify URL

Every push to the main branch redeploys automatically.

## Data model
Each dataset (clients, invoices, proposals, expenses, services, business profile) is one JSON row per user in `user_data`, protected by Row Level Security.

## Roadmap
1. Razorpay billing for the paid plans
2. Phone OTP sign in
3. Normalised tables for reporting
4. Analytics and error tracking
5. Mobile apps (PWA, then Capacitor for Android and iOS)
