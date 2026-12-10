# Guest Wall Live

**Guests scan a QR code and send feedback in 20 seconds — reception sees it instantly on a live wall, powered by Supabase Realtime. Low ratings turn red so the team can fix problems before checkout.**

Built solo, remotely from Mũi Né, Vietnam, in the Supabase Launch Week Hackathon build hour (10 Dec 2026).

- **Live app:** https://guest-wall-live.pages.dev
- **Reception wall:** https://guest-wall-live.pages.dev/tuong/
- **Guest form (QR target):** https://guest-wall-live.pages.dev/gui/
- **Repo:** https://github.com/Ligosusu/guest-wall-live

## The problem

At SG Premium Living, a small hotel in Mũi Né, guest feedback used to live on paper comment cards. Managers heard about a noisy air conditioner or a cold breakfast days later — long after the guest had checked out.

## How it works

1. A QR code in the room / at reception opens `/gui` — name, room, star rating, feedback. No app, no login.
2. The form inserts one row into the Supabase `guest_wall_feedback` table.
3. The reception wall at `/tuong` subscribes to Supabase Realtime (`postgres_changes` INSERT + UPDATE): the new card slides in at the top of the wall, no refresh.
4. 1–2★ cards are highlighted red with a "NEEDS ATTENTION" badge. Staff tap **Đã xử lý (Mark handled)** → an UPDATE flips `da_xu_ly`, and the card fades on every screen instantly.
5. Live stats on the wall: total feedback, average stars, alerts, unhandled count.

## Supabase usage

- One table: `public.guest_wall_feedback` (`id`, `ten_khach`, `phong`, `so_sao` 1–5, `noi_dung`, `da_xu_ly`, `created_at`) — see `schema.sql`.
- Row Level Security enabled with public read/insert/update policies for the demo (no auth, so guests can send in 20 seconds).
- Realtime enabled on the table (`alter publication supabase_realtime add table public.guest_wall_feedback`).
- Frontend uses `@supabase/supabase-js` v2 with the project's publishable key.

## Stack

Plain HTML/CSS/JS (no build step), Supabase (Postgres + RLS + Realtime), Cloudflare Pages hosting, QR code generated client-side.

## Run it yourself

1. Create a Supabase project and run `schema.sql` in the SQL Editor.
2. Put your project URL + publishable key in `assets/config.js`.
3. Serve the folder with any static host.

Team: huunguyen (solo) · Tiện Ích Số / SG Premium Living, Mũi Né, Vietnam.
