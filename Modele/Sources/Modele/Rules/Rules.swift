//
//  Rules.swift
//  Modele
//
//  Created by Fages Tony  on 13/01/2025.
//

public protocol Rules {
    
    var moveHistory: [Move] { get set }
    
    func createBoard() -> Board?
    
    func boardIsValid(board: Board) -> Bool
    
    func moveIsValide(move :Move, board: Board) -> Bool
    
    func allowedToMove(owner: Owner, board: Board) -> [Move]

    func nextPlayer(currentPlayer: Owner) -> Owner
    
    func checkGameState(move : Move, board: Board) -> GameResult
    
    mutating func insertPieceInBoard(move : Move, board: Board, player: Player) -> Board
    
    mutating func addMoveToHistoric(move: Move, board: Board)
    
    mutating func getLastMove() -> Move?
        
    mutating func resetHistoric()
}

