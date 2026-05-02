//
//  Power.swift
//  Practice
//
//  Created by Xichen Li on 5/2/26.
//

import Foundation

// MODEL
struct Power: Identifiable {
    
    // MARK: Stored properties
    // Stored properties must be provided with a value by providing an argument when creating an instance of this structure, or, be initialized with a default value
    
    // Unique identifier to conform to Identifiable protocol
    // This is initialized with a default value
    let id = UUID()
    
    // The base of the power can hold any numeric value
    // Must be initialized by providing an argument
    var base: Double
    
    // The exponent of a power must be an integer
    // Must be initialized by providing an argument
    var exponent: Int
    
    // MARK: Computed properties
    // Computed properties calculate or derive a value using stored properties
    
    // The base of the power, with trailing zeroes trimmed
    
  
    
    var formattedBase: String {
        
        if base >= 0 {
            return base.formatted()
            }
        else{
            return ("(\( base.formatted()))")
        }
        
        
    }
    
    // The result of evaluating the power
    var result: Double {
        
        // Start by making the solution equal to 1
        var solution = 1.0
        
        // Repeatedly multiply the base by itself
        // as many more times as needed
        
        if exponent == 0 {
            solution = base / base
        }
        else{
            
            for _ in 1...exponent {
                solution *= base
            }
        }
            // Return the solution
            return solution
       
        }
    
    
    // The result of evaluating the power, with trailing zeroes trimmed
    var formattedResult: String {
        return result.formatted()
    }

}

// Create several instances of a Power structure
let example1 = Power(base: 3, exponent: 2)
let example2 = Power(base: 5, exponent: 3)
let example3 = Power(base: 0.5, exponent: 2)
let example4 = Power(base: 1.0/3.0, exponent: 1)

// Create an array containing all the instances of this structure
let examples = [
    example1,
    example2,
    example3,
    example4,
]
