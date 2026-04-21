//
//  FirebaseManager.swift
//  MyFirstCloud
//

import FirebaseFirestore

/// Hanterar alla anrop mot Firestore. Fyll i enligt README (async/await).
final class FirebaseManager {

    private let db = Firestore.firestore()

    /// Hämtar alla dokument i kollektionen `notes` och gör om dem till `CloudNote`.
    func fetchNotes() async -> [CloudNote] {
        do {
            let snapshot = try await db.collection("notes").getDocuments()
            return snapshot.documents.compactMap { try? $0.data(as: CloudNote.self) }
        } catch {
            print("fetchNotes error: \(error)")
            return []
        }
    }

    /// Sparar en ny anteckning som ett nytt dokument i kollektionen `notes`.
    func saveNote(text: String) async {
        do {
            try await db.collection("notes").addDocument(data: ["text": text])
        } catch {
            print("saveNote error: \(error)")
        }
    }
}
