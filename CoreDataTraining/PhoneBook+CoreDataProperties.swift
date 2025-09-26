//
//  PhoneBook+CoreDataProperties.swift
//  CoreDataTraining
//
//  Created by 변지혜 on 9/23/25.
//
//

import Foundation
import CoreData


extension PhoneBook {

    // 데이터 접근하는 데 도움을 주는 메서드 fetchRequest()
    @nonobjc public class func fetchRequest() -> NSFetchRequest<PhoneBook> {
        return NSFetchRequest<PhoneBook>(entityName: "PhoneBook")
    }

    @NSManaged public var name: String? // Key
    @NSManaged public var phoneNumber: String?

}

extension PhoneBook : Identifiable {

}
