//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 02/02/2025.
//

import Foundation

public class AIPlayer: Player {
    
    override public func chooseMove(allowedMoves: [Move], completion: @escaping (Move?) -> Void) {
        completion(nil)
    }
    
}
