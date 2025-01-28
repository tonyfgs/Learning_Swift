//
//  File.swift
//  Extension
//
//  Created by Fages Tony  on 28/01/2025.
//

import Foundation
import Modele

extension Piece: @retroactive CustomStringConvertible {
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
    
    
    
    
}
