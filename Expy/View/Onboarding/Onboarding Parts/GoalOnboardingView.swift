//
//  GoalOnboardingView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct GoalOnboardingView: View {
    
    @Binding var selectedGoal: Goal
    var body: some View {
        VStack(alignment: .center, spacing: 15)
        {
            ForEach(Goal.allCases, id: \.self)
            {
                goal in
                Button{selectedGoal = goal}label: {
                    switch goal {
                    case .alone:
                        Text("Feeling Comfortable going outside alone").font(.system(size: 16, weight: .semibold)).foregroundStyle(selectedGoal == goal ? Color.white : Color(hex: 0x2898D8))
                    case .crowded:
                        Text("Feeling Comfortable in crowded places")
                    case .transportation:
                        Text("Feeling Comfortable taking public transportation")
                    }
                }.backgroundStyle(selectedGoal == goal ? Color(hex: 0x2898D8) : Color.white).cornerRadius(16).frame(maxWidth: .infinity)
            }
        }
    }
}
