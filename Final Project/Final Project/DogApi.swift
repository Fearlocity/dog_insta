//
//  DogApi.swift
//  Final Project
//
//  Created by csuftitan on 11/21/23.
//

import Foundation
import UIKit


class DogApi {
    struct APIResponse: Codable {
        let message: URL
    }
    private static let URLString = "http://dog.ceo/api/"
    func getDogs(_ dogImage: UIImageView,_ urlendpoint: String){
        guard let url = URL(string: DogApi.URLString+urlendpoint) else {
            print("Issue converting the url to string")
            return
        }
        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else {
                print("Error getting data")
                return
            }
            
            do {
                let result = try JSONDecoder().decode(APIResponse.self, from: data)
                DispatchQueue.global().async {
                    if let imageData = try? Data(contentsOf: result.message) {
                        DispatchQueue.main.async {
                            dogImage.image = UIImage(data: imageData)
                        }
                    }
                }
            } catch {
                print("Error getting dog images: \(error)")
            }
        }
        task.resume()
    }
}

