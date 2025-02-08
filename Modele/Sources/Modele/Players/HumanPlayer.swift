//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 02/02/2025.
//

import Foundation


public class HumanPlayer: Player {
    private let moveProvider: ([Move], @escaping (Move?) -> Void) -> Void

    public init(name: String, owner: Owner, moveProvider: @escaping ([Move], @escaping (Move?) -> Void) -> Void) {
        self.moveProvider = moveProvider
        super.init(name: name, owner: owner)
    }

    override public func chooseMove(allowedMoves: [Move], completion: @escaping (Move?) -> Void) {
        moveProvider(allowedMoves, completion)
    }
}
