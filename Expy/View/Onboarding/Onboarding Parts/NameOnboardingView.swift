//
//  NameOnboardingView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct NameOnboardingView: View {
    
    @Binding var username: String
    var body: some View {
        
        VStack(alignment: .center, spacing: 20)
        {
            Text("What should we call you?").font(.title2).bold().foregroundStyle(Color.white).multilineTextAlignment(.center)
            
            TextField("Enter your name", text: $username).padding(12).textFieldStyle(.plain).foregroundStyle(Color.white).overlay(RoundedRectangle(cornerRadius: 10).stroke(.white, lineWidth: 1.5))
        }.padding(10)
    }
}
