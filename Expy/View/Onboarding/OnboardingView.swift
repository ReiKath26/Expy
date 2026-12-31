//
//  OnboardingView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData
import UserNotifications

enum OnboardingStep: Int, CaseIterable
{
    case welcome
    case name
    case goal
    case activities
    case target
    case notif
    case grounding
    case finish
}

struct OnboardingView: View {
    
    var onCompleted: () -> Void
    @Environment(\.modelContext) private var modelContext
    @State private var currentStep: OnboardingStep = .welcome
    
    // user config
    @State private var userName: String = ""
    @State private var selectedGoal: Goal = .alone
    @State private var selectedActivities: Set<String> = Set<String>()
    @State private var setTarget = 2
    @State private var selectedGrounding: Grounding = .breathing
    @State private var notif = false
    
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [Color(hex: 0x2898D8), Color(hex: 0x49D3C3)], startPoint: .leading, endPoint: .trailing).ignoresSafeArea()
            
            VStack {
                
                ProgressView(value: Double(currentStep.rawValue), total: Double(OnboardingStep.allCases.count - 2), label:{
                  
                }).disabled(currentStep == .welcome || currentStep == .finish).tint(Color(hex:0x49D3C3))
                Group {
                    
                    switch currentStep {
                    case .welcome:
                        WelcomeOnboardingView()
                    case .name:
                        NameOnboardingView(username: $userName)
                    case .goal:
                        GoalOnboardingView(selectedGoal: $selectedGoal)
                    case .activities:
                        ActivityOnboardingView()
                    case .target:
                        TargetOnboardingView(setTarget: $setTarget)
                    case .notif:
                        NotificationOnboardingView(notif: $notif)
                    case .grounding:
                        GroundingOnboardingView()
                    case .finish:
                        OnboardingDoneView()
                    }
                    
                }
                
                Spacer()
                
                Button(currentStep == .finish ? "Finish" : currentStep == .welcome ? "Get Started" : "Continue")
                {
                    nextStep()
                }.font(.system(size: 16, weight: .semibold)).foregroundStyle(Color(hex: 0x2898D8)).background(Color.white).cornerRadius(16).frame(maxWidth: .infinity)
                
                Button("Back")
                {
                    prevStep()
                }.disabled(currentStep == .welcome || currentStep == .name).font(.system(size: 16, weight: .semibold)).foregroundStyle(Color(hex: 0x2898D8)).background(Color.white).cornerRadius(16).frame(maxWidth: .infinity)
                
            }.padding(10)
        }
    }
    
    func nextStep()
    {
        if currentStep == .finish
        {
            let newConfig = Configuration(name: userName, goal: selectedGoal, target: setTarget, exposures: selectedActivities, grounding: selectedGrounding, notification: notif)
            modelContext.insert(newConfig)
            
            do{
                try modelContext.save()
                onCompleted()
            } catch {
                print("Failed to save user config: \(error)")
            }
            
        } else if currentStep == .notif
        {
            if(notif)
            {
                Task{
                    notif = await requestNotifPermission()
                    print("Notif set: \(notif)")
                }
            }
        }
        else if let next = OnboardingStep(rawValue: currentStep.rawValue + 1)
        {
            currentStep = next
        }
    }
    
    func prevStep()
    {
        if let prev = OnboardingStep(rawValue: currentStep.rawValue - 1)
        {
            currentStep = prev
        }
    }
    
    func requestNotifPermission() async -> Bool
    {
        do
        {
            let grant = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])
            
            return grant
        } catch
        {
            print("Notif permission request failed: \(error)")
            return false
        }
    }
}
