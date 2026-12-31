//
//  OnboardingDoneView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct OnboardingDoneView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 20){
            Text("You're all set!").font(.title2).bold().foregroundStyle(Color.white).multilineTextAlignment(.center)
            
            Text("Let's start your exposure journey together!").font(.system(size: 20, weight: .medium)).foregroundStyle(Color.white).multilineTextAlignment(.center)
        }.padding(10)
    }
}
