//
//  1_TP-Test.swift
import Testing
import XCTest
@testable import Modele
import Extension

//
//  Created by Fages Tony  on 21/01/2025.
//

let rowsFIR: Int = 7
let columnsFIR: Int = 6

@Suite("1_TP") struct Tests_Board {
    

    @Test func testboardCreation() async throws {


        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
        
        try #require(board != nil)
        
        guard let board else {
            return
        }
        
        #expect(board.getRows() == rowsFIR)
        #expect(board.getColumns() == columnsFIR)
    }

    @Test func testinsertInBoard() async throws {
        
        let columSelected: Int = 2
        
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
            
        guard var board else {
            return
        }
        
        board.insertPiece(column: columSelected, owner: .player1)
        
        #expect(board[rowsFIR-1,columSelected]?.owner == .player1)
    }
    
    @Test func testLeftSideInsertInBoard() async throws {
        
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
        
        guard var board else {
            return
        }
        
        board.pushPieceLeftSide(row: 0, owner: .player1)
        #expect(board[0,0]?.owner == .player1)
        
        board.pushPieceLeftSide(row: 0, owner: .player2)
        
        #expect(board[0,0]?.owner == .player2)
        #expect(board[0,1]?.owner == .player1)

    }
    
    @Test func testRightSideInsertInBoard() async throws {
        
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
        
        guard var board else {
            return
        }
        
        board.pushPieceRightSide(row: 0, owner: .player1)
        #expect(board[0,columnsFIR-1]?.owner == .player1)
        
        board.pushPieceRightSide(row: 0, owner: .player2)
        
        #expect(board[0,columnsFIR-1]?.owner == .player2)
        #expect(board[0,columnsFIR-2]?.owner == .player1)

    }
    
    @Test("Test for Insertion in specific cell", arguments: [3], [2])
    func testInsertionSpecificCell(row: Int, column: Int) async throws {
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
            
        guard var board else {
            return
        }
        
        board.insertPieceSpeficCell(row: row, column: column, owner: .player1)
        
        #expect(board[row,column]?.owner == .player1)
    }
    
    
    @Test func testRemovingPiece() async throws {
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
            
        guard var board else {
            return
        }
        
        board.insertPiece(column: 0, owner: .player1)
        
        #expect(board[rowsFIR-1,0]?.owner == .player1)
        
    }
    
    @Test func testCountPieceFrom1Player() async throws {
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
            
        guard var board else {
            return
        }
        
        board.insertPiece(column: 0, owner: .player1)
        
        #expect(board[rowsFIR-1,0]?.owner == .player1)
        
        board.insertPiece(column: 0, owner: .player1)
        
        #expect(board[rowsFIR-2,0]?.owner == .player1)
        
        #expect(board.countPieceFromPlayer(owner: .player1) == 2)
        
    }
    
    @Test func testCountPieceFrom2Player() async throws {
        
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
            
        guard var board else {
            return
        }
        
        board.insertPiece(column: 0, owner: .player1)
        #expect(board[rowsFIR-1,0]?.owner == .player1)
        board.insertPiece(column: 0, owner: .player1)
        #expect(board[rowsFIR-2,0]?.owner == .player1)
        board.insertPiece(column: 1, owner: .player2)
        #expect(board[rowsFIR-1,1]?.owner == .player2)
        board.insertPiece(column: 1, owner: .player2)
        #expect(board[rowsFIR-2,1]?.owner == .player2)
        
        
        
        let result = board.countPieceFromAllPlayer()
        
        #expect(result.player1 == 2)
        #expect(result.player2 == 2)
        
    }
    
    
}


@Suite("TP 2") struct TestsFourInRow {
    
 
    
    @Test func testCreateBoard() async throws {
        
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()
        
        guard let board else {
            return
        }
        
        #expect(board.getColumns() == columnsFIR)
        #expect(board.getRows() == rowsFIR)
        
    }
    
    
    
    @Test func testBoardIsValid() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard let board  else {
            return
        }
        
        let resBoard1 = rulesFIR.boardIsValid(board: board)
        
