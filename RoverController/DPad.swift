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
    var body: some View {
        DPadShape()
            .fill(Color(white: 0.2))
            .frame(width: 270, height: 270)
    }
}

#Preview {
    DPad()
}
