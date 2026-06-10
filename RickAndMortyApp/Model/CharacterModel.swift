//
//  CharacterModel.swift
//  RickAndMortyApp
//
//  Created by Naga Rajitha Bhogadi on 5/29/26.
//

import Foundation

struct CharacterResponse:Codable {
    let results: [CharacterModel]
}
struct CharacterModel: Codable {
    let id:Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let type: String
    let image: String
}


