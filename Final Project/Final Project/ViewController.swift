//
//  ViewController.swift
//  Final Project
//
//  Created by Kelton Benson on 11/20/23.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet var saveButton: UIButton!
    @IBOutlet weak var savedImageView: UIImageView!
    var urlEndpoint = "breeds/image/random"
    let URL_INPUT_KEY = "url-input-state"
    let userPrefrences = UserPrefrences()
    
    var imageView: UIImageView!
    var nextButton: UIButton!
    let dogApi = DogApi()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Create and configure UIImageView
        imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        self.view.addSubview(imageView)

        // Create and configure UIButton
        nextButton = UIButton(type: .system)
        nextButton.frame = CGRect(x: 0, y: 0, width: 90, height: 35)
        nextButton.setTitle(NSLocalizedString("Next", comment: "This is the next button"), for: .normal)
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        nextButton.backgroundColor = .systemBlue
        nextButton.layer.cornerRadius = 5
        nextButton.tintColor = .white
        nextButton.addTarget(self, action: #selector(fetchDogImage), for: .touchUpInside)
        self.view.addSubview(nextButton)

        // Fetch initial dog image
        fetchDogImage()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        // Position and scale UIImageView
        let imageSize = min(self.view.bounds.width, self.view.bounds.height) * 0.65
        imageView.frame = CGRect(x: 0, y: 0, width: imageSize, height: imageSize)
        let imageY = self.view.bounds.height * 1 / 2 - imageView.bounds.height / 2
        imageView.center = CGPoint(x: self.view.center.x, y: imageY)

        // Position UIButton
        let buttonY = self.view.bounds.height * 5 / 8 - nextButton.bounds.height / 2
        nextButton.center = CGPoint(x: self.view.center.x, y: buttonY)
    }



    @objc func fetchInitialDogImage() {
        fetchDogImage()
    }
    
    @objc func fetchDogImage() {
        urlEndpoint = userPrefrences.loadAllPrefrences(urlendpoint: urlEndpoint, URL_INPUT_KEY)
        dogApi.getDogs(imageView, urlEndpoint)
    }
    
    @objc func fetchSavedImage()
    {
        PersistenceAPI.loadSavedFile(savedImageView)
    }
    
    @IBAction func saveButtonClicked(_ btn: UIButton)
    {
        
        print("save button clicked")
        let fileName = "saved_image"
        PersistenceAPI.saveFileToUserFolder(fileName: fileName, data: imageView.image!.pngData())
    }
    
}


