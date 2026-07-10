import SwiftUI

let Games = ["Minecraft", "Legend Of Zelda", "Genshin Impact"]
let colors: [Color] = [.red, .green, .blue]
let colors2: [Color] = [.black, .white, .black]
let distance = [100, 50, 75]
struct ContentView: View {
    @State private var currentgame = 0
    
    var body: some View {
        VStack {
            Text("Games")
                .font(.title)
            
            
            Text(Games[currentgame])
            Button("Change Game") { 
                withAnimation{
                    currentgame = (currentgame + 1) % Games.count
                }
            }
            .padding(.top, CGFloat(distance[currentgame]))
            .buttonStyle(.borderedProminent)
            .tint(colors[currentgame])
            .foregroundStyle(colors2[currentgame])
        }
        
    }
}
