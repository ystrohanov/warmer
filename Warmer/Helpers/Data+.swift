//
//  Data+.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Foundation

extension Data {
    func decodedOrNil<T: Decodable>(_ type: T.Type) -> T? {
        do {
            return try JSONDecoder().decode(type, from: self)
        } catch {
            print(error)
            return nil
        }
    }

    func decodedOrNil<T: Decodable>(_ type: [T].Type) -> [T]? {
        try? JSONDecoder().decode(type, from: self)
    }
}
