//
//  UserModel.swift
//  note_firebase
//
//  Created by Shubhangi on 06/08/26.
//

import Foundation

struct UserModel: Codable, Equatable, Hashable {
    let id: String
    let email: String
    let name: String

}
