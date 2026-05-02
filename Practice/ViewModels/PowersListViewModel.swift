//
//  PowersListViewModel.swift
//  Practice
//
//  Created by Xichen Li on 5/2/26.
//

import Foundation

// VIEW MODEL
@Observable
class PowerViewModel {
    
    // MARK: Stored properties
    // Stored properties must be provided with a value by providing an argument when creating an instance of this structure, or, be initialized with a default value

    // Holds whatever the user has typed in the text fields of the view
    var providedBase: String
    var providedExponent: String
    
    // Holds an appropriate error message, if there was a
    // problem with input provided by the user
    var recoverySuggestion: String
    
    // The list of previously saved powers
    // This list can be read from outside the view model, but not mutated (changed) outside the view model
    private(set) var powersList: [Power]
    
    // MARK: Computed properties
    // Computed properties calculate or derive a value using stored properties

    // Holds the evaluated power, when the input provided is valid
    var power: Power? {
        
        // First check that the string in providedBase can
        // be converted into a number, then check that the
        // value is more than 0
        guard let base = Double(providedBase), base > 0 else {
            recoverySuggestion = "Please provide a positive value for the base of the power."
            
            return nil
        }
        
        // Now check that the string in providedExponent can be
        // converted into an integer, and that the value is
        // more than or equal to 1
        guard let exponent = Int(providedExponent), exponent >= 1 else {
            recoverySuggestion = "Please provide an integer value of 1 or greater for the exponent."
            
            return nil
        }
        
        // Now that we know the base and exponent have valid values, return the evaluated power
        recoverySuggestion = "" // No error message
        return Power(base: base, exponent: exponent)
        
    }
    
    // MARK: Initializers
    // Initializers get an instance of a class ready to be used

    init(
        providedBase: String = "",
        providedExponent: String = "",
        recoverySuggestion: String = "",
        powersList: [Power] = examples
    ) {
        self.providedBase = providedBase
        self.providedExponent = providedExponent
        self.recoverySuggestion = recoverySuggestion
        self.powersList = powersList
    }
    
    // MARK: Functions
    // Functions take action using information provided through parameters
    
    // Saves a power to the list of powers the user might want to refer to later on
    func save(_ providedPower: Power) {
        powersList.insert(providedPower, at: 0)
    }
    
}
