//
//  BreedModel.swift
//  Final Project
//
//  Created by csuftitan on 11/26/23.
//

import RealmSwift

class UserPreferencesRealm: Object {
    @Persisted(primaryKey: true) var id: ObjectId
    @Persisted var favoriteBreed: String = ""

    convenience init(favoriteBreed: String) {
        self.init()
        self.favoriteBreed = favoriteBreed
    }
}
