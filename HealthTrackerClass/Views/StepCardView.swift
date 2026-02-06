//
//  StepCardView.swift
//  HealthTrackerClass
//
//  Created by Wendell Richards on 2/3/26.
//
import SwiftUI

struct StepCardView: View {
    let goal: Int = 10000
    let steps: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20){
            HStack{
                Image(systemName: "figure.walk.circle.fill")
                    .font(.title2)
                    .foregroundColor(Color.green)
                
                Text("Steps Today")
                    .font(.headline)
                
                Spacer()
            }
            HStack{
                Text("\(steps)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(Color.primary)
                Text("steps)").font(.title3)
                    .foregroundColor(.gray)
            }
            ProgressView(value: Double(steps), total: Double(goal)).tint(.green)
            
            Text("Goal \(goal)").font(.caption)
        }
    }
}
