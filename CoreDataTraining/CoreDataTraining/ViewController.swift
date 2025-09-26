//
//  ViewController.swift
//  CoreDataTraining
//
//  Created by 변지혜 on 9/23/25.
//

import UIKit
import CoreData

class ViewController: UIViewController {
    
    var container: NSPersistentContainer!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // AppDelegate에 접근
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        
        // 뷰컨 프로퍼티인 container가 AppDelegate의 persistentContainer 참조
        self.container = appDelegate.persistentContainer
        
        // 앱을 다시 실행했을 때 이 메서드를 마주치게 되면 한 번 더 저장이 됨 (디스크는 비휘발성이라)
//        createData(name: "muni", phoneNumber: "010-1234-5678")
//        
//        updateData(currentName: "muni", updateName: "munuiee")
        
        deleteData(name: "munuiee")
        readAllData()
    }
    
    // CoreDataTrainig에 데이터 CRUD 중 C(Create)
    func createData(name: String, phoneNumber: String) {
        
        // NSEntityDescription.entity = Entity를 새롭게 하나 정의
        // forEntityName: "PhoneBook" = 어떤 Entity인지?
        // in: self.container.viewContext = 어떤 context 안에?
        guard let entity = NSEntityDescription.entity(forEntityName: PhoneBook.className, in: self.container.viewContext) else { return }
        
        // 새롭게 저장할 PhoneBook Entity 생성
        // 위의 Entity로 집어넣을 수 있는 객체 생성
        let newPhoneBook = NSManagedObject(entity: entity, insertInto: self.container.viewContext)
        
        // 파라미터로 들어온 name을 "name"에 집어넣겠다
        // "name":  @NSManaged public var name: String? (DataProperties.swift)
        newPhoneBook.setValue(name, forKey:PhoneBook.Key.name)
        newPhoneBook.setValue(phoneNumber, forKey: PhoneBook.Key.phoneNumber)
        
        // 데이터 변조가 일어나면 AppDelegate의 saveContext() 메서드를 활용해야 함(위에가 변조가 일어난 것)
        // throwable한 메서드라 do-catch로 작성
        do {
            try self.container.viewContext.save()
            print("문맥 저장 성공")
        } catch {
            print("문맥 저장 실패")
        }
    }

    // 데이터 Read
    func readAllData() {
        do {
            // 데이터베이스에 있는 PhoneBook들을 다 가져옴
            // fetch(PhoneBook.fetchRequest(): fetch로 호출 -> phoneBooks는 리스트 형태로 뽑히고, 폰북에 있는 데이터 전부 확인
            let phoneBooks = try self.container.viewContext.fetch(PhoneBook.fetchRequest())
            
            // phoneBooks 조회
            // as [NSManagedObject]: NSManagedObject가 갖고 있는 value(forKey:) 키들을 뽑기 위해
            for phoneBook in phoneBooks as [NSManagedObject]{
                if let name = phoneBook.value(forKey: PhoneBook.Key.name) as? String,
                    let phoneNumber = phoneBook.value(forKey: PhoneBook.Key.phoneNumber) as? String {
                    print("name: \(name), phoneNumber: \(phoneNumber)")
                }
            }
        } catch {
            print("데이터 읽기 실패")
        }
    }
    
    // 데이터 Name Update
    func updateData(currentName: String, updateName: String) {
        let fetchRequest = PhoneBook.fetchRequest()
        //predicate = 조건문 currentName인 데이터를 찾음
        fetchRequest.predicate = NSPredicate(format: "name == %@", currentName)
        
        do {
            let result = try self.container.viewContext.fetch(fetchRequest)
            for data in result as [NSManagedObject] {
                // data 중 name의 값을 updateName으로 업데이트한다.
                data.setValue(updateName, forKey: PhoneBook.Key.name)
            }
            
            try self.container.viewContext.save()
            print("데이터 수정 성공")
        } catch {
            print("데이터 수정 실패")
        }
    }
    
    // 데이터 Delete
    func deleteData(name: String) {
        let fetchRequest = PhoneBook.fetchRequest()
        fetchRequest.predicate =  NSPredicate(format: "name == %@", name)
        
        do {
            let result = try self.container.viewContext.fetch(fetchRequest)
            
            for data in result as [NSManagedObject] {
                self.container.viewContext.delete(data)
            }
            
            try self.container.viewContext.save()
            
            print("데이터 삭제 성공")
        } catch {
            print("데이터 삭제 실패")
        }
    }

}

