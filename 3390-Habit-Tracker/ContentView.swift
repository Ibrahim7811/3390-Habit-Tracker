//
//  ContentView.swift
//  3390-Habit-Tracker
//
//  Created by Ibrahim Alhumaidi on 9/18/25.
//

import SwiftUI

struct Habit: Identifiable {
    var id = UUID()
    var habit: String
    var date: Date
}

struct ContentView: View {
    @State private var habits: [Habit] = [] // Created Tabel for Habits
    @State private var newHabit: String = ""
    
    private var dateFormatter: DateFormatter{
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter
    }
    var body: some View {
        VStack(spacing: 20) {

            Text("Habit List") // Title of Table
                .font(.title)
                .bold()
            
            HStack {
                Text("Habit")
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("Date")
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            Divider()
            
            ForEach(habits) { habit in
                HStack {
                    Text(habit.habit)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(dateFormatter.string(from: habit.date))
                    
                }
            }
            Spacer().frame(height: 20)
            
            HStack{
                Text("Habit:")
                TextField("Enter Habit", text: $newHabit).textFieldStyle(RoundedBorderTextFieldStyle())
                
                Button("Add") {
                    if !newHabit.isEmpty {
                        let newEntry = Habit(habit: newHabit, date: Date())
                        habits.append(newEntry)
                        newHabit = ""
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(Color(.systemBlue))
                .foregroundColor(.white)
                .cornerRadius(8)
            }
        }
    }
    }

#Preview {
    ContentView()
}
