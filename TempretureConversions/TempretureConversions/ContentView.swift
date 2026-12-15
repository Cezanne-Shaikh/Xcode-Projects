//
//  ContentView.swift
//  TempretureConversions
//
//  Created by cezanne shaikh on 15/12/26.
//

import SwiftUI

struct ContentView: View {
    
    enum TemperatureUnit: String, CaseIterable {
        case celsius = "°C"
        case fahrenheit = "°F"
        case kelvin = "K"
    }
    
    @State private var temperature = 0.0
    @State private var inputUnit = TemperatureUnit.celsius
    @State private var outputUnit = TemperatureUnit.fahrenheit
    @FocusState private var keyboardIsFocused: Bool
    
    var result: Double {
        var celsius = temperature
        
        if inputUnit == .fahrenheit {
            celsius = (temperature - 32) * 5 / 9
        } else if inputUnit == .kelvin {
            celsius = temperature - 273.15
        }
        
        if outputUnit == .fahrenheit {
            return celsius * 9 / 5 + 32
        } else if outputUnit == .kelvin {
            return celsius + 273.15
        }
        
        return celsius
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Enter temperature"){
                    TextField("Enter your Temperature", value: $temperature ,format: .number)
                        .keyboardType(.numbersAndPunctuation)
                        .focused($keyboardIsFocused)
                }
                
                Section("From"){
                    Picker("from", selection: $inputUnit){
                        ForEach(TemperatureUnit.allCases, id: \.self){
                            Text($0.rawValue)
                        }
                    }.pickerStyle(.segmented)
                }
                
                
                Section("To"){
                    Picker("To", selection: $outputUnit){
                        ForEach(TemperatureUnit.allCases, id: \.self){
                            Text($0.rawValue)
                        }
                    }.pickerStyle(.segmented)
                }
                
                Section("Result"){
                    
                    Text("\(result.formatted(.number)) \(outputUnit.rawValue)")
                    
                }
            }.navigationTitle("Conversion")
                .toolbar{
                    ToolbarItem(placement: .keyboard){
                        Button("Done") {
                            keyboardIsFocused = false
                        }
                    }
                }
            
        }
    }
}

#Preview {
    ContentView()
}
