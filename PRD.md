# PRD - MindBridge Go

## 1. Project Overview
**MindBridge Go** is an AI-powered communication aid designed for individuals with cognitive disabilities (e.g., children with developmental delays or elderly with dementia). It uses on-device Foundation Models to simplify complex language into easy-to-understand terms and provides corresponding visual cues or icons to bridge the communication gap.

## 2. Target Audience
- Individuals with cognitive impairments who struggle with complex sentences.
- Caregivers and family members seeking better ways to communicate.
- Educators in special education settings.

## 3. Key Features (MVP)
- **AI Simplification**: Converts a complex sentence (input via text or speech) into a "Simplified Version" using on-device LLMs.
- **Visual Bridge**: Generates or suggests icons/images based on the simplified text to aid comprehension.
- **Speech Integration**: Uses Text-to-Speech (TTS) to read the simplified message aloud with a clear, friendly voice.
- **Accessibility First**: Optimized for VoiceOver, Dynamic Type, and high-contrast visuals.

## 4. Technical Stack
- **UI**: SwiftUI
- **AI**: Apple Foundation Models (On-device LLM)
- **Accessibility**: Accessibility API
- **Audio**: AVFoundation (TTS)
- **Interaction**: Haptics

## 5. User Story
1. A caregiver enters: "It's time to take your medication so you can feel better and we can go for a walk later."
2. **MindBridge Go** processes this.
3. Output: "Time for medicine. Then, walk outside." + 💊 and 👟 icons.
4. The app speaks the simplified version.

---

# Development Plan

## Phase 1: Scaffolding
- Initialize SwiftUI project structure.
- Set up `Project.swift` or Folder structure for `.swiftpm`.
- Create basic View hierarchy (InputView -> ResultView).

## Phase 2: AI Integration
- Integrate `FoundationModels` framework.
- Implement the simplification logic using `@Generable` structs.
- Add error handling for offline inference.

## Phase 3: UI & UX
- Design the "Simplification Card" UI.
- Integrate SF Symbols or a basic icon set for visual cues.
- Add Speech synthesis (TTS) feedback.

## Phase 4: Refinement
- Implement Haptics for successful interactions.
- Final Accessibility audit (VoiceOver labels, etc.).
- Prepare for Swift Student Challenge 2026 (.swiftpm package).
