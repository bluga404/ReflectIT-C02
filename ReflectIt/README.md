# ReflectIt

A guided spiritual reflection app built with SwiftUI for iOS.  
ReflectIt helps users identify their current emotion, receive a scripture verse and worship song, and then write a structured prayer-based journal entry — all in a calm, focused three-screen flow.

---

## Table of Contents

1. [App Overview](#app-overview)
2. [Screen Flow](#screen-flow)
3. [Architecture](#architecture)
4. [Data Flow](#data-flow)
5. [File Structure](#file-structure)
6. [Gestalt Theory Implementations](#gestalt-theory-implementations)

---

## App Overview

| Attribute | Detail |
|---|---|
| Platform | iOS |
| Framework | SwiftUI |
| State management | `@Observable` + SwiftUI Environment |
| Language | Swift |
| UI Language | Indonesian (Bahasa Indonesia) |

ReflectIt guides the user through three steps:

1. **Select an emotion** — choose from seven emotion cards that expand to reveal a guiding description.
2. **Receive resources** — view a curated Bible verse and worship song matched to the session.
3. **Write a reflection** — complete a five-paragraph guided prayer journal and save it.

Saved reflections appear as history cards on the home screen. Tapping any card opens a read-only summary of that session.

---

## Screen Flow

```
ReflectItApp
    └── ContentView
            └── FirstScreen  ← NavigationStack root (owns NavigationPath)
                    │
                    ├── [empty state]  "Belum ada refleksi"
                    │
                    ├── [history cards]  JournalHistoryCardView (×N)
                    │       └── sheet → JournalSummaryModalView
                    │
                    └── NavigationLink (+)
                            └── SecondScreen
                                    └── NavigationLink (Selanjutnya)
                                            └── ThirdScreen
                                                    └── sheet → JournalingModalView
                                                    └── Button (Selesai) → dismissToRoot()
```

> **Key design decision:** `FirstScreen` owns the single `NavigationStack`.  
> `SecondScreen` and `ThirdScreen` do **not** create their own stacks — they inherit the parent stack.  
> This means `ThirdScreen` can call `dismissToRoot()` to pop the entire stack back to `FirstScreen` in one step, skipping `SecondScreen`.

---

## Architecture

### State Management

The app uses two complementary state mechanisms:

| Mechanism | Used for |
|---|---|
| `@State` (local) | Per-screen UI state (selected card, text field values, modal visibility) |
| `@Observable` + `@Environment` | Cross-screen shared data (`JournalStore`) |

### JournalStore — Single Source of Truth

```swift
@Observable
class JournalStore {
    var journals: [JournalItem] = []
}
```

- Created once in `ReflectItApp` as `@State private var journalStore = JournalStore()`.
- Injected into the entire view hierarchy via `.environment(journalStore)`.
- Any view accesses it with `@Environment(JournalStore.self) private var journalStore`.
- Because it is `@Observable`, SwiftUI automatically re-renders every view that reads `journals` the moment a new entry is appended — no manual notification needed.

### Navigation — Custom `dismissToRoot` Environment Action

Normal `dismiss()` only pops **one** level. To jump from `ThirdScreen` all the way back to `FirstScreen`, a custom `EnvironmentKey` is used:

```swift
// Definition (NavigationEnvironment.swift)
extension EnvironmentValues {
    var dismissToRoot: () -> Void { ... }
}

// Injection (FirstScreen.swift)
NavigationStack(path: $navigationPath) { ... }
    .environment(\.dismissToRoot) { navigationPath = NavigationPath() }

// Consumption (ThirdScreen.swift)
@Environment(\.dismissToRoot) private var dismissToRoot
Button("Selesai") { dismissToRoot() }
```

Resetting `NavigationPath` to empty instantly collapses the full navigation stack back to the root.

---

## Data Flow

### Emotion selection → Journal entry

```
SecondScreen
  selectedCardIndex (Int?)
       │  .onChange
       ▼
  selectedEmoji (EmojiItem?)          ← resolved from EmojiItem.allEmojis[index]
       │  NavigationLink
       ▼
ThirdScreen(selectedEmoji:)
       │  .sheet
       ▼
JournalingModalView(emotion: selectedEmoji?.emojiName, verse:, song:, ...)
       │  onSave closure
       ▼
  JournalItem(emotion:, verse:, song:, thankfulText:, ...)
       │  journalStore.journals.append(newItem)
       ▼
JournalStore.journals                 ← observed by FirstScreen
       │  ForEach
       ▼
JournalHistoryCardView (×N)
       │  .sheet
       ▼
JournalSummaryModalView               ← read-only
```

### EmojiItem — Single source of truth for emotion data

All views reference `EmojiItem.allEmojis` (a static array on the model) instead of maintaining their own local copies. This guarantees that the integer index used by `SecondScreen` and the rendered card in `ExpandingCardListView` always refer to the exact same element.

---

## File Structure

```
ReflectIt/
├── ReflectItApp.swift              Entry point. Creates and injects JournalStore.
├── ContentView.swift               Root container. Renders FirstScreen.
│
├── Model/
│   ├── EmojiModel.swift            EmojiItem struct + EmojiItem.allEmojis static array.
│   └── JournalModel.swift          JournalItem struct + JournalStore @Observable class.
│
├── Extensions/
│   ├── Color.swift                 Brand color palette (primaryButtonAndText, etc.).
│   └── NavigationEnvironment.swift dismissToRoot custom EnvironmentKey.
│
├── Views/
│   ├── FirstScreen.swift           Home screen. History list. NavigationStack root.
│   ├── SecondScreen.swift          Emotion selection screen.
│   └── ThirdScreen.swift           Resources + journaling screen.
│
└── Components/
    ├── ExpandingCardView.swift         Single collapsible emotion card.
    ├── ExpandingCardListView.swift     Orchestrates the full list of emotion cards.
    ├── JournalingModalView.swift       Five-paragraph guided reflection form (sheet).
    ├── JournalHistoryCardView.swift    Compact history card shown on FirstScreen.
    └── JournalSummaryModalView.swift   Read-only reflection summary (sheet).
```

---

## Gestalt Theory Implementations

Gestalt psychology describes how humans naturally group and perceive visual elements. ReflectIt consciously applies six Gestalt principles to make the UI intuitive without requiring instruction.

---

### 1. Proximity

> *Elements placed close together are perceived as belonging to the same group.*

**Implementation — `JournalHistoryCardView`**

Inside each history card, three pieces of information are stacked with only **4 pt** of vertical spacing between them:

```
19 Apr 2026          ← caption, secondary color
Senang               ← headline, primary color     } 4 pt gap between each
Mazmur 118:18        ← caption, secondary color
```

The tight grouping communicates that these three fields are properties of **one** reflection entry, even though they use different font sizes and colors.

**Implementation — `JournalSummaryModalView`**

Related meta-data (verse + song) are placed together in their own region, separated from the four reflection answers by a `Divider()`. The 24 pt gap between sections and the 8 pt gap within a section signal group membership at two different levels of hierarchy.

**Implementation — `ExpandingCardListView`**

All emotion cards are spaced **20 pt** apart from each other — uniform proximity signals that they belong to the same category (emotion choices), while the equal spacing prevents any one card from appearing more related to its neighbour than the others.

---

### 2. Similarity

> *Elements that look alike are perceived as part of the same group.*

**Implementation — Emotion cards (`ExpandingCardView`)**

Every emotion card shares the same:
- Shape: `RoundedRectangle(cornerRadius: 20)`
- Width: `maxWidth: .infinity`
- Color family: shades of `.primaryButtonAndText`
- Typography: `.system(size: 34, weight: .bold)` for the name

This uniformity signals "these are all selectable options of the same type" without any label needing to say so.

**Implementation — Content cards (`ThirdScreen`)**

The Bible verse card and song card are built with identical structure:
- `RoundedRectangle(cornerRadius: 16)` background at `opacity(0.5)`
- White stroke overlay at `opacity(0.9)`
- Same `HStack` header pattern: SF Symbol icon + bold title text

The journaling card deliberately breaks similarity (full `opacity(0.9)`, solid white stroke) to signal that it is the **primary action**, not just another info card.

**Implementation — `TextField` styling (`JournalingModalView`)**

All four text fields use exactly the same visual treatment (background, corner radius, stroke color and weight). Similarity communicates "these are all the same kind of input" so the user never needs to wonder whether one field works differently from another.

---

### 3. Common Region (Enclosure)

> *Elements enclosed within the same boundary are perceived as a group.*

**Implementation — Card containers**

Every major content unit in the app is wrapped in a `RoundedRectangle` background. The boundary of the shape acts as a visual fence, grouping everything inside it as one logical object:

- `ExpandingCardView` — encloses name, emoji, and description.
- Verse / Song cards (`ThirdScreen`) — each encloses an icon, title, and body text.
- `JournalHistoryCardView` — encloses date, emotion, and verse reference.

**Implementation — Dividers in `JournalingModalView`**

Three `Divider()` lines create four enclosed visual regions within the scroll view, each containing one prompt + one text field. Users naturally perceive each region as a self-contained question to answer before moving to the next.

**Implementation — Left accent bar (`JournalHistoryCardView`)**

The 4 pt wide blue `RoundedRectangle` bar on the left edge of each history card, combined with the card's background fill, forms an implicit left boundary. Together they enclose the content and reinforce the card as a single tappable unit.

---

### 4. Figure / Ground

> *The mind separates a scene into a subject (figure) and a background (ground).*

**Implementation — Semi-transparent cards (`ThirdScreen`)**

The verse and song cards use `Color.primaryButtonAndText.opacity(0.5)`, placing them visually **above** the screen background while still reading as part of the same surface. White text sits unambiguously as figure against the blue ground.

**Implementation — Full-opacity journaling card (`ThirdScreen`)**

At `opacity(0.9)` with a solid white border (lineWidth: 2 vs 1 on the others), the journaling card advances toward the viewer — it appears as the clearest figure on the screen, drawing the eye before the other cards.

**Implementation — Emotion pill (`JournalSummaryModalView`)**

The emotion name is displayed inside a tinted `Capsule` (blue text on a 10%-opacity blue background). This figure treatment isolates the emotion label from the surrounding white background, making it the first element the eye lands on when the sheet opens.

---

### 5. Continuity

> *Elements arranged along a line or curve are perceived as related and guide the eye in a direction.*

**Implementation — Emotion card list (`ExpandingCardListView`)**

Seven cards are laid out in a single vertical column. The eye naturally travels top to bottom through all options — the continuous line of cards creates a scanning flow that ensures the user considers each emotion before selecting.

**Implementation — Five-paragraph structure (`JournalingModalView`)**

The five prayer paragraphs follow a deliberate narrative arc:

```
1. Opening — centre yourself before God
2. Gratitude — what are you thankful for?
3. Emotion — what are you feeling and why?
4. Scripture — what does the verse remind you of?
5. Action — what will you do next?
```

Each paragraph flows into the next. `Divider()` lines act as breathing points rather than hard stops, maintaining the sense of a continuous, unbroken prayer journey rather than a disconnected form.

**Implementation — History list (`FirstScreen`)**

Entries in `LazyVStack` are laid out newest-first in a single vertical column, creating a chronological timeline. The eye reads downward through history naturally, the same way one reads a journal or diary.

---

### 6. Prägnanz (Law of Simplicity)

> *The mind perceives ambiguous or complex images in the simplest form possible. Good design removes unnecessary complexity.*

**Implementation — Collapsed emotion cards**

When not selected, an emotion card collapses to just its name on a 77 pt tall pill. All complexity (emoji, description, color detail) is hidden until the user explicitly requests it with a tap. The user is never overwhelmed by seven fully-expanded cards at once.

**Implementation — SF Symbols icons**

Every icon in the app is drawn from SF Symbols:

| Symbol | Location | Meaning |
|---|---|---|
| `book.closed.fill` | ThirdScreen, SummaryModal | Bible verse |
| `music.note` | ThirdScreen, SummaryModal | Worship song |
| `pencil.and.list.clipboard` | ThirdScreen | Journaling |
| `face.smiling` | SummaryModal | Emotion |
| `chevron.right` | HistoryCard | More detail available |
| `plus` | FirstScreen | Start a new reflection |
| `xmark` / `checkmark` | Modal toolbar | Cancel / Save |

System icons require zero learning curve — their meaning is universally understood, so interface labels can be minimal.

**Implementation — Consistent corner radius vocabulary**

The app uses only three corner radius values:

| Value | Applied to |
|---|---|
| `20` | Emotion cards, primary action buttons |
| `16` | Content cards (verse, song, journaling) |
| `14` | History cards |
| `10` | Text fields |

A small, deliberate vocabulary of radii creates visual rhythm without demanding conscious attention.

---

### 7. Focal Point

> *One element that stands out from its surroundings captures attention first.*

**Implementation — "+" button (`FirstScreen`)**

On an otherwise text-and-card screen, the blue gradient circular button in the bottom-right corner is the only element using the full-saturation primary brand color with a gradient fill and drop shadow. It becomes the immediate focal point, communicating the primary action without any surrounding label.

**Implementation — Journaling card vs. info cards (`ThirdScreen`)**

| Card | Opacity | Border width |
|---|---|---|
| Bible verse | 0.5 | 1 pt |
| Song | 0.5 | 1 pt |
| Journaling (CTA) | 0.9 | 2 pt |

The higher opacity and thicker border pull the journaling card forward visually, establishing it as the screen's focal point and primary call-to-action.

**Implementation — Expanded emotion card (`ExpandingCardView`)**

When a card is selected it switches from `opacity(0.5)` to the full `primaryButtonAndText` color and gains 10 pt less horizontal padding than its collapsed siblings (padding shrinks from 20 to 10). The result is a card that is simultaneously wider, brighter, and taller — three simultaneous signals that ensure it is unmistakably the focal point of the list.
