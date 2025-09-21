//
//  AddTaskButton.swift
//  Arbeidsskrav_1
//
//  Created by Lars Bakke on 21/09/2025.
//


import SwiftUI

struct AddTaskButton: View {
    @Binding var showingAddTask: Bool
    
    var body: some View {
        Button(action: { showingAddTask = true }) {
            Image(systemName: "plus")
                .font(.title)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .clipShape(Circle())
                .shadow(radius: 4)
        }
        .padding()
    }
}
