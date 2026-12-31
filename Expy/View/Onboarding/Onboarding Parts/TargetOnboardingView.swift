//
//  TargetOnboardingView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct TargetOnboardingView: View {
    
    @Binding var setTarget: Int
    
    var body: some View {
        VStack(alignment: .center, spacing: 20)
        {
            Text("How many exposure session are you planning to do each week?").font(.title2).bold().foregroundStyle(Color.white).multilineTextAlignment(.center)
            
            TextField("Enter your weekly exposure target", value: $setTarget, format: .number).padding(12).textFieldStyle(.plain).foregroundStyle(Color.white).overlay(RoundedRectangle(cornerRadius: 10).stroke(.white, lineWidth: 1.5)).keyboardType(.numberPad)
        }.padding(10)
    }
}
