import SwiftUI
import SwiftData

struct ScheduleSetupView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \ClassBlock.startHour) private var classes: [ClassBlock]
    @State var showAddClass: Bool = false
    @State var weekdayToOpen: Int = 0
    // Weekdays (1 = Sunday, 2 = Monday...)
    let weekdays = [
        (2, "Monday"),
        (3, "Tuesday"),
        (4, "Wednesday"),
        (5, "Thursday"),
        (6, "Friday")
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(weekdays, id:\.0) { weekindex, weekday in
                    let filtered = classes.filter { $0.weekday == weekindex }
                    let dayschedule = filtered.sorted { $0.startTotalMinutes() < $1.startTotalMinutes() }
                    ClassListView(weekdayToOpen: $weekdayToOpen, showAddClass: $showAddClass, weekindex: weekindex, weekday: weekday, dayschedule: dayschedule)
                    
                    
                }
            }
            .navigationTitle("Setup Schedule")
        }
        .sheet(isPresented: $showAddClass){
            AddAClassView(isPresented: $showAddClass, weekday: $weekdayToOpen)
                .presentationDetents([.medium])
                .presentationSizing(.form)
        }
    }
}

struct ScheduleSetupView_Previews: PreviewProvider {
    static var previews: some View {
        ScheduleSetupView()
    }
}

struct ClassListView: View{
    @Binding var weekdayToOpen: Int
    @Binding var showAddClass: Bool
    var weekindex: Int
    var weekday: String
    var dayschedule: [ClassBlock]
    
    var body: some View{
        Section(header:
                    HStack{
            Text(weekday)
            Spacer()
            Button(action:{
                weekdayToOpen = weekindex
                showAddClass = true
            } ){Image(systemName: "plus")}
        }
        ){
            ForEach(dayschedule, id: \.self) { classBlock in
                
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
}

