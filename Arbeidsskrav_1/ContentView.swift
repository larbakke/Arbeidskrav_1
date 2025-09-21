import SwiftUI


struct ContentView: View {
    @State private var tasks: [Task] = []
    
    
    @State private var showingAddTask = false
        
        var body: some View {
            NavigationView {
                ZStack(alignment: .bottomTrailing) {
                    if tasks.isEmpty {
                        NoDataWidget()
                    } else {
                        List {
                            ForEach($tasks) { $task in
                                NavigationLink(destination: TaskView(task: $task)) {
                                    TaskWidget(task: task)
                                }
                                .listRowSeparator(.hidden)
                            }
                        }
                        .listStyle(.plain)
                    }
                    
                    AddTaskButton(showingAddTask: $showingAddTask)
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskView { newTask in
                    tasks.append(newTask)
                }
            }
        }
}


#Preview {
    ContentView()
}
