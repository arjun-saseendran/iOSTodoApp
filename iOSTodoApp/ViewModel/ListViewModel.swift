//
//  ListViewModel.swift
//  iOSTodoApp
//
//  Created by Arjun Saseendran on 24/05/26.
//

import Foundation
import Combine

class ListViewModel: ObservableObject {
    @Published var items: [ItemModel] = [] {
        
        didSet {
            saveItmes()
        }
    }
    let itemsKey: String = "itemsList"
    
    init(){
        getItems()
    }
    
    func saveItmes(){
        if let encodeData = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encodeData, forKey: itemsKey)
        }
    }
    
    func getItems(){
        guard let data = UserDefaults.standard.data(forKey: itemsKey) else { return }
        
        guard let savedItems = try? JSONDecoder().decode([ItemModel].self, from: data) else { return }
        self.items = savedItems
    }
}
