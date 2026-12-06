//
//  DPadShape.swift
//  RoverController
//
//  Created by Zach Baron on 12/5/26.
//


import SwiftUI

struct DPadShape: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width / 3
        let h = rect.height / 3

        var path = Path()

        path.move(to: CGPoint(x: w, y: 0))
        path.addLine(to: CGPoint(x: w * 2, y: 0))
        path.addLine(to: CGPoint(x: w * 2, y: h))
        path.addLine(to: CGPoint(x: w * 3, y: h))
        path.addLine(to: CGPoint(x: w * 3, y: h * 2))
        path.addLine(to: CGPoint(x: w * 2, y: h * 2))
        path.addLine(to: CGPoint(x: w * 2, y: h * 3))
        path.addLine(to: CGPoint(x: w, y: h * 3))
        path.addLine(to: CGPoint(x: w, y: h * 2))
        path.addLine(to: CGPoint(x: 0, y: h * 2))
        path.addLine(to: CGPoint(x: 0, y: h))
        path.addLine(to: CGPoint(x: w, y: h))

        path.closeSubpath()

        return path
    }
}

struct DPad: View {
    let onCommand: (RoverCommand) -> Void
    
    var body: some View {
        ZStack {
            DPadShape()
                .fill(Color(white: 0.18))

            directionButton(.forward, icon: "chevron.up")
                .offset(y: -90)
            directionButton(.backward, icon: "chevron.down")
                .offset(y: 90)
            directionButton(.leftward, icon: "chevron.left")
                .offset(x: -90)
            directionButton(.rightward, icon: "chevron.right")
                .offset(x: 90)
        }
        .frame(width: 270, height: 270)
    }
    
    private func directionButton(
        _ command: RoverCommand,
        icon: String
    ) -> some View {
        Button {
            onCommand(command)
        } label: {
            Image(systemName: icon)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 90, height: 90)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
