//
//  MGPerson.swift
//  MGSDK
//
//  Created by Nicky Y M LIU_SP on 2020/12/11.
//  Copyright © 2020 Nicky Y M LIU_SP. All rights reserved.
//

import UIKit

public class MGPerson: NSObject {
    public var name: String = ""
    public var age: Int = 12
    public func gotoSchool() {
        
    }
    
    public init(name: String) {
        self.name = name
    }
    
    public func run(completeHandler: @escaping () -> ()) {
        debugPrint(#function)
        DispatchQueue.main.asyncAfter(deadline: .now()+3) {
            completeHandler()
        }
    }
}


public struct StockTradeJourneyFactory {
    static func checkMethod(name: String, completeHandler: @escaping (Bool) -> ()) {
        let people = MGPerson(name: name)
        people.run {
            if name == "xiaoming" {
                completeHandler(true)
            }else {
                completeHandler(false)
            }
        }
    }
}

public struct StockTradeJourneyFactorySigleton {
    public static let share : StockTradeJourneyFactorySigleton = StockTradeJourneyFactorySigleton()
    
    public func checkMethod(name: String, completeHandler: @escaping (Bool) -> ()) {
        StockTradeJourneyFactory.checkMethod(name: name, completeHandler: completeHandler)
    }
}
