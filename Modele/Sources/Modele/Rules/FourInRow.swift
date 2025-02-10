//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 13/01/2025.
//

import Foundation

public struct FourInRow : Rules{
    
    public var moveHistory: [Move]
        
    private let columnsFIR: Int
    private let rowsFIR: Int
    
    public init() {
        self.moveHistory = []
        self.columnsFIR = 6
        self.rowsFIR = 7
    }

    
   
    
    public func createBoard() -> Board? {
        return Board(rowCount: rowsFIR, columnCount: columnsFIR);
    }
    
    
    public func boardIsValid(board: Board) -> Bool {
        guard board.getColumns() == columnsFIR && board.getRows() == rowsFIR else {
            return false
        }
        let (player1Pieces, player2Pieces) = board.countPieceFromAllPlayer()
            
        guard abs(player1Pieces - player2Pieces) <= 1 else {
            return false
        }
        
        guard checkHoleInBoard(board: board) else {
            return false
        }
        
        
        return true
    }
    
    private func checkHoleInBoard(board: Board) -> Bool {
        for column in 0..<board.getColumns() {
            var emptySpace = false
            for row in (0..<board.getRows()).reversed() {
                if board[row, column]?.owner == Owner.none {
                    emptySpace = true
                }
                else {
                    if (emptySpace == true && board[row, column]?.owner != Owner.none) {
                        return false
                    }
                }
            }
        }
        return true
    }

    
    public func moveIsValide(move :Move, board: Board) -> Bool {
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
    
    public func allowedToMove(owner: Owner, board: Board) -> [Move] {
        var allowedMoves: [Move] = []

        for column in 0..<columnsFIR {
            let count = countPieceFromColumn(column: column, board: board)
            
            if count < rowsFIR {

                let row = rowsFIR - count - 1
                allowedMoves.append(Move(column: column, row: row, owner: owner))
            }
        }

        return allowedMoves
    }
    
    public func countPieceFromColumn(column: Int, board: Board) -> Int {
        var count: Int = 0
        
        for row in (0..<board.getRows()).reversed() {
            if board[row, column]?.owner != Owner.none {
                count += 1
            }
        }
        
        return count
    }

    public func nextPlayer(currentPlayer: Owner) -> Owner {
        
        guard currentPlayer != nil else {
            return .player1
        }
        return currentPlayer == .player1 ? .player2 : .player1
    }
    
    
    public func checkGameState(move: Move, board: Board) -> GameResult {
        guard !boardIsFull(board: board) else {
            return .draw
        }

        guard moveIsValide(move: move, board: board) else {
            return .inProgress
        }
        
        let directions = [
            (0, 1),  (0, -1),  // Horizontal
            (1, 0),  (-1, 0),  // Vertical
            (1, 1),  (-1, -1), // Diagonale /
            (1, -1), (-1, 1)   // Diagonale \
        ]

        for i in stride(from: 0, to: directions.count, by: 2) {
            let (rowDir1, colDir1) = directions[i]
            let (rowDir2, colDir2) = directions[i + 1]
            
            let count = 1 + countAlignedPiece(move: move, board: board, rowDirection: rowDir1, columnDirection: colDir1)
                          + countAlignedPiece(move: move, board: board, rowDirection: rowDir2, columnDirection: colDir2)

            if count >= 4 { return .win }
        }
        
        return .inProgress
    }

    func countAlignedPiece(move: Move, board: Board, rowDirection: Int, columnDirection: Int) -> Int {
        var count = 0
        var currentRow = move.row + rowDirection
        var currentColumn = move.column + columnDirection

        while currentRow >= 0, currentRow < rowsFIR, currentColumn >= 0, currentColumn < columnsFIR {
            guard let piece = board[currentRow, currentColumn], piece.owner == move.owner else {
                break
            }
            
            count += 1
            currentRow += rowDirection
            currentColumn += columnDirection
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
    
    public mutating func insertPieceInBoard(move: Move, board: Board, player: Player) -> Board {
        var board = board
        board.insertPiece(column: move.column, owner: player.getOwner())
        return board
    }
     

    public mutating func addMoveToHistoric(move: Move, board: Board) {
        
            moveHistory.append(move)
    }
    
    public mutating func getLastMove() -> Move? {
        moveHistory.popLast()
    }
    
    public mutating func resetHistoric() {
        moveHistory.removeAll()
    }
    
    
}
