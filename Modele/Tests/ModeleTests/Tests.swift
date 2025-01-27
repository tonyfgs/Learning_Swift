//
//  1_TP-Test.swift
import Testing
@testable import Modele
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
        
        #expect(board.rows == rowsFIR)
        #expect(board.columns == columnsFIR)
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
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)
        
        guard let board else {
            return
        }
        
        #expect(board.columns == columnsFIR)
        #expect(board.rows == rowsFIR)
        
    }
    
    
    
    @Test func testBoardIsValid() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)
        let board2 : Board? = rulesFIR.createBoard(rows: 3, columns: columnsFIR)

        guard let board , let board2 else {
            return
        }
        
        let resBoard1 = rulesFIR.boardIsValid(board: board)
        let resBoard2 = rulesFIR.boardIsValid(board: board2)
        
        #expect(resBoard1 == true)
        #expect(resBoard2 == false)
    }
    
    @Test func testMoveIsValide() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)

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
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)

        guard var board else {
            return
        }
        
        var Moves: [MoveFIR] = rulesFIR.allowedToMove(owner: .player1, board: board)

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
    
    @Test func testCheckGameState() async throws {
        let rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)

        guard var board else {
            return
        }
        
        print(board)
        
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
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)

        guard let board else {
            return
        }
        
        rulesFIR.addMoveToHistoric(move: .init(column: 2, row: 2, owner: .player1), board: board)
        
        #expect(rulesFIR.moveHistory.count == 1)
        
        rulesFIR.addMoveToHistoric(move: .init(column: 9, row: 2, owner: .player1), board: board)
        
        #expect(rulesFIR.moveHistory.count == 1)
    }
    
    @Test func testGetLastMove() async throws {
        var rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)

        guard let board else {
            return
        }
        let moveSent : MoveFIR = .init(column: 2, row: 2, owner: .player1)
        rulesFIR.addMoveToHistoric(move: moveSent, board: board)
        
        let movereceived: MoveFIR? = rulesFIR.getLastMove()
        
        guard let movereceived else {
         return
        }
        
        #expect(movereceived.column == moveSent.column)
        #expect(movereceived.row == moveSent.row)
        #expect(movereceived.owner == moveSent.owner)
    }
    
    @Test func testResetHistoric() async throws {
        var rulesFIR = FourInRow()
        
        let board : Board? = rulesFIR.createBoard(rows: rowsFIR, columns: columnsFIR)

        guard let board else {
            return
        }
        let moveSent : MoveFIR = .init(column: 2, row: 2, owner: .player1)
        rulesFIR.addMoveToHistoric(move: moveSent, board: board)
        
        rulesFIR.resetHistoric()
        
        let movereceived: MoveFIR? = rulesFIR.getLastMove()
        
        #expect(movereceived == nil)
    }
}
