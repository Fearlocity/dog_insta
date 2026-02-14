//
//  UserRepo.swift
//  Final Project
//
//  Created by Kelton Benson on 11/21/23.
//
import CoreData

class UserRepo {
    let persistentContainer: NSPersistentContainer

    init() {
        // Initialize the persistent container with the name of your Core Data model
        persistentContainer = NSPersistentContainer(name: "Model")

        // Load the persistent store
        persistentContainer.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                // Handle any errors
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
    }
    
    // Fetches a single person by name
    func fetchPersonByName(_ name: String) -> User? {
        let fetchRequest: NSFetchRequest<User> = User.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "name == %@", name)
        fetchRequest.fetchLimit = 1

        do {
            let results = try persistentContainer.viewContext.fetch(fetchRequest)
            return results.first
        } catch {
            print("Failed to fetch person: \(error)")
            return nil
        }
    }
    
    func fetchAllPersons() -> [User] {
        let fetchRequest: NSFetchRequest<User> = User.fetchRequest()
        do {
            return try persistentContainer.viewContext.fetch(fetchRequest)
        } catch {
            print("Failed to fetch users: \(error)")
            return []
        }
    }
    
    func savePerson(name: String) {
        let context = persistentContainer.viewContext
        let user = User(context: context)
        user.name = name

        do {
            try context.save()
            print("User saved successfully!")
        } catch {
            print("Failed to save user: \(error)")
        }
    }
    
    func isNameRegistered(_ name: String) -> Bool {
        let fetchRequest: NSFetchRequest<User> = User.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "name == %@", name)

        do {
            let results = try persistentContainer.viewContext.fetch(fetchRequest)
            return !results.isEmpty
        } catch {
            print("Failed to fetch users: \(error)")
            return false
        }
    }

}
