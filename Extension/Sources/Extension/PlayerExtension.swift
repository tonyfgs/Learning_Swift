//
//  File 2.swift
//  Extension
//
//  Created by Fages Tony  on 08/02/2025.
//

import Foundation
import Modele

extension Player: @retroactive CustomStringConvertible {
    public var description: String {
        return getName()
    }
}
