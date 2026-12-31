//
//  WelcomeOnboardingView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct WelcomeOnboardingView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 20){
            Text("Welcome to Expy! Your smart exposure therapy tracking app!").font(.title2).bold().foregroundStyle(Color.white).multilineTextAlignment(.center)
            
            Text("Before we start, let’s personalize your exposure journey together").font(.system(size: 20, weight: .medium)).foregroundStyle(Color.white).multilineTextAlignment(.center)
        }
    }
}
