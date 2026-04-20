//
//  FirstScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

// MARK: - FirstScreen

struct FirstScreen: View {

    // MARK: - Environment
    @Environment(JournalStore.self) private var journalStore
    @State private var navigationPath = NavigationPath()

    // MARK: - Body

    var body: some View {

        // MARK: Navigation Stack
        NavigationStack(path: $navigationPath) {
            VStack {

                // Top spacing to clear the status bar area.
                Spacer()
                    .frame(height: 20)

                // MARK: Title
                VStack(alignment: .leading) {
                    Text("ReflectIT")
                        .font(.system(.largeTitle, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                // MARK: Reflection History
                if journalStore.journals.isEmpty {

                    // Empty state — no reflections saved yet.
                    VStack {
                        Spacer()
                        Text("Belum ada refleksi")
                            .font(.body)
                            .italic()
                            .foregroundColor(Color.gray)
                            .multilineTextAlignment(.center)
                        Spacer()
                    }

                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(journalStore.journals.reversed()) { item in
                                JournalHistoryCardView(item: item)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }

                // MARK: Add Reflection Button
                HStack {
                    Spacer()
                    NavigationLink {
                        SecondScreen()
                    } label: {
                        Image(systemName: "plus")
                            .foregroundColor(.white)
                            .font(.title2.bold())
                            .frame(width: 56, height: 56)
                            .background(Color.primaryButtonAndText.gradient)
                            .clipShape(Circle())
                            .shadow(
                                color: Color.primaryButtonAndText.opacity(0.4), radius: 8, x: 0,
                                y: 4)
                    }
                }
                .padding(.trailing, 24)
                .padding(.bottom, 8)

            }
            .padding(.horizontal)
        }
        .environment(\.dismissToRoot) { navigationPath = NavigationPath() }
        .onChange(of: journalStore.popToRoot) { _, shouldPop in
            if shouldPop {
                navigationPath = NavigationPath()
                journalStore.popToRoot = false
            }
        }
    }
}

#Preview {
    FirstScreen()
        .environment(JournalStore())
}
