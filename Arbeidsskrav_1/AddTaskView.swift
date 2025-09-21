//
//  AddTaskView.swift
//  Arbeidsskrav_1
//
//  Created by Lars Bakke on 21/09/2025.
//

import SwiftUI

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var dueDate: Date = Date()
    @State private var status: Status = .notStarted
    
    var onSave: (Task) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                // title og descrip
                Section(header: Text("Detaljer")) {
                    HStack {
                        Image(systemName: "textformat")
                        TextField("Tittel", text: $title)
                    }
                    
                    
                    HStack {
                        Image(systemName: "square.and.pencil")
                        TextField("Beskrivelse", text: $description)
                    }
                }
                
                // deadline
                Section(header: Text("Frist")) {
                    HStack {
                        Image(systemName: "calendar")
                        DatePicker("", selection: $dueDate, displayedComponents: .date)
                            .labelsHidden()
                        Spacer()
                    }
                }
                
                // status
                Section(header: Text("Status")) {
                    VStack(alignment: .leading) {
                        Picker("Velg status", selection: $status) {
                            ForEach(Status.allCases, id: \.self) { status in
                                Text(status.rawValue).tag(status)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                }
            }
            .navigationTitle("Ny oppgave")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Avbryt") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lagre") {
                        let newTask = Task(
                            title: title,
                            description: description,
                            dueDate: dueDate,
                            status: status
                        )
                        onSave(newTask)
                        dismiss()
                    }
                    .disabled(title.isEmpty || description.isEmpty)
                }
            }
        }
    }
}

