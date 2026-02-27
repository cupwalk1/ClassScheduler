import SwiftUI
import SwiftData

struct DayClassesView: View {
    @State var weekday: Int
    var dayName: String
    @State private var showAddClass: Bool = false
    @State private var newClassName = ""
    @State private var startHour = 8
    @State private var startMinute = 0
    @State private var endHour = 8
    @State private var endMinute = 50
    
    @Environment(\.modelContext) private var context
    @Query(sort: \ClassBlock.startHour) private var classes: [ClassBlock]
    
    var body: some View {
        VStack {
            List {
                
                ForEach(classes.filter { $0.weekday == weekday }) { classBlock in
                    HStack {
                        Text(classBlock.name)
                        Spacer()
                        let startHour = classBlock.startHour
                        let startMinute = classBlock.startMinute
                        let endHour = classBlock.endHour
                        let endMinute = classBlock.endMinute
                        Text("\(startHour):\(String(format: "%02d", startMinute)) - \(endHour):\(String(format: "%02d", endMinute))")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }

            }
        }
        .padding()
        .sheet(isPresented: $showAddClass) {
            AddAClassView(isPresented: $showAddClass, weekday: $weekday)
            .presentationDetents([.medium])
            .presentationSizing(.form)
        }
        
        
        
        Button(action: {
            
            showAddClass.toggle()
            
        }) {
            Text("Add Class")
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
        }
    }
}

