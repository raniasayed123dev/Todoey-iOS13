//
//  CategoryViewController.swift
//  Todoey
//
//  Created by rania on 27/09/2025.
//  Copyright © 2025 App Brewery. All rights reserved.
//

import UIKit
import RealmSwift

class CategoryViewController: UITableViewController {
    let realm = try! Realm()
    var categories : [Category] = []
    override func viewDidLoad() {
        super.viewDidLoad()
       // loadCategories()
        
    }

    // MARK: - Table view data Source
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categories.count
    }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let Cell = tableView.dequeueReusableCell(withIdentifier: "CategoryCell", for: indexPath)
        
        Cell.textLabel?.text = categories[indexPath.row].name

        return Cell
    }
    
   
    @IBAction func CategoryBarbuttonPressed(_ sender: UIBarButtonItem) {
        var textField = UITextField()
        let alert = UIAlertController(title: "Add New Category", message: "", preferredStyle:.alert )
        
        let action = UIAlertAction(title: "Add", style: .default) { [self] (action) in
            let newCategory = Category()
            newCategory.name = textField.text!
//            if let text = newCategory.name , !text.isEmpty {
                self.categories.append(newCategory)
            save(category: newCategory)
//            }
        }
            alert.addTextField { (AlertTextField) in
                AlertTextField.placeholder = "Write A New Category"
                textField = AlertTextField 
            }
        
            alert.addAction(action)
            present(alert, animated: true , completion: nil)
        }
        
   
    //MARK: - Add TableView Methods
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "goToItems", sender: self)
    }
        
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destinationVC = segue.destination as! ToDoListViewController
        if let indexPath = tableView.indexPathForSelectedRow{
            destinationVC.selectedCategory = categories[indexPath.row]
            
        }
    }
    
    
    
    
    
    //MARK: - Data Manipulation Methods
    func save(category : Category){
        do{
            try realm.write {
                realm.add(category)
            }
        }
        catch{
            print("Erorr Saving Context,\(error)")
        }
        tableView.reloadData()
        
    }
    
  //  func loadCategories(with request : NSFetchRequest<Category> = Category.fetchRequest()){
//        do {
//            categories = try context.fetch(request)
//        }
//        catch{
//            print("Error loading Categories, \(error)")
//        }
//        tableView.reloadData()
//        
        
  //  }
    
}
