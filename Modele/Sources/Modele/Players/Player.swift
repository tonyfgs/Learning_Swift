//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 02/02/2025.
//

import Foundation

public class Player {
    private let name: String
    private let owner: Owner
    
    public func getName() -> String {return self.name}
    public func getOwner() -> Owner {return self.owner}
    

    public init(name: String, owner: Owner) {
        self.name = name
        self.owner = owner
    }

    public func chooseMove(allowedMoves: [Move], completion: @escaping (Move?) -> Void) {
        completion(nil)
    }
}
