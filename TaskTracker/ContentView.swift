//
//  ContentView.swift
//  TaskTracker
//
//  Created by Harshith on 24/05/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var taskCount: Int = 0
    @Query private var tasks: [Task]
    @Environment(\.modelContext) private var modelContext
    @State private var taskTitle: String = ""
    var body: some View {
        VStack {
            Text("Task Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom)
            
            HStack {
                TextField("Task Title", text: $taskTitle)
                    .textFieldStyle(.roundedBorder)
                
                Button("Add Task") {
                    addTask()
                }
                .buttonStyle(.borderedProminent)
                .disabled(taskTitle.isEmpty)
                    
                    
            }
            
            List{
                ForEach(tasks) {task in
                    HStack {
                        Text(task.title)
                            .strikethrough(task.isCompleted)
                        
                        Image(systemName: task.isCompleted ? "checkmark.seal.fill" : "circlebadge")
                    }
                    .onTapGesture {
                        toggleTaskComplete(task)
                    }
                }
                .onDelete(perform: deleteTask)
            }
            
        }
        .padding()
    }
    
    private func addTask() {
        let newTask = Task(title: taskTitle)
        modelContext.insert(newTask)
        taskTitle = ""
    }
    
    private func toggleTaskComplete(_ task: Task) {
        task.isCompleted.toggle()
    }
    private func deleteTask(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(tasks[index])
        }
    }
    
}

#Preview {
    ContentView()
}
