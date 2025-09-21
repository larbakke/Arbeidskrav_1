//
//  helpers.swift
//  Arbeidsskrav_1
//
//  Created by Lars Bakke on 21/09/2025.
//

import SwiftUI
import Foundation

public let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    return formatter
}()

func statusColor(_ status: Status) -> Color {
    switch status {
    case .notStarted: return .red
    case .inProgress: return .blue
    case .completed: return .green
    }
}
