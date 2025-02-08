//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 08/02/2025.
//

import Foundation

public class GameFIR {
    private var rules : FourInRow
    private let players: [Player]
    private var gameState: GameResult
    private var currentPlayer: Player
    
    public init(rules: FourInRow, players: [Player]) {
        guard players.count == 2 else {
            fatalError()
        }
        
        self.rules = rules
        self.players = players
        self.gameState = .inProgress
        self.currentPlayer = players.first! 
    }

    
    public var gameStartNotification: (() -> Void)?
    public var playerPlayed: ((Player) -> Void)?
    public var displayBoard: ((Board) -> Void)?
    public var displayMove: ((Player,Move) -> Void)?

    public func start(){
        gameStartNotification?()
        
        let board: Board? = rules.createBoard()
        guard var board else {return}
        
        while gameState == .inProgress && rules.boardIsValid(board: board) {
            
            currentPlayer = findNextPlayer(currentPlayer: currentPlayer)

            board = playerInsertAPiece(board: board, currentPlayer: currentPlayer)
            
            displayBoard?(board)
            if let lastMove = rules.getLastMove() {
                gameState = rules.checkGameState(move: lastMove, board: board)
            } else {
                print("Aucun coup précédent trouvé, impossible de vérifier l'état du jeu.")
            }
        }
        
        
          if gameState == .draw {
              NotificationCenter.default.post(
                name: Notification.Name("Draw"),
                object: self,
                userInfo: nil
              )
          } else {
              NotificationCenter.default.post(
                name: Notification.Name("Win"),
                object: self,
                userInfo: ["winner": currentPlayer.getName()]
              )
          }
    }
    
    func playerInsertAPiece(board: Board, currentPlayer: Player)-> Board{
        var board = board
        var moveIsValidated : Bool = false
        let allowedMoves: [Move] = rules.allowedToMove(owner: currentPlayer.getOwner(), board: board)
        while !moveIsValidated {
            
            currentPlayer.chooseMove(allowedMoves: allowedMoves) {move in
                if let move = move, self.rules.moveIsValide(move: move, board: board) {
                    board.insertPiece(column: move.column, owner: self.currentPlayer.getOwner())
                    self.playerPlayed?(self.currentPlayer)
                    self.displayMove?(self.currentPlayer,move)
                    self.rules.addMoveToHistoric(move: move, board: board)
                    moveIsValidated = true
                }
                else {
                    moveIsValidated = false
                }
            }
        }
        return board
     
    }

    
    func findNextPlayer(currentPlayer: Player?) -> Player {
        return players.first { $0.getOwner() == rules.nextPlayer(currentPlayer: currentPlayer!.getOwner()) }!
    }
    

   
}
