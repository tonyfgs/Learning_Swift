//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 13/01/2025.
//

import Foundation

public struct FourInRow : Rules{
    var moveHistory: [MoveFIR]
        
    private let columnsFIR: Int
    private let rowsFIR: Int
    
    public init() {
        self.moveHistory = []
        self.columnsFIR = 6
        self.rowsFIR = 7
    }

    
   
    
    public func createBoard(rows: Int, columns: Int) -> Board? {
        return Board(rowCount: rows, columnCount: columns);
    }
    
    
    public func boardIsValid(board: Board) -> Bool {
        guard board.columns == columnsFIR && board.rows == rowsFIR else {
            return false
        }
        return true
    }
    
    public func moveIsValide(move :MoveFIR, board: Board) -> Bool {
        guard move.column >= 0 && move.column < columnsFIR else {
               return false
           }
           
        guard move.row >= 0 && move.row < rowsFIR else {
               return false
           }
        
        guard board[0, move.column]?.owner == Owner.none else {
            return false
        }
           
        return true
    }
    
    public func allowedToMove(owner: Owner, board: Board) -> [MoveFIR] {
        var allowedMoves: [MoveFIR] = []

        for column in 0..<columnsFIR {
            let count = countPieceFromColumn(column: column, board: board)
            
            if count < rowsFIR {

                let row = rowsFIR - count - 1
                allowedMoves.append(MoveFIR(column: column, row: row, owner: owner))
            }
        }

        return allowedMoves
    }
    
    public func countPieceFromColumn(column: Int, board: Board) -> Int {
        var count: Int = 0
        
        for row in (0..<board.rows).reversed() {
            if board[row, column]?.owner != Owner.none {
                count += 1
            }
        }
        
        return count
    }

    public func nextPlayer(currentPlayer: Owner) -> Owner {
        
        guard currentPlayer != .none else {
            return .player1
        }
        return currentPlayer == .player1 ? .player2 : .player1
    }
    
    
    public func checkGameState(move: MoveFIR, board: Board) -> GameResult {
        var count: Int = 0
        
        guard !boardIsFull(board: board) else {
            return .draw
        }

        guard moveIsValide(move: move, board: board) else {
            return .inProgress
        }
        
        
        
        // Check à Droite
        count = countAlignedPiece(move: move, board: board, rowDirection: 0, columnDirection: 1)
        if (count >= 4) { return .win }
        
        // Check à Gauche
        count = countAlignedPiece(move: move, board: board, rowDirection: 0, columnDirection: -1)
        if (count >= 4) { return .win }
        
        // Check en Haut
        count = countAlignedPiece(move: move, board: board, rowDirection: -1, columnDirection: 0)
        if (count >= 4) { return .win }
        
        // Check en Bas
        count = countAlignedPiece(move: move, board: board, rowDirection: 1, columnDirection: 0)
        if (count >= 4) { return .win }
        
        // Check diagonale bas droit
        count = countAlignedPiece(move: move, board: board, rowDirection: 1, columnDirection: 1)
        if (count >= 4) { return .win }
        
        // Check diagonale bas gauche
        count = countAlignedPiece(move: move, board: board, rowDirection: 1, columnDirection: -1)
        if (count >= 4) { return .win }
        
        // Check diagonale haut droit
        count = countAlignedPiece(move: move, board: board, rowDirection: -1, columnDirection: 1)
        if (count >= 4) { return .win }
        
        // Check diagonale haut gauche
        count = countAlignedPiece(move: move, board: board, rowDirection: -1, columnDirection: -1)
        if (count >= 4) { return .win }
        
        
        return .inProgress
    }
    
    func countAlignedPiece(move: MoveFIR, board: Board, rowDirection: Int, columnDirection: Int) -> Int {
        
        var count: Int = 1
        var currentRow = move.row
        var currentColumn = move.column
        
        while true {
            currentRow += rowDirection
            currentColumn += columnDirection
            
            if currentRow < 0 || currentRow >= rowsFIR || currentColumn < 0 || currentColumn >= columnsFIR {
                break
            }
            
            guard let piece = board[currentRow, currentColumn], piece.owner == move.owner else {
                break
            }
            
            count += 1
            if count >= 4 {
                return count
            }
        }
        
        return count
    }
    
    func boardIsFull(board: Board) -> Bool {
        for column in 0..<columnsFIR {

            if moveIsValide(move: .init(column: column, row: 0, owner: .player1), board: board) {
                return false
            }
        }
        return true
        
    }
    
    
    public mutating func addMoveToHistoric(move: MoveFIR, board: Board) {
        let res: Bool = moveIsValide(move: move, board: board)
        
        if res {
            moveHistory.append(move)
        }
    }
    
    public mutating func getLastMove() -> MoveFIR? {
        moveHistory.popLast()
    }
    
    public mutating func resetHistoric() {
        moveHistory.removeAll()
    }
    
    
}
