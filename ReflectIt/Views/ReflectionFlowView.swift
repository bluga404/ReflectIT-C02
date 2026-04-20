//
//  ReflectionFlowView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 26/04/26.
//

import SwiftUI

// MARK: - ReflectionFlowView

/// A 5-step guided reflection journey pushed from ``ThirdScreen``.
///
/// All five steps live inside this single view, driven by `currentStep`.
/// Using one view avoids threading `@Binding` values through five separate
/// `NavigationLink` destinations.
///
/// ## Step overview
/// | # | Title | Input |
/// |---|---|---|
/// | 1 | Saat Teduh | None (opening prayer) |
/// | 2 | Ucapan Syukur | `thankfulText` |
/// | 3 | Refleksi Diri | `reasonText` |
/// | 4 | Pengakuan Diri | `reminderText` |
/// | 5 | Harapan | `actionText` |
///
/// ## Navigation
/// - The navigation bar title reads **"langkah X dari 5"**.
/// - On **Step 1** the default back chevron is shown, returning to ``ThirdScreen``.
/// - On **Steps 2–5** the default back button is hidden and replaced by a
///   custom chevron that decrements `currentStep` instead of popping the stack.
///
/// ## Save flow
/// Tapping "Selesai" on Step 5 creates a ``JournalItem`` from all collected
/// text, appends it to ``JournalStore``, then calls `dismissToRoot()` to
/// jump directly back to ``FirstScreen``.
struct ReflectionFlowView: View {

    // MARK: - Input (from ThirdScreen)

    /// The emotion the user chose on ``SecondScreen``.
    let selectedEmoji: EmojiItem?

    /// Bible verse reference embedded in the Step 3 prompt and saved in
    /// ``JournalItem``.
    let verse: String

    /// Worship song title saved in ``JournalItem``.
    let song: String

    // MARK: - Environment

    /// Shared journal store — new entry is appended when Step 5 is completed.
    @Environment(JournalStore.self) private var journalStore

    /// Resets the navigation stack to ``FirstScreen`` after saving.
    @Environment(\.dismissToRoot) private var dismissToRoot

    // MARK: - Step state

    /// The currently displayed step (1–5).
    @State private var currentStep = 1

    /// `true` when the user is advancing forward; used to flip the slide
    /// transition direction when going back.
    @State private var goingForward = true

    // MARK: - Text inputs

    /// Step 2 — Ucapan Syukur: what the user is grateful for today.
    @State private var thankfulText = ""

    /// Step 3 — Refleksi Diri: reflection on the day and the verse.
    @State private var reasonText = ""

    /// Step 4 — Pengakuan Diri: daily shortcomings to address.
    @State private var reminderText = ""

