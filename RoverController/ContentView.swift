//
//  ContentView.swift
//  RoverController
//
//  Created by Zach Baron on 12/5/26.
//

import SwiftUI

struct ContentView: View {
    let roverController  = RoverController()
    var body: some View {
        VStack(spacing: 16){
            DPad(onCommand: { command in
                Task {
                    await roverController.sendCommand(command)
                }
            })
            Button {
                Task{
                    await roverController.sendCommand(.stop)
                }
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
