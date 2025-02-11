//
//  main.swift
//  Console
//
//  Created by Fages Tony  on 06/01/2025.
//

import Foundation
import Modele
import Extension
import Persistance

var persistance: Persistance = try Persistance()


func testInitGrid(rowCount: Int, columnCount: Int){
    
    
    let board = Board(rowCount: rowCount, columnCount: columnCount)
    
    guard var board else {
        return
    }

    print("\nInsertion colonne 1 par Player1 :")
    board.insertPiece(column: 1, owner: .player1)
    print(board)
    
    print("\nNouvelle insertion colonne 1 par Player1 :")
    board.insertPiece(column: 1, owner: .player1)
    print(board)
    
    print("\nInsertion colonne 1 par Player2 :")
    board.insertPiece(column: 1, owner: .player2)
    print(board)
    
    print("\nSuppression dans la colonne 1 :")
    board.removePiece(column: 1)
    print(board)
    
    
    print("\nInsertion dans la cellule (2, 3) par Player2 :")
    board.insertPieceSpeficCell(row: 2, column: 3, owner: .player2)
    print(board)
    
    
    
    
    print("\nTest d'insertion hors des limites: ")
    board.insertPiece(column: 10, owner: .player1)
    print(board)
    
    print("\nTest d'insertion hors des limites :")
    board.pushPieceLeftSide(row: 10, owner: .player1)
    print(board)
    
    print("\nTest d'insertion hors des limites (ligne -1) vers la droite :")
    board.pushPieceRightSide(row: -1, owner: .player2)
    print(board)
    
    
    print("\nRemplissage complet de la colonne 1 par Player1 :")
    for _ in 0..<rowCount {
        board.insertPiece(column: 1, owner: .player1)
    }
    print(board)
    
    print("\nNouvelle tentative d'insertion dans une colonne pleine ")
    board.insertPiece(column: 1, owner: .player2)
    print(board)
    
    print("\nComptage des pieces pour un joueur :")
    let count = board.countPieceFromPlayer(owner: .player1)
    print("\nNombre points player 1:", count)

    print("\nComptage des pieces pour tout les joueurs :")
    let countAllPlayer = board.countPieceFromAllPlayer()
    print("\nNombre points player 1:", countAllPlayer.player1, "\nNombre points player 2:", countAllPlayer.player2)
    
}

func testLeftSide() {
    let board = Board(rowCount: 6, columnCount: 7)
    
    guard var board else {
        return
    }
    
    print("\nInsertion vers la droite dans la ligne 2 par Player2 :")
    board.pushPieceLeftSide(row: 2, owner: .player2)
    
    board.pushPieceLeftSide(row: 2, owner: .player2)

    board.pushPieceLeftSide(row: 2, owner: .player1)

    board.pushPieceLeftSide(row: 2, owner: .player2)
    print(board)
    
}

func testRightSide() {
    let board = Board(rowCount: 6, columnCount: 7)
    
    guard var board else {
        return
    }
    
    print("\nInsertion vers la droite dans la ligne 2 par Player2 :")
    board.pushPieceRightSide(row: 2, owner: .player2)
    
    board.pushPieceRightSide(row: 2, owner: .player2)

    board.pushPieceRightSide(row: 2, owner: .player1)

    board.pushPieceRightSide(row: 2, owner: .player2)
    print(board)
    
}



