//
//  HeaderSectionView.swift
//  HealthTrackerClass
//
//  Created by Wendell Richards on 2/3/26.
//

import SwiftUI

struct HeaderSectionView: View {
    var body: some View {
        VStack(spacing:10) {
            Image(systemName: "figure.walk")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            
            Text("Dail Activity Tracker")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Monitor Health Data")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }.padding(20)
    }
}


