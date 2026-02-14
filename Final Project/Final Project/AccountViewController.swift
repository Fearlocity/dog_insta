//
//  AccountViewController.swift
//  Final Project
//
//  Created by Alex Ly on 11/24/23.
//

import UIKit

class AccountViewController: UIViewController {
    @IBOutlet weak var nameLabel: UILabel!
    let userRepo = UserRepo()
    var urlEndpoint = "breeds/image/random"
    let URL_INPUT_KEY = "url-input-state"
    let userPrefrences = UserPrefrences()
    @IBOutlet weak var favoriteBreed: UITextField!
    @IBOutlet var submitButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Create a UITapGestureRecognizer
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))

        // Add the tap gesture recognizer to the view
        view.addGestureRecognizer(tap)
    }

    @objc func dismissKeyboard() {
        // This will cause the view (or one of its embedded text fields) to resign the first responder status.
        view.endEditing(true)
    }


    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        displayCurrentUser()
        let favoriteBreedtext = userPrefrences.loadFavoriteBreed()
        favoriteBreed.text = favoriteBreedtext
        favoriteBreed.placeholder = NSLocalizedString("Enter favorite breed", comment: "Placeholder for favorite breed")
    }

    private func displayCurrentUser() {
        if let currentUserName = UserDefaults.standard.string(forKey: "currentUserName") {
            nameLabel.text = currentUserName
        } else {
            nameLabel.text = "No User Logged In"
        }
    }
    @IBAction func submitButtonClicked(_ btn: UIButton) {
        urlEndpoint = "breed/\(favoriteBreed.text ?? "shiba")/images/random"
        userPrefrences.saveAllPrefrences(urlendpoint: urlEndpoint, URL_INPUT_KEY: URL_INPUT_KEY)
        userPrefrences.saveFavoriteBreed(breed: favoriteBreed.text!)
        print("Saved favorite as \(String(describing: favoriteBreed.text))")
    }
}
