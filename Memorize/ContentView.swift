//
//  ContentView.swift
//  Memorize
//
//  Created by 董浩天 on 2025/9/22.
//

import SwiftUI

struct ContentView: View {
    let emojis = ["🙈","🤖","😺","👽","👾","😈","👶🏻","🎃","🤡","☠️","❤️","👻","🚗"]
    
    @State var cardCount: Int = 4
    
    var body: some View {
        VStack{
            ScrollView {
                cards
            }
            Spacer()
            cardCountAdjusters
        }
        .padding()
    }
    
    var cardCountAdjusters: some View {
        HStack{
            cardRemover
            Spacer()
            cardAdder
        }
        .imageScale(.large)
        .font(.largeTitle)
    }
        
        
    func cardCountAdjuster(by offset: Int, symbol: String) -> some View {
        Button(action: {
            cardCount += offset
        }, label: {
            Image(systemName: symbol)
        })
        .disabled(cardCount + offset < 1 || cardCount + offset > emojis.count)
    }
    
    var cardRemover: some View {
        cardCountAdjuster(by: -1, symbol: "rectangle.stack.badge.minus.fill")
    }
    
    var cardAdder : some View {
        return cardCountAdjuster(by: +1, symbol: "rectangle.stack.badge.plus.fill")
    
    }
    
    var cards: some View {
        //HStack{
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))]){
            ForEach(0..<cardCount, id: \.self){ index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(Color.green)
        //.imageScale(.small)//can move this to outside and it can ignore the text cuz its not image
    }
}

struct CardView: View{
    let content : String
    @State var isFaceUp = true
    
    var body:some View {
        ZStack {
            let base = RoundedRectangle(cornerRadius: 12)//not use var
//            if isFaceUp{
//                base.fill(.white)
//                base.strokeBorder(lineWidth: 2)
//                Text(content).font(.largeTitle)
//            }else{
//                base.fill()
//            }
            Group {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(content).font(.largeTitle)
            }
            .opacity(isFaceUp ? 1 : 0)
            base.fill().opacity(isFaceUp ? 0 : 1)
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


