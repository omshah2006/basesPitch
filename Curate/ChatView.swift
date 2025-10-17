//
//  ChatView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct ChatMessage: Identifiable, Equatable, Codable {
    enum Role: String, Codable { case user, assistant }
    let id: UUID
    let role: Role
    let text: String

    init(id: UUID = UUID(), role: Role, text: String) {
        self.id = id
        self.role = role
        self.text = text
    }
}

struct ChatView: View {
    @State private var messages: [ChatMessage] = [
        ChatMessage(role: .assistant, text: "Hi! I’m your stylist. What’s the occasion today?"),
        ChatMessage(role: .user, text: "Casual dinner with friends."),
        ChatMessage(role: .assistant, text: "Nice. Try dark jeans, a clean white tee, and casual sneakers."),
        ChatMessage(role: .user, text: "It might get chilly later."),
        ChatMessage(role: .assistant, text: "Bring a lightweight jacket or cardigan to layer on top.")
    ]
    @State private var draft: String = ""

    var body: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Assistant")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 2)

                VStack(spacing: 10) {
                    ScrollViewReader { proxy in
                        ScrollView(.vertical) {
                            LazyVStack(alignment: .leading, spacing: 8) {
                                ForEach(messages) { message in
                                    HStack {
                                        if message.role == .assistant {
                                            bubble(message.text, isUser: false)
                                            Spacer(minLength: 20)
                                        } else {
                                            Spacer(minLength: 20)
                                            bubble(message.text, isUser: true)
                                        }
                                    }
                                    .id(message.id)
                                }
                            }
                        }
                        .scrollIndicators(.visible)
                        .onChange(of: messages.count) { _ in
                            if let lastId = messages.last?.id {
                                withAnimation { proxy.scrollTo(lastId, anchor: .bottom) }
                            }
                        }
                    }
                    .frame(height: 280)
                }
            }

            HStack(alignment: .bottom, spacing: 10) {
                TextField("Type a message", text: $draft, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(1...4)
                Button(action: send) {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 16, weight: .semibold))
                }
                .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .cardStyle()
    }

    private func bubble(_ text: String, isUser: Bool) -> some View {
        Text(text)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isUser ? BrandTheme.primary.opacity(0.2) : .gray.opacity(0.2))
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private func send() {
        let trimmed = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        messages.append(ChatMessage(role: .user, text: trimmed))
        draft = ""
        respond(to: trimmed)
    }

    private func respond(to text: String) {
        // Simple, on-device canned logic for demo purposes
        let lower = text.lowercased()
        var reply = "Got it. For a casual day, try jeans, a tee, and sneakers."
        if lower.contains("rain") || lower.contains("wet") {
            reply = "It might rain. Consider a waterproof jacket and boots."
        } else if lower.contains("hot") || lower.contains("warm") || lower.contains("sunny") {
            reply = "Go light: breathable top, shorts, and sunglasses."
        } else if lower.contains("cold") || lower.contains("chilly") {
            reply = "Layer up with a sweater and coat, plus warm boots."
        } else if lower.contains("formal") || lower.contains("interview") {
            reply = "A blazer with dress pants and loafers would work nicely."
        }
        messages.append(ChatMessage(role: .assistant, text: reply))
    }
}

#Preview {
    ChatView()
}


