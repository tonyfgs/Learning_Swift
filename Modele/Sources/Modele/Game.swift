//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 08/02/2025.
//

import Foundation

public class Game {
    private var rules : Rules
    private let players: [Player]
    private var gameState: GameResult
    private var currentPlayer: Player
    
    public init(rules: Rules, players: [Player]) {
        guard players.count == 2 else {
            fatalError()
        }
        
        self.rules = rules
        self.players = players
        self.gameState = .inProgress
        self.currentPlayer = players.first! 
    }

    
    var gameStartNotification: [() -> Void ] = []
    var playerPlayed: [(Player) -> Void] = []
    var displayBoard: [(Board) -> Void] = []
    var displayMove: [(Player,Move) -> Void] = []
    var displayWinner: [(Player,GameResult) -> Void] = []
    var displayDraw: [(GameResult) -> Void] = []
    var saveBoard: [(Board) -> Void] = []
    
    
    public func start() {
           notifyCallbacks(list: gameStartNotification)

           let board: Board? = rules.createBoard()
           guard var board else { return }

           while gameState == .inProgress && rules.boardIsValid(board: board) {
               currentPlayer = findNextPlayer(currentPlayer: currentPlayer)

               board = playerInsertAPiece(board: board, currentPlayer: currentPlayer)
               notifyCallbacks(list: saveBoard, param: board)
               notifyCallbacks(list: displayBoard, param: board)

               gameState = rules.checkGameState(move: rules.getLastMove()!, board: board)
           }

           if gameState == .draw {
               notifyCallbacks(list: displayDraw, param: gameState)
           } else {
               notifyCallbacks(list: displayWinner, param1: currentPlayer, param2: gameState)
           }
       }

       func playerInsertAPiece(board: Board, currentPlayer: Player) -> Board {
           var board = board
           var moveIsValidated: Bool = false
           let allowedMoves: [Move] = rules.allowedToMove(owner: currentPlayer.getOwner(), board: board)

           while !moveIsValidated {
               currentPlayer.chooseMove(allowedMoves: allowedMoves) { move in
                   if let move = move, self.rules.moveIsValide(move: move, board: board) {
                       board = self.rules.insertPieceInBoard(move: move, board: board, player: currentPlayer)

                       self.notifyCallbacks(list: self.playerPlayed, param: self.currentPlayer)
                       self.notifyCallbacks(list: self.displayMove, param1: self.currentPlayer, param2: move)
                       self.rules.addMoveToHistoric(move: move, board: board)
                       self.notifyCallbacks(list: self.saveBoard, param: board)

                       moveIsValidated = true
                   } else {
                       moveIsValidated = false
                   }
               }
           }
           return board
       }

    
    func findNextPlayer(currentPlayer: Player?) -> Player {
        return players.first { $0.getOwner() == rules.nextPlayer(currentPlayer: currentPlayer!.getOwner()) }!
    }
    
    // CallBacks
    public func addGameStartNotificationCallback(_ callback: @escaping () -> Void) {
          gameStartNotification.append(callback)
      }

      public func addPlayerPlayedCallback(_ callback: @escaping (Player) -> Void) {
          playerPlayed.append(callback)
      }

      public func addDisplayBoardCallback(_ callback: @escaping (Board) -> Void) {
          displayBoard.append(callback)
      }

      public func addDisplayMoveCallback(_ callback: @escaping (Player, Move) -> Void) {
          displayMove.append(callback)
      }

      public func addDisplayWinnerCallback(_ callback: @escaping (Player, GameResult) -> Void) {
          displayWinner.append(callback)
      }

      public func addDisplayDrawCallback(_ callback: @escaping (GameResult) -> Void) {
          displayDraw.append(callback)
      }

      public func addSaveBoardCallback(_ callback: @escaping (Board) -> Void) {
          saveBoard.append(callback)
      }
    
    
    
    // Function to call Callback's without params
    private func notifyCallbacks(list: [() -> Void]) { list.forEach {callback in callback() } }
    
    // Function to call Callback's with 1 params
    private func notifyCallbacks<T>(list: [(T) -> Void], param: T) {
        list.forEach { callback in callback(param) }
    }
    
    // Function to call Callback's with 2 params
    private func notifyCallbacks<T, U>(list: [(T, U) -> Void], param1: T, param2: U) {
        list.forEach { callback in callback(param1, param2) }
    }
   
}
