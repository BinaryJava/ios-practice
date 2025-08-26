//
//  ContentView.swift
//  Concentration
//
//  Created by Kieran Marriott on 20/08/2025.
//

import SwiftUI

struct ContentView: View {
    enum Themes {
        case halloween, christmas, vehicle
    }
    let halloweenEmojis: Array<String> = ["👻", "🎃", "😈", "🍭", "💀", "🕷️", "🧙‍♀️", "☠️", "👹", "🕸️", "🙀", "😱"]
    let christmasEmojis: Array<String> =  ["❄️", "🎄", "🏂", "⛷️", "🎁", "🎅", "🎉", "🥶", "🧦", "🌨️", "🤶", "🧤"]
    let vehicleEmojis: Array<String> = ["🚙", "🚢", "🚛", "🚄"]
    @State var state: Themes = .halloween
    @State var emojis: Array<String> = ["👻", "🎃", "😈", "🍭", "💀", "🕷️", "🧙‍♀️", "☠️", "👹", "🕸️", "🙀", "😱"]
    
    
var body: some View {
        VStack {
            Text("Memorise!").font(.largeTitle)
            ScrollView{
                cards
            }
            Spacer()
            cardThemeChangers
        }
        .imageScale(.large)
        .font(.largeTitle)
        .padding()
    }
    
    func themeButton(theme: Themes, symbol:String, label: String) -> some View {
        return Button(action: {
            switch theme {
            case .christmas:
                emojis = christmasEmojis
                state = .christmas
            case .halloween:
                emojis = halloweenEmojis
                state = .halloween
            case .vehicle:
                emojis = vehicleEmojis
                state = .vehicle
            }
            emojis = emojis.shuffled()
        },
            label: {
            VStack {
                Image(systemName: symbol).font(.body).imageScale(.large)
                Text(label)
            }
            .font(.footnote)
        })
        .disabled(state == theme)
    }

    var cards: some View {
        let pairs = emojis + emojis.shuffled()
        return LazyVGrid(columns: [GridItem(.adaptive(minimum: 60))]) {
            ForEach(0..<pairs.count, id: \.self) { index in
                CardView(content: pairs[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(.orange)
    }
    
    var christmasThemeButton: some View {
        themeButton(theme: Themes.christmas, symbol: "snowflake", label: "christmas")
    }
    
    var halloweenThemeButton: some View {
        themeButton(theme: Themes.halloween, symbol: "figure.fall", label: "halloween")
    }
    
    var vehicleThemeButton: some View {
        themeButton(theme: Themes.vehicle, symbol: "car", label: "vehicles")
    }
    
    var cardThemeChangers: some View {
        HStack {
            Spacer()
            christmasThemeButton
            Spacer()
            halloweenThemeButton
            Spacer()
            vehicleThemeButton
            Spacer()
        }
    }
}

struct CardView: View {
    let content: String
    @State var isFaceUp = true
    var body: some View {
        ZStack {
                let base = RoundedRectangle(cornerRadius: 12)
                Group {
                    base.fill(.white)
                    base.strokeBorder(lineWidth: 2)
                    Text(content).font(.largeTitle)
                }
                .opacity(isFaceUp ? 1 : 0)
                base.fill().opacity(isFaceUp ? 0 : 1)
        }
        .onTapGesture {
            isFaceUp.toggle()
        }
    }
}

#Preview {
    ContentView()
}
