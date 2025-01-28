// The Swift Programming Language
// https://docs.swift.org/swift-book

import Modele

extension Board: @retroactive CustomStringConvertible {
  
    public var description: String {
        get {
              var currentcase: String = ""
              
              for e in grid {
                  for c in e {
                      currentcase.append(c.description + " ")
                  }
                  currentcase.append("\n")
               }
              return currentcase
          }
    }
    
    
}