    /// Step 5 — Harapan: hopes and worries to surrender to God.
    @State private var actionText = ""

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Scrollable step card
            // Wrapped in ScrollView so very long text fields don't clip.
            ScrollView {
                stepContent
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 12)
                    // Assigning currentStep as the identity forces SwiftUI to
                    // treat each step as a brand-new view, triggering the
                    // slide+fade transition defined below.
                    .id(currentStep)
                    .transition(
                        .asymmetric(
                            insertion: .move(
                                edge: goingForward ? .trailing : .leading
                            ).combined(with: .opacity),
                            removal: .move(
                                edge: goingForward ? .leading : .trailing
                            ).combined(with: .opacity)
                        )
                    )
            }

            // MARK: Bottom button
            // "Selanjutnya" for steps 1–4, "Selesai" on step 5.
            Button(action: handleButtonTap) {
                Text(currentStep < 5 ? "Selanjutnya" : "Selesai")
                    .font(.headline.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.primaryButtonAndText.gradient)
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
        }
        .navigationTitle("langkah \(currentStep) dari 5")
        .navigationBarTitleDisplayMode(.inline)
        // On Step 1 the system back button is visible (returns to ThirdScreen).
        // On Steps 2–5 it is hidden and replaced by the custom toolbar button.
        .navigationBarBackButtonHidden(currentStep > 1)
        .toolbar {
            if currentStep > 1 {
                ToolbarItem(placement: .topBarLeading) {
                    // Custom back button that decrements the step counter
                    // instead of popping the NavigationStack.
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            goingForward = false
                            currentStep -= 1
                        }
                    } label: {
                        Image(systemName: "chevron.left")
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }

    // MARK: - Step content

    /// Returns the appropriate ``ReflectionStepCard`` for `currentStep`.
    @ViewBuilder
    private var stepContent: some View {
        switch currentStep {
        case 1:
            // Step 1 has no text input — just an opening prayer paragraph.
            ReflectionStepCard(
                title: "Saat Teduh",
                englishSubtitle: "Put Self in God Presence",
                prompt:
                    "Tuhan, saat ini aku mengambil waktu sejenak untuk hadir di hadapan-Mu dan melakukan refleksi rohani tentang perasaanku",
                textBinding: nil,
                placeholder: nil
            )
        case 2:
            ReflectionStepCard(
                title: "Ucapan Syukur",
                englishSubtitle: "Give Thanks to God",
                prompt: "Hal baik apa yang terjadi hari ini yang ingin kamu syukuri?",
                textBinding: $thankfulText,
                placeholder:
                    "Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah..."
            )
        case 3:
            // The verse reference is interpolated into both the prompt and
            // the placeholder so the user sees its context immediately.
            ReflectionStepCard(
                title: "Refleksi Diri",
                englishSubtitle: "Review the day attending to God's presence",
                prompt:
                    "Kejadian apa yang kamu alami hari ini? Dan apa menurutmu makna (\(verse)) pada kejadian tersebut?",
                textBinding: $reasonText,
                placeholder:
                    "Hari ini aku merasa... Melalui \(verse), aku diingatkan untuk..."
            )
        case 4:
            ReflectionStepCard(
                title: "Pengakuan Diri",
                englishSubtitle: "Attend to daily shortcomings",
                prompt: "Apa kekurangan atau kesalahan hari ini yang ingin kamu perbaiki?",
                textBinding: $reminderText,
                placeholder: "Aku merasa terlalu cepat puas/senang/sedih. Harusnya aku..."
            )
        case 5:
            ReflectionStepCard(
                title: "Harapan",
                englishSubtitle: "Invite God to be with you tomorrow",
                prompt:
                    "Apa harapan atau kekhawatiranmu untuk esok yang ingin kamu serahkan pada-Nya?",
                textBinding: $actionText,
                placeholder:
                    "Aku menyerahkan rasa cemas ini dan percaya Tuhan akan mengisi setiap..."
            )
        default:
            EmptyView()
        }
    }

    // MARK: - Actions

    /// Advances to the next step, or saves the journal entry and returns
    /// to ``FirstScreen`` if already on step 5.
    private func handleButtonTap() {
        if currentStep < 5 {
            withAnimation(.easeInOut(duration: 0.25)) {
                goingForward = true
                currentStep += 1
            }
        } else {
            // Build the immutable JournalItem from all collected text.
            let item = JournalItem(
                emotion: selectedEmoji?.emojiName ?? "",
                verse: verse,
                song: song,
                thankfulText: thankfulText,
                reasonText: reasonText,
                reminderText: reminderText,
                actionText: actionText
            )
            // Persist to the shared store (FirstScreen observes this).
            journalStore.journals.append(item)
            // Signal FirstScreen to reset its NavigationPath, which reliably
            // pops all pushed views back to the root regardless of whether
            // they were pushed via value-based or closure-based NavigationLinks.
            journalStore.popToRoot = true
        }
    }
}

// MARK: - ReflectionStepCard

/// The content card displayed on each step of ``ReflectionFlowView``.
///
/// Contains:
/// - A large Indonesian step title
/// - A small italic English subtitle
/// - A guiding prompt paragraph
/// - An optional multi-line `TextField` (Steps 2–5 only)
///
/// The card uses the system background and a light-gray border so it
/// adapts to both light and dark mode automatically.
private struct ReflectionStepCard: View {

    // MARK: Input

    /// The Indonesian step name (e.g. "Saat Teduh").
    let title: String

    /// The English step description shown in small italic below the title.
    let englishSubtitle: String

    /// The guiding question or devotional paragraph for this step.
    let prompt: String

    /// A binding to the user's text. `nil` for Step 1 (no input required).
    let textBinding: Binding<String>?

    /// The placeholder shown inside the text field.
    let placeholder: String?

    // MARK: Body

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // Title + English subtitle
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.largeTitle.bold())
                    .foregroundColor(.primary)

                Text(englishSubtitle)
                    .font(.caption)
                    .italic()
                    .foregroundColor(.secondary)
            }

            // Guiding prompt
            Text(prompt)
                .font(.body)
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            // Text field — present for Steps 2–5, absent for Step 1.
            if let binding = textBinding, let ph = placeholder {
                TextField(ph, text: binding, axis: .vertical)
                    .lineLimit(4...8)
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.secondarySystemBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
        )
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        ReflectionFlowView(
            selectedEmoji: EmojiItem.allEmojis.first,
            verse: "Mazmur 118:18",
            song: "Pelangi Kasihmu"
        )
        .environment(JournalStore())
    }
}
