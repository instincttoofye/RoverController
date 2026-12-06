//
//  RoverController.swift
//  RoverController
//
//  Created by Zach Baron on 12/5/26.
//


import Foundation

final class RoverController {
    private let baseURL = "http://10.0.0.93"

    func sendCommand(_ command: RoverCommand) async {
        guard let url = URL(
            string: "\(baseURL)/rover/\(command.rawValue)"
        ) else {
            return
        }

        do {
            let (_, response) = try await URLSession.shared.data(from: url)

            if let response = response as? HTTPURLResponse {
                print("\(command.rawValue): \(response.statusCode)")
            }
        } catch {
            print("Request failed: \(error.localizedDescription)")
        }
    }
}