        #expect(resBoard1 == true)
    }
    
    
    @Test func testBoardWithHole() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()
        
        guard var board else {
            return
        }
        
        board.insertPieceSpeficCell(row: rowsFIR-1, column: 1, owner: .player1)
        board.insertPieceSpeficCell(row: rowsFIR-3, column: 1, owner: .player1)
        print(board)
        let resBoard = rulesFIR.boardIsValid(board: board)
        #expect(resBoard == false)

    }
    
    @Test func testBoardWithNoHole() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()
        
        guard var board else {
            return
        }
        
        board.insertPieceSpeficCell(row: rowsFIR-1, column: 1, owner: .player1)
        board.insertPieceSpeficCell(row: rowsFIR-2, column: 1, owner: .player2)
        board.insertPieceSpeficCell(row: rowsFIR-3, column: 1, owner: .player1)
        print(board)
        let resBoard = rulesFIR.boardIsValid(board: board)
        #expect(resBoard == true)

    }
    
    @Test func testBoardWithDifferenceNumberPiece() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()
        
        guard var board else {
            return
        }
        
        board.insertPieceSpeficCell(row: rowsFIR-1, column: 1, owner: .player2)
        board.insertPieceSpeficCell(row: rowsFIR-2, column: 1, owner: .player1)
        board.insertPieceSpeficCell(row: rowsFIR-3, column: 1, owner: .player2)
        print(board)
        let resBoard = rulesFIR.boardIsValid(board: board)
        #expect(resBoard == true)
    }
    
    @Test func testMoveIsValide() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }
        
        var res =  rulesFIR.moveIsValide(move: .init(column: 1, row: 6, owner: .player1), board: board)
        #expect(res == true)
        
        res =  rulesFIR.moveIsValide(move: .init(column: 7, row: 6, owner: .none), board: board)
        #expect(res == false)
        
        board.insertPieceSpeficCell(row: 0, column: 0, owner: .player1)
        
        res =  rulesFIR.moveIsValide(move: .init(column: 0, row: 0, owner: .player2), board: board)
        #expect(res == false)
    }
    
    @Test func testAllowedToMove() async throws {
        
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }
        
        var Moves: [Move] = rulesFIR.allowedToMove(owner: .player1, board: board)

        #expect(Moves.count == columnsFIR)
        
        board.insertPiece(column: 0, owner: .player1)
        board.insertPiece(column: 0, owner: .player1)
        board.insertPiece(column: 0, owner: .player1)
        board.insertPiece(column: 0, owner: .player1)
        board.insertPiece(column: 0, owner: .player1)
        board.insertPiece(column: 0, owner: .player1)
        board.insertPiece(column: 0, owner: .player1)

        Moves = rulesFIR.allowedToMove(owner: .player1, board: board)

        #expect(Moves.count == columnsFIR-1)
    }
    
 
    
    @Test func testNextPlayer() async throws {
        
        let rulesFIR = FourInRow()
        
        var player : Owner = rulesFIR.nextPlayer(currentPlayer: .player1)
        
        #expect(player == .player2)
        
        player = rulesFIR.nextPlayer(currentPlayer: .player2)
        
        #expect(player == .player1)
    }
    
    @Test("Test Horizontal Win")
    func testCheckGameStateHorizontal() async throws {
        let rulesFIR = FourInRow()
        let board: Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }

        // Placer les pièces horizontalement
        for col in 0..<3 {
            board.insertPieceSpeficCell(row: 0, column: col, owner: .player1)
        }

        let move = Move(column: 3, row: 0, owner: .player1)
        let result = rulesFIR.checkGameState(move: move, board: board)

        #expect(result == .win)
    }

    @Test("Test Vertical Win")
    func testCheckGameStateVertical() async throws {
        let rulesFIR = FourInRow()
        let board: Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }

        for row in  stride(from: rowsFIR - 1, through: 4, by: -1) {
            board.insertPieceSpeficCell(row: row, column: 0, owner: .player1)
        }


        let move = Move(column: 0, row: 3, owner: .player1)
        let result = rulesFIR.checkGameState(move: move, board: board)

        #expect(result == .win)
    }


    @Test("Test Diagonal Win")
    func testCheckGameStateDiagonal() async throws {
        let rulesFIR = FourInRow()
        let board: Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }

        for i in 0..<3 {
            board.insertPieceSpeficCell(row: i, column: i, owner: .player1)
        }

        let move = Move(column: 3, row: 3, owner: .player1)
        let result = rulesFIR.checkGameState(move: move, board: board)
        #expect(result == .win)
    }
    
    @Test("Test Diagonal Win in the middle")
    func testCheckGameStateDiagonalInterval() async throws {
        let rulesFIR = FourInRow()
        let board: Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }

        board.insertPieceSpeficCell(row: 0, column: 0, owner: .player1)
        board.insertPieceSpeficCell(row: 1, column: 1, owner: .player1)
        board.insertPieceSpeficCell(row: 3, column: 3, owner: .player1)


        let move = Move(column: 2, row: 2, owner: .player1)
        let result = rulesFIR.checkGameState(move: move, board: board)
        #expect(result == .win)
    }


    @Test("Test Draw")
    func testCheckGameStateDraw() async throws {
        let rulesFIR = FourInRow()
        let board: Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }

        // Remplir tout le plateau
        for row in 0..<rowsFIR {
            for col in 0..<columnsFIR {
                board.insertPieceSpeficCell(row: row, column: col, owner: row % 2 == 0 ? .player1 : .player2)
            }
        }

        let move = Move(column: columnsFIR-1, row: rowsFIR-1, owner: .player1)
        let result = rulesFIR.checkGameState(move: move, board: board)

        #expect(result == .draw)
    }

    @Test("Test In Progress")
    func testCheckGameStateInProgress() async throws {
        let rulesFIR = FourInRow()
        let board: Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }

        // Placer quelques pièces mais pas encore de victoire
        board.insertPieceSpeficCell(row: 0, column: 0, owner: .player1)
        board.insertPieceSpeficCell(row: 1, column: 1, owner: .player1)

        let move = Move(column: 2, row: 2, owner: .player1)
        let result = rulesFIR.checkGameState(move: move, board: board)

        #expect(result == .inProgress)
    }

    
    @Test func testCheckGameState() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard var board else {
            return
        }
        
        
        var result: GameResult = rulesFIR.checkGameState(move: .init(column: 1, row: 1, owner: .player1), board: board)
        #expect(result == .inProgress)
        
        board.insertPieceSpeficCell(row: 0, column: 0, owner: Owner.player1)
        board.insertPieceSpeficCell(row: 0, column: 1, owner: Owner.player1)
        board.insertPieceSpeficCell(row: 0, column: 2, owner: Owner.player1)

        
        result = rulesFIR.checkGameState(move: .init(column: 3, row: 0, owner: .player1), board: board)
        #expect(result == .win)
        

        for row in (0..<rowsFIR) {
            for column in (0..<columnsFIR) {
                board.insertPieceSpeficCell(row: row, column: column, owner: Owner.player1)
            }
        }

        result = rulesFIR.checkGameState(move: .init(column: 1, row: 1, owner: .player1), board: board)
        #expect(result == .draw)
    }
    
    @Test func testAddMoveToHistoric() async throws {
        
        var rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard let board else {
            return
        }
        
        rulesFIR.addMoveToHistoric(move: .init(column: 2, row: 2, owner: .player1), board: board)
        
        #expect(rulesFIR.moveHistory.count == 1)
    
    }
    
    @Test func testGetLastMove() async throws {
        var rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard let board else {
            return
        }
        let moveSent : Move = .init(column: 2, row: 2, owner: .player1)
        rulesFIR.addMoveToHistoric(move: moveSent, board: board)
        
        let movereceived: Move? = rulesFIR.getLastMove()
        
        guard let movereceived else {
         return
        }
        
        #expect(movereceived.column == moveSent.column)
        #expect(movereceived.row == moveSent.row)
        #expect(movereceived.owner == moveSent.owner)
    }
    
    @Test func testResetHistoric() async throws {
        var rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard()

        guard let board else {
            return
        }
        let moveSent : Move = .init(column: 2, row: 2, owner: .player1)
        rulesFIR.addMoveToHistoric(move: moveSent, board: board)
        
        rulesFIR.resetHistoric()
        
        let movereceived: Move? = rulesFIR.getLastMove()
        
        #expect(movereceived == nil)
    }
    
    

}

