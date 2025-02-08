//
//  File.swift
//  Extension
//
//  Created by Fages Tony  on 08/02/2025.
//

import Foundation
import Modele

extension Move: @retroactive Equatable, @retroactive CustomStringConvertible{
    public var description: String {
        return "move at row " + String(row) + " at column " + String(column)
    }
    
    public static func == (lhs: Move, rhs: Move) -> Bool {
        lhs.column == rhs.column && lhs.row == rhs.row && lhs.owner == rhs.owner
    }

}

