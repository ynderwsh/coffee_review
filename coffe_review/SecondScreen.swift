import SwiftUI

struct SecondView: View {
    var body: some View {
        ZStack {
            // 1. Нижний слой — заливка цветом на весь экран
            Color.blue
                .ignoresSafeArea() // Заходит под верхнюю чёлку и нижнюю полоску

            // 2. Верхний слой — твой текст
            Text("Второй экран")
                .font(.title2)
                .padding(20)
        }
    }
}
