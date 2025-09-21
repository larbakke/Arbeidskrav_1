//
//  todo_model.swift
//  Arbeidsskrav_1
//
//  Created by Lars Bakke on 21/09/2025.
//

import Foundation

struct Task: Identifiable {
 let id = UUID()
 let title: String
 let description: String
 let dueDate: Date
 var status: Status
}

enum Status: String, CaseIterable {
    case notStarted = "Ikke startet"
    case inProgress = "Pågår"
    case completed = "Fullført"
}
