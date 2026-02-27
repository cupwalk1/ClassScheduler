import SwiftUI

struct ContentView: View {
    @StateObject var manager = ScheduleManager()
    
    // Slider time in minutes since midnight (0 = 00:00, 1439 = 23:59)
    @State private var sliderMinutes: Double = 480 // default 8:00 AM
    
    // Computed test date based on slider
    var testDate: Date {
        let hour = Int(sliderMinutes) / 60
        let minute = Int(sliderMinutes) % 60
        return Calendar.current.date(
            bySettingHour: hour,
            minute: minute,
            second: 0,
            of: Date()
        )!
    }
    
    var body: some View {
        NavigationView{
            VStack(spacing: 30) {
                // Current Class
                if let current = manager.currentClass(for: testDate) {
                    Text("Now: \(current.name)")
                        .font(.title)
                    
                    if let minutes = manager.minutesRemaining(for: testDate) {
                        Text("Ends in \(minutes) min")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                } else {
                    Text("No class right now")
                        .font(.title)
                }
                
                // Next Class
                if let next = manager.nextClass(for: testDate) {
                    Text("Next: \(next.name) at \(next.startHour):\(String(format: "%02d", next.startMinute))")
                        .font(.headline)
                }
                
                // Slider
                VStack {
                    Text("Test Time: \(Int(sliderMinutes) / 60):\(String(format: "%02d", Int(sliderMinutes) % 60))")
                        .font(.subheadline)
                    Slider(value: $sliderMinutes, in: 0...1439, step: 1)
                        .accentColor(.blue)
                }
                .padding()
                
                Spacer()
                
                HStack{
                    // Button to go to Schedule Setup
                    NavigationLink(destination: ScheduleSetupView()
                    ) {
                        Text("Edit Schedule")
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(32)
                    }

                }
            }
            .padding()
            .onAppear {
                
            }
        }.navigationTitle("Setup")
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
