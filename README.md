# little window ✿

a tiny internet café for slow days & soft photos.

**→ [littlewindow.netlify.app](https://littlewindow.netlify.app)**

![little window demo](media/demo.gif)

🎧  https://github.com/user-attachments/assets/baaa472b-56be-4915-86b8-d6d787d6b1b9

 (it has a little late night jazz playing under it)

---

i made this one night when i had some free time and wanted something cozy to build. it started as "what if a photo dump had a café attached to it" and kind of grew from there. it's not trying to be anything big. it's just a soft little place to hang out, edit a photo, write a note to yourself and keep a wall of the month.

## what's inside

- **the café**: a little line drawing you can click around. the lamp turns the whole page light or dark, the window makes it rain, and the cup gives you a tiny thought for the day.
- **café radio**: music that's generated live in your browser. late night jazz, lo-fi, bossa nova, rain, fireplace or a music box, with rain on top if you want it.
- **photo studio**: upload a pic and make it yours.
  - film looks (gold 200, portra, 1998, noir), grain and a date stamp
  - foil + holo star stickers, or little colourful dots
  - quotes with it-girl energy, in a few text styles (big word, tiny note, photo brackets)
  - polaroid and film frames, plus backgrounds like the zebra clips, lily frame and pink flower
- **the notebook**: write small notes to future you. they stay on your device.
- **polaroid wall**: pin what you make to this month's wall (up to 19). at the end of the month, it turns into a ready-to-post instagram carousel (1080 × 1350).
- **other windows**: sign in and you can make your wall public, pick a @handle and share a link. everyone else's public walls show up here too.

## how it's built

honestly very simple:

- one `index.html` file with plain html, css and js. no framework, no build step.
- photo editing happens on a `<canvas>`, and the radio is the Web Audio API.
- without an account, everything is saved in your browser (IndexedDB + localStorage).
- logins and shared walls use [Supabase](https://supabase.com) (Google or email magic link). pins are protected with row level security, and photos live in a private storage bucket per user.
- hosted on Netlify by dragging and dropping the folder.

```
index.html          the whole site
privacy.html        privacy page
supabase/schema.sql tables, policies and storage rules
media/              demo video + gif
```

## run it yourself

1. download the repo and open `index.html` in a browser. that's it, everything except logins works offline.
2. for logins, make a Supabase project, run `supabase/schema.sql` in the SQL editor, and put your project URL + publishable key in `LW_CONFIG` near the bottom of `index.html`.

the publishable key in the file is meant to be public. row level security is what keeps everyone's stuff private.

## a note on the backgrounds

the background images (zebra, lilies, pink flower) are from my pinterest saves and aren't mine. please don't reuse them. if you own one and want it taken down, open an issue and i'll swap it out.

---

open daily · made slowly ♡
