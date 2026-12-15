import SwiftUI

// 1. ФИРМЕННЫЕ ЦВЕТА (аналог CSS-переменных для цветов)
extension Color {
    static let coffeeAccent = Color(red: 0.78, green: 0.50, blue: 0.34)
    static let coffeeTextPrimary = Color.white
    static let coffeeTextSecondary = Color.white.opacity(0.85)
}

// 2. ШРИФТЫ (если нужен только шрифт без цвета)
extension Font {
    static let appTitleFont = Font.system(size: 56, weight: .bold, design: .default)
    static let appSubtitleFont = Font.system(size: 26, weight: .light, design: .default)
    static let appButtonFont = Font.system(size: 18, weight: .semibold, design: .default)
    static let appBodyFont = Font.system(size: 16, weight: .regular, design: .default)
}

// 3. ГОТОВЫЕ СТИЛИ-КЛАССЫ (шрифт + цвет + отступы/фон в одной команде)
extension View {
    /// Стиль главного заголовка (шрифт 56 bold + белый цвет)
    func appTitleStyle() -> some View {
        self
            .font(.appTitleFont)
            .foregroundStyle(Color.coffeeTextPrimary)
    }

    /// Стиль подзаголовка (шрифт 26 light + белый цвет + выравнивание по центру)
    func appSubtitleStyle() -> some View {
        self
            .font(.appSubtitleFont)
            .foregroundStyle(Color.coffeeTextSecondary)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 24)
    }

    /// Готовый стиль главной кнопки внизу экрана 
    func coffeePrimaryButtonStyle() -> some View {
        self
            .font(.appButtonFont)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.coffeeAccent)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
    
    // Конец extension View
}

// Отдельный блок только для картинок (Image)
extension Image {
    /// Стиль задней фотографии на весь экран
    func coffeeBackgroundMainImage() -> some View {
        self
            .resizable()
            .scaledToFill()
            .scaleEffect(1)
            .offset(x: -40)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay(Color.black.opacity(0.4))
            .clipped()
            .ignoresSafeArea()
    }
}

