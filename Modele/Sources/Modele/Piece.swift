//
//  File.swift
//  Modele
//
//  Created by Fages Tony  on 06/01/2025.
//

import Foundation

public struct Piece: Codable {
    
   
    public var owner : Owner
    

    
    init(owner: Owner = .none) {
        self.owner = owner
        
        
        
        }
    
    
    
}
