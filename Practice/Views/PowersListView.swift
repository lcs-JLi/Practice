//
//  PowersListView.swift
//  Practice
//
//  Created by Xichen Li on 5/2/26.
//

import SwiftUI

// VIEW
struct PowersListView: View {
    
    // MARK: Stored properties
    // Stored properties must be provided with a value by providing an argument when creating an instance of this structure, or, be initialized with a default value
    
    // Holds the view model, to track current state of
    // data within the app
    @State var viewModel = PowerViewModel()
    
    // MARK: Computed properties
    // Computed properties calculate or derive a value using stored properties
    
    // The "body" property defines the user interface for this app
    var body: some View {
        NavigationStack {
            VStack {
                
                // Extra space at top
                Spacer()
                
                // OUTPUT
                // When the power can be unwrapped, show the result
                if let power = viewModel.power {
                    
                    VStack {
                    
                        PowerItemView(
                            powerToShow: power,
                            scaleFactor: 1.5
                        )
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                        
                        // Save this result
                        Button("Save") {
                            viewModel.save(power)
                        }
                        
                    }
                    .frame(height: 250)

                } else {
                    
                    // Show a message indicating that we are
                    // awaiting reasonable input
                    ContentUnavailableView(
                        "Unable to evaluate power",
                        systemImage: "gear.badge.questionmark",
                        description: Text(viewModel.recoverySuggestion)
                    )
                    .frame(height: 250)
                }
                
                // INPUT
                TextField("Base", text: $viewModel.providedBase)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Exponent", text: $viewModel.providedExponent)
                    .textFieldStyle(.roundedBorder)
                
                // OUTPUT
                // Show the list of previously saved powers
                Text("History")
                    .bold()
                    .textCase(.uppercase)
                    .padding(.top)
                
                List(viewModel.powersList) { currentPower in
                    PowerItemView(
                        powerToShow: currentPower,
                        scaleFactor: 1.0
                    )
                }
                .listStyle(.plain)
                

                // Extra space at bottom
                Spacer()
            }
            .padding()
            .navigationTitle("Power Evaluator")
        }
    }
}

#Preview {
    PowersListView()
}
