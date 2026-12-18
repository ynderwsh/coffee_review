import SwiftUI

struct BrewStepsView: View {
    let method: BrewMethod
    let coffeeWeight: Double
    let ratio: Double
    let totalWater: Int
    
    // Пример простого расчёта блуминга (3× веса кофе)
    private var bloomWater: Int {
        Int((coffeeWeight * 3).rounded())
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                OptionSection(title: "Параметры") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Метод: \(method.name)")
                        Text("Кофе: \(coffeeWeight, specifier: "%.1f") г")
                        Text("Ratio: 1:\(ratio, specifier: "%.1f")")
                        Text("Всего воды: \(totalWater) г")
                            .bold()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(Color.coffeeRoastDark)
                }
                
                OptionSection(title: "Первый этап (Блуминг)") {
                    Text("Влей \(bloomWater) г воды и подожди 45 секунд.")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.coffeeRoastDark)
                }
            }
            .padding()
        }
        .background(Color.coffeeCreamBg.ignoresSafeArea())
        .navigationTitle("Заваривание")
    }
}
