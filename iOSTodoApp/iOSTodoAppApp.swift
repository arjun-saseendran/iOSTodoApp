//
//  iOSTodoAppApp.swift
//  iOSTodoApp
//
//  Created by Arjun Saseendran on 24/05/26.
//

import SwiftUI

@main
struct iOSTodoAppApp: App {
    @StateObject var listViewModel: ListViewModel = ListViewModel()
    var body: some Scene {
        WindowGroup {
            NavigationView {
                NoListView()
            }
            .environmentObject(listViewModel)
        }
    }
}
