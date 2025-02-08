//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 02/02/2025.
//

import Foundation

public class RandomPlayer: AIPlayer {
    public override func chooseMove(allowedMoves: [Move], completion: @escaping (Move?) -> Void) {
        let move = allowedMoves.randomElement()
        completion(move)
    }
}
