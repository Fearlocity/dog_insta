//
//  LoginViewController.swift
//  Final Project
//
//  Created by Alex Ly on 11/24/23.
//

import UIKit

class LoginViewController: UIViewController, UITextFieldDelegate {
    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var ageTextField: UITextField!
    let userRepo = UserRepo()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        textField.placeholder = NSLocalizedString("Enter your name", comment: "Placeholder for name")
        ageTextField.placeholder = NSLocalizedString("Enter your age", comment: "Placeholder for age")
    }
    
    // login button
    @IBAction func loginButtonTapped(_ sender: Any) {
        guard let name = textField.text, !name.isEmpty else {
            // Handle empty text field
            return
        }

        if let user = userRepo.fetchPersonByName(name) {
            // User exists, proceed with login
            // Store user's information for displaying in AccountViewController
            UserDefaults.standard.set(user.name, forKey: "currentUserName")
            performSegue(withIdentifier: "LoginToMainSegue", sender: nil)
        } else {
            // Name does not exist, handle login failure
            print("Name not registered. Please register.")
        }
    }
    
    // register button
    @IBAction func registerButtonTapped(_ sender: Any) {
        guard let name = textField.text, !name.isEmpty else {
            // Handle empty text field
            return
        }

        if userRepo.isNameRegistered(name) {
            // Name already registered, handle registration failure
            print("Name already registered. Please login.")
        } else {
            // Register the new name
            userRepo.savePerson(name: name)
            print("Name registered successfully.")
            performSegue(withIdentifier: "LoginToMainSegue", sender: nil)
        }
    }
    
//    @IBAction func deleteDataButtonTapped(_ sender: Any) {
//        userRepo.deleteAllPersons()
//        // Optionally, update the UI to reflect that data has been deleted
//    }

    
    // login button text delegation
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Check if the string is empty (backspace)
        if string.isEmpty {
            return true // Allow backspace
        }
        
        // Check if the string contains only letters
        if string.rangeOfCharacter(from: CharacterSet.letters.inverted) == nil {
            // Append the new string to the existing text
            if let text = textField.text, let textRange = Range(range, in: text) {
                let updatedText = text.replacingCharacters(in: textRange, with: string)
                textField.text = updatedText
            }
            return false // Return false since we've manually updated the text
        }
        
        // If the string contains non-letter characters, do not allow the change
        print("Name changes rejected")
        return false
    }
}
