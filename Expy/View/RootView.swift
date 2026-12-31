//
//  RootView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct RootView: View {
    
    @AppStorage("onboardingComplete")
    private var onboardingComplete = false
    
    var body: some View {
        
        if onboardingComplete {
            MainView()
        } else {
            OnboardingView{
                onboardingComplete = true
            }
        }
    }
}