final class TestFourInRow: XCTestCase {

    let rowsFIR: Int = 7
    let columnsFIR: Int = 6

    func testPerformanceInsertManyPieces() {
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)

        guard var board else {
            return
        }

        measure {
            for _ in 0..<1000 {
                board.insertPiece(column: Int.random(in: 0..<columnsFIR), owner: .player1)
            }
        }
    }

    func testPerformanceRemoveColumnPieces() {
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)

        guard var board else {
            return
        }

        let columnToTest = 3

        for _ in 0..<rowsFIR {
            board.insertPiece(column: columnToTest, owner: .player1)
        }

        measure {
            for _ in 0..<rowsFIR {
                board.removePiece(column: columnToTest)
            }
        }
    }

    func testPerformanceCountPieces() {
        let board = Board(rowCount: rowsFIR, columnCount: columnsFIR)

        guard var board else {
            return
        }

        for _ in 0..<100 {
            board.insertPiece(column: Int.random(in: 0..<columnsFIR), owner: .player1)
            board.insertPiece(column: Int.random(in: 0..<columnsFIR), owner: .player2)
        }

        measure {
            _ = board.countPieceFromAllPlayer()
        }
    }
}


@Suite("TP 3")
struct PlayerTests {
    
    let board: Board?
    let rulesFIR: FourInRow
    
