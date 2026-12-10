# Family Plan Crew

A small, playful tracker for splitting a Spotify Premium Family plan between friends.
Each member is a cartoon character who smiles when they're paid up and looks worried when they owe money.

## Features

- Works out each person's share of the monthly price (21,24 € ÷ 5 = 4,25 €).
- Shows each person's balance and the month they've paid through.
- Log payments with quick amounts: 1 month, 3 months, 12 months or "Settle up".
- Keeps a payment history, with a confirmation step before deleting.
- Settings to change the price, the start month, names and who pays Spotify, and to add or remove members (up to 6).

## How it works

It's a single `index.html` file with no build step and no server.
Open it in a browser, or publish it with GitHub Pages: go to Settings → Pages, deploy from the `main` branch, root folder.

Everything is stored in a shared Supabase database (see `supabase/schema.sql`), so every member sees the same balances, and pages update live when someone logs a payment.
There is no login: anyone with the link can view and edit the data, so share the link only with the crew.
