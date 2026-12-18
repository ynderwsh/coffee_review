import SwiftUI

// 1. ФИРМЕННЫЕ ЦВЕТА
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1)
    }

    static let coffeeCreamBg = Color(hex: "#FFF8E2")     // Основной светлый фон экранов
    static let coffeeCardVanilla = Color(hex: "#FFEFB9") // Фон карточек, инпутов и плашек
    static let coffeeWaterBlue = Color(hex: "#BCD1DE")   // Акцент для воды, таймера и графиков вкуса
    static let coffeeRoastDark = Color(hex: "#5E442E")   // Основной текст, иконки и главные кнопки
    static let proba1 = Color(hex: "#80aee8")   // проба1 80aee8
    static let proba2 = Color(hex: "#f89847")   // проба1 80aee
    static let proba3 = Color(hex: "#ea9eb6")   // проба1 80aee
    static let proba4 = Color(hex: "#5a895e")   // проба1 80aee
    static let proba5 = Color(hex: "#f8e8d5")   // проба1 80aee
    static let proba6 = Color(hex: "#631d3f")   // проба1 80aee
    
}

// 2. ШРИФТЫ
extension Font {
    static let appTitleFont = Font.system(size: 56, weight: .bold, design: .default)
    static let appSubtitleFont = Font.system(size: 26, weight: .light, design: .default)
    static let appButtonFont = Font.system(size: 18, weight: .semibold, design: .default)
    static let appBodyFont = Font.system(size: 16, weight: .regular, design: .default)
}

// 3. ГОТОВЫЕ СТИЛИ-МОДИФИКАТОРЫ ДЛЯ ЛЮБЫХ ЭЛЕМЕНТОВ (View)
extension View {
    /// Стиль главного заголовка
    func appTitleStyle() -> some View {
        self
            .font(.appTitleFont)
            .foregroundStyle(Color.coffeeCreamBg)
    }

    /// Стиль подзаголовка
    func appSubtitleStyle() -> some View {
        self
            .font(.appSubtitleFont)
            .foregroundStyle(Color.coffeeCreamBg)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 24)
    }

    /// Стиль главной кнопки внизу экрана
    func coffeePrimaryButtonStyle() -> some View {
        self
            .buttonStyle(.plain) // <-- Убирает системную серую капсулу iOS
            .font(.appButtonFont)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.coffeeRoastDark)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    /// Стиль кнопок выбора внутри карточек (V60, OREA, 1:15, 1:16 и т.д.)
    func coffeeOptionButtonStyle(isSelected: Bool = false) -> some View {
        self
            .font(.appButtonFont)
            .buttonStyle(.plain) // <-- Убирает системную серую капсулу iOS
            .font(.subheadline.weight(.semibold))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .foregroundStyle(isSelected ? Color.coffeeRoastDark : Color.coffeeRoastDark)
            .background(isSelected ? Color.proba1 : Color.proba2.opacity(0.45))
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }

}

// 4. МОДИФИКАТОРЫ ТОЛЬКО ДЛЯ КАРТИНОК (Image)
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

// 5. САМОСТОЯТЕЛЬНЫЙ БЛОК-КАРТОЧКА (стоит ВНЕ всех extension)
struct OptionSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundStyle(Color.coffeeRoastDark)
            
            content
        }
        .padding()
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
