//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 06/01/2025.
//

import Foundation

public struct Board : CustomStringConvertible {


    public var rows: Int
    public var columns: Int
    public var grid: [[Piece]]
    
   
    
    public init?(rowCount: Int, columnCount: Int) {
        
        guard rowCount > 0 && columnCount > 0 else {
                return nil
            }
        
        self.rows = rowCount
        self.columns = columnCount
        
        
        
        self.grid = Array(repeating: Array(repeating: Piece(), count: self.columns), count: self.rows)
    }
    
    public subscript(row: Int, column: Int) -> Piece? {
        get {
            guard row >= 0 && row < rows && column >= 0 && column < columns else {
                return nil
            }
            return grid[row][column]
        }
        set(newValue) {
            guard row >= 0 && row < rows && column >= 0 && column < columns,
                  let value = newValue else {
                return
            }
       
            grid[row][column] = value
        }
    }


    

    public var description: String {
        
        get {
            var currentcase: String = ""
            
            for e in grid {
                for c in e {
                    currentcase.append(c.description + " ")
                }
                currentcase.append("\n")
             }
            return currentcase
        }
       
    }
    
    public mutating func insertPiece(column: Int, owner: Owner) {
        
        guard column >= 0 && column < columns else {
            print("Colonne invalide")
            return
        }
        
        for row in (0..<rows).reversed() {

            if grid[row][column].owner == .none {

                grid[row][column] = Piece(owner: owner)
                return
            }
        }
    }
    
    public mutating func pushPieceLeftSide(row: Int, owner: Owner) {
        var oldOwner: Owner
        var currentOwner: Owner = owner

        guard row >= 0 && row < rows else {
            print("Ligne invalide")
            return
        }
        
        
        if grid[row][0].owner == .none {
            grid[row][0] = Piece(owner: owner)
            return
        }
        oldOwner = grid[row][0].owner
        grid[row][0].owner = currentOwner
        for column in (1..<columns) {

            if grid[row][column].owner == .none {
                grid[row][column].owner = oldOwner
                return
            }
            currentOwner = grid[row][column].owner
            grid[row][column].owner = oldOwner
            oldOwner = currentOwner
            
        }
        
    }
    
    public mutating func pushPieceRightSide(row: Int, owner: Owner) {
        var oldOwner: Owner
        var currentOwner: Owner = owner

        guard row >= 0 && row < rows else {
            print("Ligne invalide")
            return
        }
        
        if grid[row][columns - 1].owner == .none {
            grid[row][columns - 1] = Piece(owner: owner)
            return
        }
        
        oldOwner = grid[row][columns - 1].owner
        grid[row][columns - 1].owner = currentOwner
        
        var column = columns - 2
        while column >= 0 {
            if grid[row][column].owner == .none {
                grid[row][column].owner = oldOwner
                return
            }
            currentOwner = grid[row][column].owner
            grid[row][column].owner = oldOwner
            oldOwner = currentOwner
            column -= 1
        }
    }

    
    public mutating func insertPieceSpeficCell(row: Int,column: Int, owner: Owner) {
        
        
        guard column >= 0 && column < columns else {
            print("Colonne invalide")
            return
        }
        
        guard row >= 0 && row < rows else {
            print("Ligne invalide")
            return
        }
        
      
        if grid[row][column].owner == .none {
            grid[row][column] = Piece(owner: owner)
            return
        }
        print("Case déjà remplit par " , grid[row][column].owner)
        return
        
    }
        
    
    public mutating func removePiece(column: Int) {
        
        guard column >= 0 && column < columns else {
            print("Colonne invalide")
            return
        }
        
        for row in (0..<rows) {
            
            if grid[row][column].owner != .none {
                
                grid[row][column] = Piece(owner: .none)
                return
            }
        }
        
    }
    
    public func countPieceFromPlayer(owner: Owner) -> Int {
        grid.joined().filter{ $0.owner == .player1 }.count
    }
    

    public func countPieceFromAllPlayer() -> (player1: Int, player2: Int) {
        
        return(grid.joined().filter{$0.owner == .player1}.count, grid.joined().filter{$0.owner == .player2}.count)
    }
    
    
    
    
    
}


