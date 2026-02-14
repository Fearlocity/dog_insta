//
//  CacheAPI.swift
//  Final Project
//
// Code used from File Persistence slide show
//

import Foundation
import CryptoKit
import UIKit

class PersistenceAPI
{
    
    
    
    public static func makeUserDomainFileURL
    (
        _ fileKey: String,
        searchPath: FileManager.SearchPathDirectory
    ) -> URL
    {
        let dirs = FileManager.default.urls(
            for: searchPath,
            in: FileManager.SearchPathDomainMask.userDomainMask
        )
        let dir = dirs.first!
        
        var fileURL: URL

        let keyURL = URL(string: fileKey)
        if let keyURLSafe = keyURL {
            fileURL = dir.appendingPathComponent(keyURLSafe.lastPathComponent)
        }
        else {
            fileURL = URL(string: "invalid")!
        }
        
        return fileURL
    }
    
    
    public static func makeFileDocumentsURL(_ fileKey: String) -> URL{
        return PersistenceAPI.makeUserDomainFileURL(
            fileKey,
            searchPath: FileManager.SearchPathDirectory.documentDirectory
        )
    }
    
    
    public static func saveFileToUserFolder(fileName: String, data: Data?)
    {
        if let fileData = data {
            let fileURL = PersistenceAPI.makeFileDocumentsURL(fileName)
            do {
                try fileData.write(to: fileURL, options: NSData.WritingOptions.atomic)
                print("Image has been saved")
            }
            catch{
                print("Error saving image")
            }
        }
        else {
            print("Image data is missing")
        }
    }
    
    public static func loadSavedFile(_ savedImage: UIImageView)
    {
        let nsDocumentDirectory = FileManager.SearchPathDirectory.documentDirectory
        let nsUserDomainMask = FileManager.SearchPathDomainMask.userDomainMask
        let paths = NSSearchPathForDirectoriesInDomains(nsDocumentDirectory, nsUserDomainMask, true)
        if let dirPath = paths.first
        {
            let imageURL = URL(fileURLWithPath: dirPath).appendingPathComponent("saved_image.png")
            let image = UIImage(contentsOfFile: imageURL.path)
            savedImage.image = image
        }
    }
    
}
