//
//  PostModel.swift
//  News
//
//  Created by Isha Nailwal on 13/04/25.
//
import Foundation

struct Results: Decodable {
    let hits: [Post]
}

struct Post: Decodable, Identifiable {
    var id: String {
        return objectID
    }
    let objectID: String
    let title: String
    let points: Int
    let url: String?
}