func testRulesFIR(rowCount: Int, columnCount: Int) {
  
    var rules = FourInRow()
    print("\n Initialisation du plateau")
    guard var board = rules.createBoard() else {
        print("Échec de la création du plateau")
        return
    }
    print(board)
    
    print("\nValidation du plateau ")
    let validBoard = rules.boardIsValid(board: board)
    print("Plateau valide : ", validBoard)
    
    print("\nValidation des mouvements")
    let move1 = rules.moveIsValide(move: .init(column: 0, row: 0, owner: .player1), board: board)
    let move2 = rules.moveIsValide(move: .init(column: columnCount, row: rowCount, owner: .player1), board: board)
    print("Mouvement valide (0,0) : ", move1)
    print("Mouvement invalide (6,7)", move2)
    
    print("\nMouvements autorisés")
    let allowedMoves = rules.allowedToMove(owner: .player1, board: board)
    print("Mouvements autorisés pour Player1 :", allowedMoves)
    
    print("\nChangement de joueur")
    var next = rules.nextPlayer(currentPlayer: .player1)
    print("Joueur suivant après Player1 :", next)
    next = rules.nextPlayer(currentPlayer: .player2)
    print("Joueur suivant après Player2 :", next)

    print("\nCheck si gagné ?")
    var gameState = rules.checkGameState(move: .init(column: 0, row: 0, owner: .player1), board: board)
    print("Etat: ", gameState)
    
    
    print("\nMettre un gagnant")
    board.insertPieceSpeficCell(row: 0, column: 0, owner: .player1)
    board.insertPieceSpeficCell(row: 0, column: 1, owner: .player1)
    board.insertPieceSpeficCell(row: 0, column: 2, owner: .player1)
    gameState = rules.checkGameState(move: .init(column: 3, row: 0, owner: .player1), board: board)
    print("Etat: ", gameState)
    
    print("\nRemplir tableau")
    for row in (0..<rowCount) {
        for column in (0..<columnCount) {
            board.insertPieceSpeficCell(row: row, column: column, owner: Owner.player1)
        }
    }
    gameState = rules.checkGameState(move: .init(column: 3, row: 0, owner: .player1), board: board)
    print("Etat: ", gameState)
    
    print("\nVidage tableau tableau")
    for _ in (0..<rowCount) {
        for column in (0..<columnCount) {
            board.removePiece(column: column)
        }
    }
    
    print("\nHistorique des mouvements")
    let move = Move(column: 0, row: 0, owner: .player1)
    rules.addMoveToHistoric(move: move, board: board)
    if let lastMove = rules.getLastMove() {
        print("Dernier mouvement enregistré : ", lastMove)
    } else {
        print("Aucun mouvement enregistré")
    }
    
    print("\nRéinitialisation de l'historique")
    rules.resetHistoric()
    if let lastMove = rules.getLastMove() {
        print("Dernier mouvement enregistré : ", lastMove)
    } else {
        print("Aucun mouvement enregistré")
    }
    
}



func moveTextEscaping(allowedMoves: [Move], completion:@escaping (Move?) -> Void){
    print("Select a column in: \(allowedMoves.map { $0.column })")

      if let input = readLine(), let column = Int(input),
         let move = allowedMoves.first(where: { $0.column == column }) {
          completion(move)
      } else {
          print("Invalid move, try again")
          completion(nil)
      }
}

func testGame() {
    print("Please choose a game mode:")
    print("1. Human vs Human")
    print("2. IA vs Human")
    print("3. IA vs IA")
    
    if let choice = readLine() {
        switch choice {
        case "1":
            startGame(gameMode: 1)
        case "2":
            startGame(gameMode: 2)
        case "3":
            startGame(gameMode: 3)
        default:
            print("Invalid choice. Please enter 1, 2, or 3.")
        }
    }
    askForSeeAgain()
}



func startGame(gameMode: Int) {
    let rules: FourInRow = FourInRow()
    var players: [Player] = []

    switch gameMode {
    case 1:
        players.append(HumanPlayer(name: "Cartman", owner: .player1, moveProvider: moveTextEscaping))
        players.append(HumanPlayer(name: "Kenny", owner: .player2, moveProvider: moveTextEscaping))
    case 2:
        players.append(RandomPlayer(name: "Terrance et Phillip", owner: .player2))
        players.append(HumanPlayer(name: "Cartman", owner: .player1, moveProvider: moveTextEscaping))
    case 3:
        players.append(RandomPlayer(name: "Terrance et Phillip", owner: .player1))
        players.append(RandomPlayer(name: "Mr. Garrison", owner: .player2))
    default:
        print("Invalid game mode")
        return
    }

    let game: Game = Game(rules: rules, players: players)
    
    addCallBackMesssage(game: game)
    game.start()
}

func addCallBackMesssage(game: Game) {
    game.addGameStartNotificationCallback {
        print("Game Start 🎮🎮")
    }
    game.addPlayerPlayedCallback { player in
        print("It's " + player.getName() + " turn")
    }
    game.addSaveBoardCallback { board in
        saveBoard(board: board)
    }
    game.addDisplayBoardCallback { board in
        print(board)
    }
    game.addDisplayMoveCallback { player, move in
        print(player.getName(), "played", move)
    }
    game.addDisplayDrawCallback { gameResult in
        print("It's a draw")
    }
    game.addDisplayWinnerCallback { player, gameResult in
        print(player.description, "is the winner 🏆🥇")
    }
}

func askForSeeAgain() {
    print("Do you want see this game again  ? :")
    print("1. yes")
    print("2. no")
    
    if let choice = readLine() {
        switch choice {
        case "1":
            testload()
        case "2":
            return
        default:
            print("Invalid choice. Please enter 1, 2.")
        }
    }
}



func saveBoard(board: Board){
    persistance.saveGame(board: board)
}

func testload() {
    let loadedBoard : [Board] = persistance.loadGame()
    for board in loadedBoard {
        print(board)
    }
}

testGame()
//testload()
//testInitGrid(rowCount: 6, columnCount: 7)
//testLeftSide()
//testRightSide()
//testRulesFIR(rowCount: 6, columnCount: 7)
