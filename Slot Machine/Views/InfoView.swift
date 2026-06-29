//
//  InfoView.swift
//  Slot Machine
//
//  Created by Arjun Rana on 11/06/26.
//

import SwiftUI

struct InfoView: View {
    @Environment(\.presentationMode) var presentationMode
    
    
    var body: some View {
        VStack(alignment: .center, spacing: 10){
            LogoView()
            
            Spacer()
            
            Form{
                Section(header: Text("About The Application")){
                    FormRowView(firstItem: "Application", secondItem: "Slot Machine")
                    FormRowView(firstItem: "Platform", secondItem: "iphone , ipad , Mac")
                    FormRowView(firstItem: "Developer", secondItem: "Arjun")
                    FormRowView(firstItem: "Desiger", secondItem: "yoyo")
                    FormRowView(firstItem: "Music", secondItem: "YOYO")
                    FormRowView(firstItem: "Website", secondItem: "arjun.com")
                    FormRowView(firstItem: "CopyRight", secondItem: "© 2026")
                    FormRowView(firstItem: "Version", secondItem: "1.0.0")
                }
            }.font(.system(.body , design: .rounded))
            
            
        }.padding(.top , 40)
            .overlay(
                Button(action: {
                    self.presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "xmark.circle").font(.title)
                } .padding(.top , 30)
                    .padding(.trailing , 20)
                    .accentColor(Color.secondary)
                
                , alignment: .topTrailing
            )
    }
}


struct FormRowView: View {
    var firstItem: String
    var secondItem: String
    var body: some View {
        HStack {
             Text(firstItem).foregroundStyle(.gray)
             Spacer()
             Text(secondItem)
         }
    }
}


#Preview {
    InfoView()
}
