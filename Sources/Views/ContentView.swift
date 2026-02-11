import SwiftUI

struct ContentView: View {
    @State private var inputText = ""
    @State private var simplifiedText = ""
    @State private var isProcessing = false

    private let service = SimplificationService()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    inputSection
                    simplifyButton
                    if !simplifiedText.isEmpty {
                        resultSection
                    }
                }
                .padding()
            }
            .navigationTitle("MindBridge Go")
        }
    }

    // MARK: - Input Section

    private var inputSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Complex Sentence", systemImage: "text.bubble")
                .font(.headline)

            TextEditor(text: $inputText)
                .frame(minHeight: 120)
                .padding(8)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.secondary.opacity(0.3))
                )
                .accessibilityLabel("Enter a complex sentence to simplify")
        }
    }

    // MARK: - Simplify Button

    private var simplifyButton: some View {
        Button {
            simplify()
        } label: {
            HStack {
                if isProcessing {
                    ProgressView()
                        .tint(.white)
                } else {
                    Image(systemName: "brain.head.profile")
                }
                Text(isProcessing ? "Simplifying..." : "Simplify")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? Color.gray : Color.indigo)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isProcessing)
        .accessibilityLabel("Simplify sentence")
        .accessibilityHint("Converts the complex sentence into simpler language")
    }

    // MARK: - Result Section

    private var resultSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Simplified", systemImage: "text.badge.checkmark")
                .font(.headline)
                .foregroundStyle(.indigo)

            Text(simplifiedText)
                .font(.title3)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.indigo.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .accessibilityLabel("Simplified result: \(simplifiedText)")
        }
    }

    // MARK: - Actions

    private func simplify() {
        isProcessing = true
        Task {
            let result = await service.simplify(inputText)
            simplifiedText = result
            isProcessing = false
        }
    }
}

#Preview {
    ContentView()
}
