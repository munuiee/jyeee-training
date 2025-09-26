//
//  Entity+CoreDataProperties.swift
//  userDefaults
//
//  Created by 변지혜 on 9/24/25.
//
//

import Foundation
import CoreData


extension Entity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Entity> {
        return NSFetchRequest<Entity>(entityName: "Entity")
    }

    @NSManaged public var name: String?
    @NSManaged public var phoneNumber: String?

}

extension Entity : Identifiable {

}
