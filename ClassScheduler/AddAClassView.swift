import SwiftUI
import SwiftData

extension Array: RawRepresentable where Element: Codable {
    public init?(rawValue: String) {
        guard let data = rawValue.data(using: .utf8),
              let result = try? JSONDecoder().decode([Element].self, from: data)
        else {
            return nil
        }
        self = result
    }
    
    public var rawValue: String {
        guard let data = try? JSONEncoder().encode(self),
              let result = String(data: data, encoding: .utf8)
        else {
            return "[]"
        }
        return result
    }
}


struct AddAClassView: View{

    @Environment(\.modelContext) private var context
    @Query(sort: \ClassBlock.startHour) private var classes: [ClassBlock]
    @Binding var isPresented: Bool
    @State private var end = Date()
    @State private var start = Date()
    @State private var name = ""
    @FocusState private var isTextFieldFocused: Bool
    @State private var showSuggestions = false
    @Binding var weekday: Int
    @AppStorage("suggestions") var suggestions: [String] = []
    
    
    
    var body: some View {
        NavigationStack{
            VStack{
                Spacer()
                
                VStack{
                    
                    ClassSuggestions(suggestions: $suggestions, name: $name, isTextFieldFocused: $showSuggestions)
                    
                    
                    HStack{
                        TextField("Class Name", text: $name)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.center)
                            .focused($isTextFieldFocused)
                        
                        Spacer(minLength: 10)
                        Button(action: {isTextFieldFocused.toggle()}){
                            if !isTextFieldFocused
                            {
                                Image(systemName: "keyboard")
                            }
                            else {
                                Image(systemName: "keyboard.chevron.compact.down")
                            }
                        }
                        
                        .buttonBorderShape(.capsule)
                        .buttonStyle(.glassProminent)
                        .tint(.gray)
                    }.padding(.horizontal, 20)
                    
                }
                
                
                
                DatePicker(
                    "Start Time:",
                    selection: $start,
                    displayedComponents: [.hourAndMinute]
                )
                
                .padding(.horizontal, 20)
                DatePicker(
                    "End Time:",
                    selection: $end,
                    in: PartialRangeFrom(start),
                    displayedComponents: [.hourAndMinute]
                )
                .padding(.horizontal, 20)
                
            }
            .navigationTitle("Add a Class")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let classblock =                             ClassBlock(
                            name: name,
                            startHour: getTime(date: start).hour,
                            startMinute: getTime(date: start).minute,
                            endHour: getTime(date: end).hour,
                            endMinute: getTime(date: end).minute,
                            weekday: weekday
                        )
                        context.insert(classblock)
                        if !suggestions.contains(name)
                        {
                            suggestions.append(name)
                        }
                        isPresented = false
                    }
                }
                
            }
        }
    }
    
    func getTime(date: Date) -> (hour: Int, minute: Int) {
        return (Calendar.current.component(.hour, from: date),  Calendar.current.component(.minute, from: date))
    }
    
}
struct AddAClassView_Previews: PreviewProvider {
    static var previews: some View{
        AddAClassView(isPresented: .constant(true), weekday: .constant(1))
    }
}

