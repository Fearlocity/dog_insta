//
//  MyNetStuff.swift
//  Final Project
//
//

import Foundation

class MyNetStuff {
    static func loadData(
    from url: URL,
    completion: @escaping (Data?, URLResponse?, Error?) -> ()
    )
    {
        let request = URLRequest(url: url)
        let task = URLSession.shared.dataTask(with: request)
        {
            (data, response, error) in
            
            if ( error != nil) {
                print("Error loading data from URL: \(url)")
                print("Error was: \(error!)")
            }
            else {
                print("Probably got data from URL; Executing callback in main thread")
                OperationQueue.main.addOperation
                {
                    completion(data,response,error)
                }
            }
        }
        task.resume()
    }
    
    
}
