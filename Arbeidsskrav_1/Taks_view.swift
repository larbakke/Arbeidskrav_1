import SwiftUI

struct TaskView: View {
    @Binding var task: Task
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(task.title)
                .font(.largeTitle)
                .bold()
            
            Text(task.description)
                .font(.body)
            
            Text("Frist: \(task.dueDate, formatter: dateFormatter)")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Status:")
                    .font(.headline)
                
                Picker("Status", selection: $task.status) {
                    ForEach(Status.allCases, id: \.self) { status in
                        Text(status.rawValue).tag(status)
                    }
                }
                .pickerStyle(.segmented)
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Oppgave")
    }
}
