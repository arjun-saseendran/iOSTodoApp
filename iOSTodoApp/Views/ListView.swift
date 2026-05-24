//
//  ListView.swift
//  iOSTodoApp
//
//  Created by Arjun Saseendran on 24/05/26.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var listViewModel: ListViewModel
    var body: some View {
        ZStack{
            if listViewModel.items.isEmpty {
                NoListView()
                    .transition(AnyTransition.opacity
                        .animation(.easeIn))
            }else {
                List{
                    ForEach(listViewModel.items){ item in
                        ListRowView(item: item)
                    }
                }
            }
        }
        .navigationTitle("Todo List 📋")
        .navigationBarItems(leading: EditButton(), trailing: NavigationLink("Add", destination: AddTodoView()) )
            
        
    }
}

#Preview {
    NavigationView{
        ListView()
    }.environmentObject(ListViewModel())
   
}
