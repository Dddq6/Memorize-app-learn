//
//  ContentView.swift
//  Memorize
//
//  Created by 董浩天 on 2025/9/22.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack{
//            let emojis: Array<String>=["🙈","🤖","😺","👽"]
//            let emojis: [String]=["🙈","🤖","😺","👽"]
            let emojis = ["🙈","🤖","😺","👽","👾"]
            
//            ForEach(0..<4, id: \.self){ index in
            ForEach(emojis.indices, id: \.self){ index in
                CardView(content: emojis[index])

            }
        }
        
        .foregroundColor(Color.green)
        //.imageScale(.small)//can move this to outside and it can ignore the text cuz its not image
        .padding()
    }
}

struct CardView: View{
    let content : String
    @State var isFaceUp = true
    var body:some View{
        ZStack {
            let base = RoundedRectangle(cornerRadius: 12)//not use var
            if isFaceUp{
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(content).font(.largeTitle)
            }else{
                base.fill()
            }
        }
        .onTapGesture{//(count: 2)
            //print("tapped")
            //isFaceUp = !isFaceUp
            isFaceUp.toggle()
        }
    }
}

#Preview {
    ContentView()
}

//struct exampleView: View{
//    var body: Text{//this must be some view
//        VStack{
//            Text("Hello")
//            Text("there")
//        }
//    }
//}


