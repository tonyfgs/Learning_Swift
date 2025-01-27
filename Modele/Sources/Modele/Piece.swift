//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 06/01/2025.
//

import Foundation

public struct Piece: CustomStringConvertible {
    
    public var description: String {
        switch self.owner {
        case .none:
                return "⚪️"
        case .player1:
                return "🔴"
        case .player2:
            return "🟡"
            }
        }
    
    public var owner : Owner
    

    
    init(owner: Owner = .none) {
        self.owner = owner
        
        
        
        }
    
    
    
}
