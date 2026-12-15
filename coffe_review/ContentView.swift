import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                // Слой 1: Текст по центру
                VStack(spacing: 20) {
                    Text("Hello")
                        .appTitleStyle()

                    Text("This app will help you to improve taste of your coffee")
                        .appSubtitleStyle()
                }

                // Слой 2: Кнопка в самом низу
                VStack {
                    Spacer()

                    NavigationLink {
                        SecondView()
                    } label: {
                        Text("Get Started")
                            .coffeePrimaryButtonStyle()
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 50)
                }
            }
            // Фоновая картинка привязана к размеру экрана и не сдвигает элементы
            .background {
                Image("2") // Замени на имя файла из Assets
                    .coffeeBackgroundMainImage()
            }
        }
    }
}

#Preview {
    ContentView()
}
