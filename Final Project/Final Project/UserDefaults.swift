//
//  UserDefaults.swift
//  Final Project
//
//  Created by csuftitan on 11/26/23.
//

import Foundation
import UIKit
import RealmSwift

class UserPrefrences{
    let realm = try! Realm()

    func saveAllPrefrences( urlendpoint: String,  URL_INPUT_KEY: String) {
        let defaults = UserDefaults.standard

        defaults.set(urlendpoint, forKey: URL_INPUT_KEY)
    }

    func loadAllPrefrences( urlendpoint: String, _ URL_INPUT_KEY: String) -> String {
        let defaults = UserDefaults.standard

        let urlendpoint = defaults.string(forKey: URL_INPUT_KEY) ?? "breeds/image/random"
        return urlendpoint
    }

    func saveFavoriteBreed( breed: String) {
            let preferences = UserPreferencesRealm(value: ["favoriteBreed": breed])
            try! realm.write {
                realm.add(preferences, update: .modified)
            }
        }

    func loadFavoriteBreed() -> String {
        guard let savedValue = realm.objects(UserPreferencesRealm.self).first else {
            return ""
        }
        return savedValue.favoriteBreed
    }
}
