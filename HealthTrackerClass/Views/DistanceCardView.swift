//
//  DistanceCardView.swift
//  HealthTrackerClass
//
//  Created by Wendell Richards on 2/3/26.
//

import SwiftUI

struct DistanceCardView: View {
    let distance: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack{
                Image(systemName: "map.circle.fill")
                    .font(.system(size: 33))
                    .foregroundColor(Color(.blue))
                Text("Distance")
                    .font(.headline)
                
                Spacer()
            }
            
            HStack(alignment: .firstTextBaseline){
                Text(String(format: "%.2f", distance))
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(Color.primary)
                Text("km")
                    .font(.title3)
                    .foregroundColor(Color.gray)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
        
    }
}


#Preview {
    DistanceCardView(distance: 100.0)
}
