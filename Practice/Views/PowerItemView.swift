//
//  PowerItemView.swift
//  Practice
//
//  Created by Xichen Li on 5/2/26.
//
import SwiftUI

// CUSTOM SUBVIEW a.k.a. HELPER VIEW
struct PowerItemView: View {
    
    // MARK: Stored properties
    // Stored properties must be provided with a value by providing an argument when creating an instance of this structure, or, be initialized with a default value
    
    // Which power should this view display?
    let powerToShow: Power
    
    // How large should the text be?
    let scaleFactor: Double
    
    // MARK: Computed properties
    // Computed properties calculate or derive a value using stored properties
        
    // The "body" property defines the user interface for this app
    var body: some View {
        
        // Show the provided base, exponent, and result
        // in an arrangement that looks the same as how
        // we write a power on paper in math class
        HStack(alignment: .center) {
            HStack(alignment: .top) {
                
                Text("\(powerToShow.formattedBase)")
                    .font(.system(size: 48 * scaleFactor))
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                
                Text("\(powerToShow.exponent)")
                    .font(.system(size: 22 * scaleFactor))
            }
            HStack {

                Text("=")
                    .font(.system(size: 48 * scaleFactor))

                Text("\(powerToShow.formattedResult)")
                    .font(.system(size: 48 * scaleFactor))
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
            }
            
        }
    }
}

#Preview {
    PowerItemView(
        powerToShow: example3,
        scaleFactor: 1.5
    )
}
