//
//  FileManger-DocumentsDirectory.swift
//  VizitAlmighty
//
//  Created by Allan Auezkhan on 08.06.2026.
//

import Foundation

extension FileManager{
    static var documentsDirectory: URL{
        let paths = FileManager.default.urls(for: .documentDirectory ,in: .userDomainMask)
        return paths[0]
    }
}
