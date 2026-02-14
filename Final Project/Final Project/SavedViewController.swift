//
//  SavedViewController.swift
//  Final Project
//
//  Created by Kelton Benson on 11/24/23.
//

import Foundation
import UIKit

class SavedViewController: UIViewController {
    @IBOutlet var loadButton: UIButton!
    @IBOutlet weak var savedImageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        fetchSavedImage()
        
    }
    
    @IBAction func loadButtonClicked(_ btn: UIButton)
    {
        print("load button clicked")
        fetchSavedImage()
    }
    
    @objc func fetchSavedImage()
    {
        PersistenceAPI.loadSavedFile(savedImageView)
    }

}
