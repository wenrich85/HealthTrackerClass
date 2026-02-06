//
//  HealthViewModel.swift
//  HealthTrackerClass
//
//  Created by Wendell Richards on 2/3/26.
//

import Foundation // <- Primitive types
import HealthKit // Apple's framework to access health data from our phone
import Combine

class HealthViewModel: ObservableObject {
    
    @Published var steps: Int = 0
    @Published var distance: Double = 0.0
    @Published var activityStatus: String = "Not Active"
    @Published var authStatus: String = "Not Requested"
    @Published var isAuthorized: Bool = false
    
    private let healthStore: HKHealthStore = HKHealthStore()
    
    init(){
        checkHealthDataAvailability()
    }
    
    //MARK: Chack for the health data
    private func checkHealthDataAvailability(){
        if HKHealthStore.isHealthDataAvailable() {
            print("Ir available on this device")
        } else {
            print("Not available on this device")
            authStatus = "Not Available"
        }
        
    }
    //MARK: Auth
    func requestAuthorization(){
        
        // We use set so that we don't have duplicates
        //Define the types of data that we want to use
        let typesToRead: Set<HKObjectType> = [
            HKObjectType.quantityType(forIdentifier: .stepCount)!,
            HKObjectType.quantityType(forIdentifier: .distanceWalkingRunning)!,
            HKObjectType.quantityType(forIdentifier: .activeEnergyBurned)!
        ]
        
        healthStore.requestAuthorization(toShare: nil, read: typesToRead) { (success, error) in
            DispatchQueue.main.async {
                if success {
                    self.isAuthorized = true
                    self.authStatus = "Authorized"
                    
                    //Add some extra functions here
                    self.fetchTodaySteps()
                    self.fetchTodayDistance()
                } else {
                    self.isAuthorized = false
                    self.authStatus = "Denied"
                    if error != nil {
                        print("Error using healthkit: \(error!.localizedDescription)")
                    }
                }
            }
            
        }
    }
    
    //MARK: fetch steps
    func fetchTodaySteps(){
        guard let stepCountType = HKObjectType.quantityType(forIdentifier: .stepCount) else {
            print("No steps / Not Available")
            return
        }
        
        let startOfDay = Calendar.current.startOfDay(for: Date())
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: Date(), options: .strictStartDate)
        
        let query = HKStatisticsQuery(quantityType: stepCountType, quantitySamplePredicate: predicate, options: .cumulativeSum) { (query, result, error) in
            
            DispatchQueue.main.async {
                if let error = error {
                    print("Error FETCHING STEPS: \(error.localizedDescription)")
                    self.steps = 0
                    self.updateActivityStatus()
                    return
                }
                if let result = result, let sum = result.sumQuantity(){
                    let steps = Int(sum.doubleValue(for: .count()) )
                    self.steps = steps
                    self.updateActivityStatus()

                    print("Fetch steps: \(steps)")
                }else {
                    print("No Steps Data Available")
                    self.steps = 0
                    self.updateActivityStatus()
                }
            }
            
        }
        
        healthStore.execute(query)
    }
    
    func fetchTodayDistance(){
        guard let distanceType = HKObjectType.quantityType(forIdentifier: .distanceWalkingRunning) else {
            print("No Distance / Not Available")
            return
        }
        
        let startOfDay = Calendar.current.startOfDay(for: Date())
        let predicate = HKQuery.predicateForSamples(withStart: startOfDay, end: Date(), options: .strictStartDate)
        
        let query = HKStatisticsQuery(quantityType: distanceType, quantitySamplePredicate: predicate, options: .cumulativeSum) { (query, result, error) in
            
            DispatchQueue.main.async {
                if let error = error {
                    print("Error FETCHING DISTANCE: \(error.localizedDescription)")
                    self.distance = 0.0
                    return
                }
                if let result = result, let sum = result.sumQuantity(){
                    let distanceInMeters = sum.doubleValue(for: .meter())
                    let distanceInKilometers = distanceInMeters / 1000.0
                    self.distance = distanceInMeters
                    print("Fetch distance: \(distanceInKilometers)")
                }else {
                    print("No Distance Data Available")
                    self.distance = 0.0
                }
            }
        }
        healthStore.execute(query)
    }
    
    func startObservingSteps(){
        guard let stepCountType = HKObjectType.quantityType(forIdentifier: .stepCount) else {
            print("No Step Count / Not Available")
            return
        }
        
        let query = HKObserverQuery(sampleType: stepCountType, predicate: nil) { (query, completionHandler, error) in
           
            if let error = error {
                print("Observer Query Error: \(error.localizedDescription)")
                return
            }
            
            self.fetchTodaySteps()
            self.fetchTodayDistance()
            
            completionHandler()
        }
        
        healthStore.execute(query)
    }
    
    private func updateActivityStatus(){
        if steps < 2000 {
            activityStatus = "Sedentary"
        } else if steps < 5000 {
            activityStatus = "Lightly Active"
        } else if steps < 7000 {
            activityStatus = "Moderately Active"
        } else if steps < 10000 {
            activityStatus = " Active"
        } else {
            activityStatus = "Very Active"
        }
        
    }
}
    

