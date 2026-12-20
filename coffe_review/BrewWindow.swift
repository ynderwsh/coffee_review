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

    // Порция одного вливания (остаток воды делим на 3)
    private var pourStep: Int {
        (totalWater - bloomWater) / 3
    }

    // Цифры на весах на каждом этапе
    private var secondPourTarget: Int {
        bloomWater + pourStep
    }

    private var thirdPourTarget: Int {
        secondPourTarget + pourStep
    }

    private var fourthPourTarget: Int {
        totalWater // чтобы из-за округления в конце всегда сходилось ровно с общим объёмом
    }
    
    private var totalTime: Int { 180 }
    private var bloomWaterTime: Int { 180 - 135 }
    private var secondPourTargetTime: Int { bloomWaterTime + 45 }
    private var thirdPourTargetTime: Int { secondPourTargetTime + 45 }
    private var fourthPourTargetTime: Int { thirdPourTargetTime + 45 }
    
    var body: some View {
        ScrollView {
            VStack(spacing: -4) {
                OptionSection(title: "Параметры") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Метод: \(method.name)")
                        Text("Кофе: \(coffeeWeight, specifier: "%.1f") г")
                        Text("Ratio: 1:\(ratio, specifier: "%.1f")")
                        Text("Всего воды: \(totalWater) г")
                            .bold()
                            .foregroundStyle(Color.coffeeRoastDark)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(Color.coffeeRoastDark)
                }
                
                OptionSection(title: "Первый этап (Блуминг)") {
                    Text("Влей \(bloomWater) г воды и подожди \(bloomWaterTime) секунд.")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.coffeeRoastDark)
                }
                
                OptionSection(title: "Второй влив воды") {
                    Text("Влей \(secondPourTarget) г воды и подожди \(secondPourTargetTime) секунд.")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.coffeeRoastDark)
                }
                
                OptionSection(title: "Третий влив воды") {
                    Text("Влей \(thirdPourTarget) г воды и подожди \(thirdPourTargetTime) секунд.")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.coffeeRoastDark)
                }
                
                OptionSection(title: "Четвертый влив воды") {
                    Text("Влей \(fourthPourTarget) г воды и подожди \(fourthPourTargetTime) секунд.")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.coffeeRoastDark)
                }
                
                OptionSection(title: "Итог") {
                    Text("Ты влил \(totalWater) г воды и подождал \(totalTime) секунд или \(totalTime / 60) минуты.")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color.coffeeRoastDark)
                }
                
                // Кнопка теперь внутри ScrollView — сразу под блоком "Итог"
                NavigationLink {
                    TimerStepView(
                        method: method,
                        coffeeWeight: coffeeWeight,
                        totalWater: totalWater
                    )
                } label: {
                    Text("Начинаем заваривание")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .foregroundStyle(Color.coffeeCreamBg)
                        .background(Color.coffeeRoastDark)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .padding(.top, 10)
            }
            .padding()
        }
        .background(Color.coffeeCreamBg.ignoresSafeArea())
        .navigationTitle("Заваривание")
    }
}

#Preview {
    NavigationStack {
        BrewStepsView(
            method: brewMethods[0],
            coffeeWeight: 15,
            ratio: 16,
            totalWater: 240
        )
    }
}
