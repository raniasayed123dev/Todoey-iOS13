//
//  ViewController.swift
//  Todoey
//
//  Created by Philipp Muellauer on 02/12/2019.
//  Copyright © 2019 App Brewery. All rights reserved.
//

import UIKit
import RealmSwift
class ToDoListViewController: UITableViewController {
    
    let newTodoKey = "ToDoItemArray"
    var itemArray = [Item]()
    var selectedCategory : Category? {
        didSet{
            //loadItems()
        }
    }
    
    
    
    
     override func viewDidLoad() {
         super.viewDidLoad()
       
        
        // saveItems()
          title = "Todoey"
         navigationController?.navigationBar.prefersLargeTitles = true
         navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add , target:self , action: #selector(addItemPressed))
         navigationItem.rightBarButtonItem?.tintColor = .gray
         let titleBar = UINavigationBarAppearance()
         titleBar.titleTextAttributes = [.foregroundColor: UIColor.white]
         titleBar.largeTitleTextAttributes = [.foregroundColor : UIColor.gray]
         titleBar.backgroundColor = UIColor.cyan
         navigationController?.navigationBar.standardAppearance = titleBar
         navigationController?.navigationBar.scrollEdgeAppearance = titleBar
     }
     
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return itemArray.count
    }
    
     override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
         let cell = tableView.dequeueReusableCell(withIdentifier: "ToDoItemCell", for: indexPath)
         let item = itemArray[indexPath.row]
         cell.accessoryType = item.done ? .checkmark : .none
            
         cell.textLabel?.text = item.title
         return cell
     }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       
        itemArray[indexPath.row].done = !itemArray[indexPath.row].done
        //saveItems()
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    @objc func addItemPressed(){
      var textField = UITextField()
        let alert = UIAlertController(title: "Add new item", message: "", preferredStyle:.alert)
        
        let action = UIAlertAction(title: "Add", style: .default) {( action) in
//            let newItem = Item(context : self.context)
//            newItem.title = textField.text!
//            newItem.done = false
//            newItem.parentCategory = self.selectedCategory
//            if let title = newItem.title ,!title.isEmpty  {
//                self.itemArray.append(newItem)
               // self.saveItems()}
        }
        alert.addTextField { (alertTextField) in
            alertTextField.placeholder = "add new item"
            textField = alertTextField
        }
        alert.addAction(action)
        present(alert, animated: true, completion: nil)
    }
    
//    func saveItems(){
//       
//        do{
//            try context.save()
//        }
//        catch {
//               print(" Erorr saving context,\(error)")
//        }
//        tableView.reloadData()
//    }
    
//    func loadItems(with request : NSFetchRequest<Item> = Item.fetchRequest() , predecate : NSPredicate? = nil){
//        let categoryPredicate = NSPredicate(format: "parentCategory == %@",selectedCategory!)
//        if let additionalPredicite = predecate {
//            request.predicate = NSCompoundPredicate(andPredicateWithSubpredicates: [categoryPredicate, additionalPredicite])
//        } else { request.predicate = categoryPredicate   }
//        
//            do {
//                itemArray = try context.fetch(request)
//            }
//            catch{
//                print("Error fetching data from context, \(error)")
//            }
//        tableView.reloadData()
//        }
    
    
}


//MARK: - search bar method

//extension ToDoListViewController : UISearchBarDelegate {
//    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
//        let request : NSFetchRequest<Item> = Item.fetchRequest()
//       let predicate = NSPredicate(format: "title CONTAINS[cd] %@", searchBar.text!)
//        request.sortDescriptors = [NSSortDescriptor(key: "title", ascending: true)]
//        loadItems(with: request , predecate: predicate)
//    }
//    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
//        if searchText.isEmpty {
//            loadItems()
//            DispatchQueue.main.async {
//                searchBar.resignFirstResponder()
//            }
//            
//        }
//    }
//}

