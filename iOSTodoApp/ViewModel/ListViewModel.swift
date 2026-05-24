//
//  ListViewModel.swift
//  iOSTodoApp
//
//  Created by Arjun Saseendran on 24/05/26.
//

import Foundation
import Combine

class ListViewModel: ObservableObject {
    @Published var items: [ItemModel] = []
}
