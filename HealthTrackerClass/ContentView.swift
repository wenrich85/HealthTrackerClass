//
//  ContentView.swift
//  HealtTrackerClass
//
//  Created by Wendell Richards on 2/3/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel: HealthViewModel = HealthViewModel()
    
    var body: some View {
        NavigationView{
            ScrollView{
                VStack(spacing: 20){
                    HeaderSectionView()
                    StepCardView(steps: viewModel.steps)
                    DistanceCardView(distance: viewModel.distance)
                    ActivityStatusCard(activityStatus: viewModel.activityStatus, authStatus: viewModel.authStatus, isAuthorized: viewModel.isAuthorized)
                    
                    Spacer()
                }
                .padding()
            }.navigationTitle(Text("Health Tracker"))
                .onAppear{
                    viewModel.requestAuthorization()
                }
                .refreshable {
                    viewModel.fetchTodaySteps()
                    viewModel.fetchTodayDistance()
                    
                    }
                }
        }
    }


#Preview {
    ContentView()
}
