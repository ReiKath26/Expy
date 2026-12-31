//
//  ExposureReflectionView.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//

import SwiftUI
import SwiftData

struct ExposureReflectionView: View {
    var body: some View {
        ZStack{
            LinearGradient(colors: [Color(hex: 0x2898D8), Color(hex: 0x49D3C3)], startPoint: .leading, endPoint: .trailing).ignoresSafeArea()
        }
    }
}
