//
//  PhoneBook+CoreDataClass.swift
//  CoreDataTraining
//
//  Created by 변지혜 on 9/23/25.
//
//

import Foundation
import CoreData

@objc(PhoneBook)
public class PhoneBook: NSManagedObject {
    public static let className = "PhoneBook"
    public enum Key {
        static let name = "name"
        static let phoneNumber = "phoneNumber"
    }
}
