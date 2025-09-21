//
//  NoDataWidget.swift
//  Arbeidsskrav_1
//
//  Created by Lars Bakke on 21/09/2025.
//


import SwiftUI

struct NoDataWidget: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "tray")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.gray)
            
            Text("Ingen oppgaver")
                .font(.title2)
                .bold()
            
            Text("Trykk på + knappen for å legge til en ny oppgave.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity) // fill available space
    }
}
