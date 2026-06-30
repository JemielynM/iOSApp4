import SwiftUI

struct ContentView: View {

    // Stores the user's list of tasks
    @State private var tasks: [String] = []

    // Stores the text typed by the user
    @State private var newTask = ""

    var body: some View {

        NavigationStack {

            VStack {

                HStack {

                    TextField("Enter a task", text: $newTask)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") {

                        if !newTask.isEmpty {
                            tasks.append(newTask)
                            newTask = ""
                        }

                    }
                }
                .padding()

                List {

                    ForEach(tasks, id: \.self) { task in

                        Text(task)

                    }
                    .onDelete(perform: deleteTask)

                }

            }
            .navigationTitle("Daily Planner")
        }
    }

    // Deletes a task from the list
    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

}

#Preview {
    ContentView()
}
