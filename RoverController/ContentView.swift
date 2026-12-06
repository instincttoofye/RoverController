//
//  ContentView.swift
//  RoverController
//
//  Created by Zach Baron on 12/5/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16){
            DPad()
            Button {
                // Stop action
            } label: {
                Text("Stop")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 160, height: 50)
                    .background(Color.red)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
        .ignoresSafeArea(.all)
    }
}

#Preview {
    ContentView()
}
