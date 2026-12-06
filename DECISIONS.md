# ReflectIT decisions

One line per decision, with the reason. Newest section last.
Status: **Decided**, **Open**, or **Later**.

## Launch plan (App Store)

| # | Topic | Decision | Reason | Status |
|---|---|---|---|---|
| 1 | Where journals live | On the phone only | Private, simple, and the privacy label can say no data collected | Decided |
| 2 | Bible text | ALKITAB (TB) © LAI 1974, with written permission from LAI | Apple can ask for proof | Decided |
| 3 | Devices | iPhone only in version 1 | Layouts are made for phones; iPad needs more work and screenshots | Decided |
| 4 | App lock | None in version 1; first item of the next update | Keeps version 1 small | Decided |
| 5 | Songs | The song card is hidden in version 1 (`AppFeatures.showSong = false`, set by the owner in commit 095d44c). The code that picks a random song from `SongService` stays, so turning it on later is one switch. Per-emotion lists come later. | Songs are not matched to feelings yet | Decided (changed from "random song" to "hidden") |
| 6 | Privacy policy | English and Indonesian, on GitHub Pages; link on the home screen | Apple needs a public link and one inside the app | Decided |
| 7 | Apple account | Paid account | Needed to submit | Decided |
| 8 | Testing | TestFlight with 5 to 10 people for about a week, including one older small phone | Real people find different bugs | Decided |
| 9 | Name | ReflectIT everywhere users see it | Consistent spelling | Decided |

## Design: look and feel

| # | Topic | Decision | Reason | Status |
|---|---|---|---|---|
| 10 | Emoji picker, first version | 2x2 cards; one-column cards at accessibility text sizes | Clear, large touch targets | Decided, replaced by 15 |
| 11 | Typography | New York (serif) for titles, verses, songs and journal text; SF for labels, notes and buttons; styles in `AppFont.swift` | Calm, devotional, readable in Indonesian | Decided, built |
| 12 | Why the app feels flat | It *feels* flat: nothing happens after you finish. It is not only the look. | Paint on an empty app does not help | Decided |
| 13 | Reference look | Soft color wash, glass cards, one friendly face, serif titles | From the first reference picture | Decided |
| 14 | Home screen with no reflections | A calm face with closed eyes, grey (#C9CED3) with an outline in the app's main color. "Ambil waktu sejenak", a short text, one button "Mulai Refleksi". The face breathes slowly; it stays still with Reduce Motion. | One clear invitation. The face changed from blue to grey because blue looked like Sedih. | Built |
| 15 | Emotion picker, second version | Option A: one big face that changes color and mouth, plus a row of 4 small faces to tap. Four separate feelings, not a sliding scale. Starts calm with "Pilih perasaanmu"; Next stays off until one is picked. At very large text the row becomes a list. The Takut face looks afraid, not surprised: worried eyebrows, a wavy mouth and a small sweat drop. | Closest to the reference; all choices visible; each feeling picks its own verses | Built |
| 16 | Reflection pages (Saat Teduh to Harapan) | One color for the whole reflection: the pale gradient at the top is the color of the feeling picked on the first screen (Senang yellow, Sedih blue, Takut lilac, Marah coral). The same color is used on the feeling, verse, Saat Teduh and writing screens. **No face or emoji on these pages.** Changed from one color per step, at the user's request. | The page colors felt random; one color keeps the feeling visible all the way through | Built |
| 17 | Writing suggestions | **None.** No AI and no starter chips. The writing steps keep only the prompt card and the text box. | The user said suggestions are not needed; fewer parts, calmer screens | Decided |
| 18 | Verse on Refleksi | One small line under the prompt card: the reference (for example "Roma 14:8") and the first few words. Tap to read the whole verse. Only on the Refleksi step. | The prompt asks about the verse, which was two screens back | Built |
| 19 | Saat Teduh extras | **Removed.** No glowing light and no "Tarik napas… hembuskan…" words. The page is the title and the Saat Teduh card, in the feeling's color. | The user asked to delete them | Built |
| 20 | Daily reminder | Yes. A local notification on the phone at a time the person picks. No server. Needs one new line in the privacy policy (local notifications). The permission pop-up appears when the person turns the reminder on, not at launch. | Brings people back gently | Built; see 22 and 23 |
| 21 | Streak | **No streak.** Deleted. There is no good thing to give for a long streak, and a streak can add pressure. | The user's call | Decided |
| 22 | Where the reminder is set | A small bell on the home screen only. Nothing asks the person. The bell opens a small sheet with only the switch and the time. If iOS notifications are blocked, the sheet says "Nyalakan notifikasi di Pengaturan" with a button to open Settings. Default time 20:00 (proposed). | Fewer parts; no extra screen | Built |
| 23 | Reminder wording | "Ambil waktu sejenak. Ceritakan harimu kepada Tuhan." Default time 20:00. Never shows what the person wrote. | Gentle invitation; matches the home screen | Built |
| 24 | Feeling colors | Senang warm yellow (#f4c542), Sedih soft blue (#8fb8de), Takut lilac (#b9a6e3), Marah soft coral (#f08a6c). The clash with the old per-step colors is gone (see 16). | Warm and calm look kept | Decided |
| 25 | Verse screen ("Firman untukmu") | The top gradient uses the color of the feeling just picked, pale at the top and fading to cream. The verse, song and quiet-time cards stay soft cream with dark text. | The screen answers the person's choice | Built |
| 26 | Saved reflections | Each card in the home list gets a soft tint of its feeling's color (under 20 percent, text stays dark). The detail screen gets the same gradient on top. No streak and no counts. | Looking back shows the feelings as a row of soft colors | Built |
| 27 | Neutral color | The home screen, the reminder sheet, and the feeling screen before a pick use a warm gray (#DDD9D2). It is not close to any feeling color, so every pick shows a clear change. | The old pale blue looked like Sedih | Built |

## Bugs to fix

| # | Bug | Planned fix |
|---|---|---|
| B1 (fixed) | While writing, the keyboard could not be closed by tapping elsewhere. | Tap outside the box closes the keyboard, and dragging down closes it too. A "Selesai" button above the keyboard was tried and removed at the user's request. |

## Open points

- **Rows to take from the reference** (question 3): glass cards, welcome screen. Not fully confirmed.
- **Skipped on purpose**: tab bar, search, bell, community posts, likes, photos of other people. They break "journals stay on the phone".
- **Later**: app lock, iPad, per-emotion songs, iCloud sync, welcome screen. Writing suggestions were dropped (decision 17). Streak was dropped (decision 21).
