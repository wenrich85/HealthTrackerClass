//
//  ActivityStatusCard.swift
//  HealthTrackerClass
//
//  Created by Wendell Richards on 2/3/26.
//

import SwiftUI

struct ActivityStatusCard: View {
    let activityStatus:String
    let authStatus:String
    let isAuthorized:Bool
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15){
            HStack{
                Image(systemName: "heart.circle.fill")
                    .font(.title2)
                    .foregroundColor(Color.red)
                
                Text("Activity Status")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Spacer()
            }
                
                HStack{
                    Text("Status")
                        .font(.body)
                        .foregroundColor(.gray)
                    
                    Text(activityStatus)
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(Color.primary)
                    
                }
                
                HStack{
                    Text("Authorization Status")
                        .font(.body)
                        .fontWeight(.bold)
                        .foregroundColor(Color.gray)
                    
                    Text(authStatus)
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(isAuthorized ? Color.green : Color.orange)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(15)
        }
        
    }