    init() {
        self.board = Board(rowCount: rowsFIR, columnCount: columnsFIR)
        self.rulesFIR = FourInRow()
     
    }
    
    
    @Test("Test on human creation", arguments: ["Louis"]    )
    func testHumanCreation(name: String) async throws {
        let cartMan: HumanPlayer = HumanPlayer(name: name, owner: .player1, moveProvider: {_,_ in })
        
        #expect(cartMan.getName() == name)
        #expect(cartMan.getOwner() == Owner.player1)
    }
    
    @Test("Test on dumb bot (no offense)", arguments: ["Louis"])
    func testRandomPlayer(name: String) async throws {
        let cartMan: RandomPlayer = RandomPlayer(name: name, owner: .player2)
        
        #expect(cartMan.getName() == name)
        #expect(cartMan.getOwner() == Owner.player2)
    }
    
    @Test("Test on bot move's")
    func testBotMoves() async throws {
        let cartMan: RandomPlayer = RandomPlayer(name: "Louis", owner: .player2)
        
        let allowedMoves = rulesFIR.allowedToMove(owner: cartMan.getOwner(), board: self.board!)
        
        cartMan.chooseMove(allowedMoves: allowedMoves, completion: { moveByBot in
            guard let moveByBot else {return}
            #expect(rulesFIR.moveIsValide(move: moveByBot, board: self.board!))
        })

    }
    
    @Test("Test on bot move's where only 1 option")
    func testBotMoves1Option() async throws {
        guard var board else {return}
        
        let cartMan: RandomPlayer = RandomPlayer(name: "Louis", owner: .player2)
        
        for row in (0..<rowsFIR) {
            for column in (0..<columnsFIR) {
                board.insertPieceSpeficCell(row: row, column: column, owner: Owner.player1)
            }
        }
        board.removePiece(column: 1)
        
        print(board)
        let allowedMoves = rulesFIR.allowedToMove(owner: cartMan.getOwner(), board: board)
        #expect(allowedMoves.count == 1)
        
        cartMan.chooseMove(allowedMoves: allowedMoves, completion: { moveByBot in
            guard let moveByBot else {return}
            #expect(rulesFIR.moveIsValide(move: moveByBot, board: self.board!))
        })
    }
    
    @Test("Test Random Bot with full board")
    func name() async throws {
        guard var board else {return}
        
        let cartMan: RandomPlayer = RandomPlayer(name: "Louis", owner: .player2)
        
        for row in (0..<rowsFIR) {
            for column in (0..<columnsFIR) {
                board.insertPieceSpeficCell(row: row, column: column, owner: Owner.player1)
            }
        }
        let allowedMoves = rulesFIR.allowedToMove(owner: cartMan.getOwner(), board: board)
        cartMan.chooseMove(allowedMoves: allowedMoves, completion: { moveByBot in
            
            #expect(moveByBot == nil)
        })
    }
    
    @Test("Test invalid human move")
      func testInvalidHumanMove() async throws {
          let player: HumanPlayer = HumanPlayer(name: "Louis", owner: .player1, moveProvider: { _, completion in
              completion(Move(column: -1,row: 1, owner: .player1))
          })

          let allowedMoves = rulesFIR.allowedToMove(owner: player.getOwner(), board: self.board!)
       
      }
    
    
    
    @Test("Test human move selection with multiple options", arguments: [3, 5, 7])
     func testHumanMoveSelectionMultipleOptions(optionCount: Int) async throws {
         let player: HumanPlayer = HumanPlayer(name: "Louis", owner: .player1, moveProvider: { allowedMoves, completion in
             completion(allowedMoves.randomElement()) 
         })

         var allowedMoves: [Move] = rulesFIR.allowedToMove(owner: player.getOwner(), board: self.board!)
         
         
         player.chooseMove(allowedMoves: allowedMoves, completion: { move in
             guard let move else { return }
             #expect(allowedMoves.contains(move))
         })
     }
    
    
    @Test("Test human move selection")
    func testHumanMoveSelection() async throws {
        let Kenny: HumanPlayer = HumanPlayer(name: "Louis", owner: .player1, moveProvider: { allowedMoves, completion in
            completion(allowedMoves.first)
        })

        let allowedMoves = rulesFIR.allowedToMove(owner: Kenny.getOwner(), board: self.board!)
        
        Kenny.chooseMove(allowedMoves: allowedMoves, completion: { move in
            guard let move else { return }
            #expect(rulesFIR.moveIsValide(move: move, board: self.board!))
        })
    }

}
