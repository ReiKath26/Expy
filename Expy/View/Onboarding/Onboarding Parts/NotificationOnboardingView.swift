//
//  NotificationOnboardingView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct NotificationOnboardingView: View {
    
    @Binding var notif: Bool
    
    var body: some View {
        VStack(alignment: .center, spacing: 20)
        {
            Text("Would you like us to remind you for your exposures?").font(.title2).bold().foregroundStyle(Color.white).multilineTextAlignment(.center)
            
            Text("Opt in for notification to receive reminder for your scheduled exposures as well as your targeted exposure near the end of the week").font(.system(size: 20, weight: .medium)).foregroundStyle(Color.white).multilineTextAlignment(.center)
            
            Toggle(isOn: $notif, label: {
                Text("Enable notification:").font(.system(size: 16, weight: .medium)).foregroundStyle(Color.white)
            }).tint(Color(hex: 0x2898D8))
            
        }.padding(10)
    }
}
