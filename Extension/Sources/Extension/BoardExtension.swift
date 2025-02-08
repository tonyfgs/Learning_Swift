//
//  File.swift
//  Extension
//
//  Created by Fages Tony  on 01/02/2025.
//

import Foundation
import Modele

extension Board: @retroactive CustomStringConvertible {
    public var description: String {
        var currentcase: String = ""
                 
        for e in getGrid() {
             for c in e {
                 currentcase.append(c.description + " ")
             }
             currentcase.append("\n")
          }
         return currentcase
    }
}
