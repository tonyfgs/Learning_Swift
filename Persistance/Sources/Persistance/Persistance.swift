import Foundation
import Modele
public class Persistance {
    private static let SAVE_FOLDER_NAME = "Persistance"
    
    private var saveFileUrl: URL

    public init() throws {
        let currentDirectory = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
        
        let saveFolderUrl = currentDirectory.appendingPathComponent(Persistance.SAVE_FOLDER_NAME)
        
        if !FileManager.default.fileExists(atPath: saveFolderUrl.path) {
            do {
                try FileManager.default.createDirectory(at: saveFolderUrl, withIntermediateDirectories: true)
            } catch {
                fatalError()
            }
        }
        
        let uniqueFileName = UUID().uuidString + ".json"
        saveFileUrl = saveFolderUrl.appendingPathComponent(uniqueFileName)
    }

    public func saveGame(board: Board) {
        do {
            let data = try JSONEncoder().encode(board)
            let jsonString = String(data: data, encoding: .utf8) ?? "{}"
            
            if !FileManager.default.fileExists(atPath: saveFileUrl.path) {
                try jsonString.write(to: saveFileUrl, atomically: true, encoding: .utf8)
            } else {
                if let fileHandle = FileHandle(forWritingAtPath: saveFileUrl.path) {
                    fileHandle.seekToEndOfFile()
                    if let newData = ("\n" + jsonString).data(using: .utf8) {
                        fileHandle.write(newData)
                    }
                    fileHandle.closeFile()
                } else {
                    try jsonString.write(to: saveFileUrl, atomically: true, encoding: .utf8)
                }
            }

        } catch {
            fatalError()
        }
    }

    public func loadGame() -> [Board] {
        guard FileManager.default.fileExists(atPath: saveFileUrl.path) else {
            return []
        }

        do {
            let data = try Data(contentsOf: saveFileUrl)
            let jsonString = String(data: data, encoding: .utf8) ?? ""
            
            let lines = jsonString.components(separatedBy: .newlines).filter { !$0.isEmpty }
            let boards = try lines.map { line -> Board in
                let jsonData = Data(line.utf8)
                return try JSONDecoder().decode(Board.self, from: jsonData)
            }

            return boards
        } catch {
            return []
        }
    }
}
