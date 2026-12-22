# Secure Supabase setup for Nexus

1. Run `supabase/schema.sql` in Supabase SQL Editor.
2. In Supabase Authentication > Providers, enable Email. Configure confirmation email and allowed redirect URLs for your GitHub Pages domain.
3. In `supabase/config.js`, replace `REPLACE_WITH_PUBLISHABLE_KEY` with the **publishable** (or legacy anon) key, never a secret/service-role key.
4. Merge this branch and publish GitHub Pages. Each study partner signs up with their own email and password and claims exactly one animal profile. The database enforces one account per animal.
5. Existing browser-local attempts remain on the original device. Use the in-app **Import local history** button after signing in to migrate them. Do not delete local browser data until verified.
6. Test each animal account on two browsers. Confirm Bat cannot submit GS/CSAT, one account cannot write another animal's records, and new scores appear on the other browser.

The app's scoring remains browser-side for learning feedback, not tamper-proof examination grading. All quiz data and previous-year question references stay unchanged.
