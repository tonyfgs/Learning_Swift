//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 07/01/2025.
//

import Foundation

public struct MoveFIR {
    
    public let column: Int
    public let row: Int
    public let owner: Owner

    public init(column: Int, row: Int, owner: Owner) {
        self.column = column
        self.owner = owner
        self.row = row
    }
    
}
