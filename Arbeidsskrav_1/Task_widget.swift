import SwiftUI

struct TaskWidget: View {
    let task: Task
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(task.title)
                .font(.headline)
                .foregroundColor(.primary)
            
            
            HStack {
                Text("Frist: \(task.dueDate, formatter: dateFormatter)")
                    .font(.caption)
                
                Spacer()
                
                Text(task.status.rawValue)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(statusColor(task.status).opacity(0.2))
                    .foregroundColor(statusColor(task.status))
                    .clipShape(Capsule())
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}


