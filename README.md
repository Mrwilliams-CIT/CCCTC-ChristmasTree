# The CCCTC Christmas Tree

Touch-screen voting kiosk for the portrait 4K entrance screen. Each of the 14 CCCTC labs picks one of three ornaments, and the leading ornament for every lab hangs on the tree.

## Files
- `index.html`: the whole app (settings are at the top of the script in `CONFIG`)
- `assets/`: plaza scene, CCCTC seal, 42 ornament cutouts, fonts
- `supabase-setup.sql`: run once in the Supabase SQL Editor (set a number-only PIN first)

## Using it
- Tap anywhere to vote: pick your lab, then pick an ornament. Votes save to Supabase and the tree updates live.
- Admin: hold the top-left corner for 5 seconds. Shows totals, connection status, freeze/unfreeze, and a PIN-protected reset.
- Final Tree: freezes automatically at `CONFIG.autoFreezeAt` (default 14:00). Tap any ornament for a close-up.
- A small orange dot in the top-right corner means Supabase is not reachable. Votes are kept on the screen and upload when it reconnects.

The Supabase key in `index.html` is the publishable (public) key. It can only add votes and read totals; resetting needs the PIN.
