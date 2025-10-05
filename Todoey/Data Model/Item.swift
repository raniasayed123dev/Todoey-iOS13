//
//  Item.swift
//  Todoey
//
//  Created by rania on 05/10/2025.
//  Copyright © 2025 App Brewery. All rights reserved.
//

import Foundation
import RealmSwift
class Item: Object {
    @objc dynamic var title : String = ""
    @objc dynamic var done :Bool = false
    let parentCategory = LinkingObjects(fromType: Category.self, property: "items")
}
