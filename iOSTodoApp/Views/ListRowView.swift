//
//  ListRowView.swift
//  iOSTodoApp
//
//  Created by Arjun Saseendran on 24/05/26.
//

import SwiftUI
var item1 = ItemModel(title: "Test 2", isCompleted: true)
var item2 = ItemModel(title: "Test 1", isCompleted: false)
struct ListRowView: View {
    let item: ItemModel
    
    var body: some View {
        HStack{
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundColor(item.isCompleted ? .green : .red)
            Text(item.title)
            Spacer()
                
        }.font(.title2)
            .padding(.vertical, 8)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    Group {
        ListRowView(item: item1)
        ListRowView(item: item2)
    }
}
