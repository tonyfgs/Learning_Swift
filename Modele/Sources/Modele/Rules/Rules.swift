//
//  Rules.swift
//  Modele
//
//  Created by Fages Tony  on 13/01/2025.
//


protocol Rules {
    
    var moveHistory: [MoveFIR] { get set }
    
    
    
    func createBoard(rows: Int, columns: Int) -> Board?
    
    func boardIsValid(board: Board) -> Bool
    
    func moveIsValide(move :MoveFIR, board: Board) -> Bool
    
    func allowedToMove(owner: Owner, board: Board) -> [MoveFIR]

    func nextPlayer(currentPlayer: Owner) -> Owner
    
    func checkGameState(move : MoveFIR, board: Board) -> GameResult
    
    mutating func addMoveToHistoric(move: MoveFIR, board: Board)
    
    mutating func getLastMove() -> MoveFIR?
        
    mutating func resetHistoric()
}

