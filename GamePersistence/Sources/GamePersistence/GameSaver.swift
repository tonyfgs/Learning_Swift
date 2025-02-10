//
//  File.swift
//  GamePersistence
//
//  Created by Fages Tony  on 08/02/2025.
//

import Foundation
import Modele

public class GameSaver {


        private let fileManager = FileManager.default
        
        private let fileName = "gameState.json"
        
        private var fileURL: URL {
            let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
            return documentsDirectory.appendingPathComponent(fileName)
        }
        
        func saveGame(board: Board) async throws {
            let encoder = JSONEncoder()
            let data = try encoder.encode(board)
            
            try data.write(to: fileURL)
            print("Jeu sauvegardé avec succès.")
        }
        
        func loadGame() async throws -> Board {
            let data = try Data(contentsOf: fileURL)
            let decoder = JSONDecoder()
            let board = try decoder.decode(Board.self, from: data)
            print("Jeu chargé avec succès.")
            return board
        }
        
        func gameExists() -> Bool {
            return fileManager.fileExists(atPath: fileURL.path)
        }
}
