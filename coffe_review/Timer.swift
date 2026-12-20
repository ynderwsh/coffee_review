/*import SwiftUI

// 1. Модель одного этапа — сама по себе, закрыта скобкой }
struct BrewStep: Identifiable {
    let id = UUID()
    let title: String
    let startTime: Int
    let targetWater: Int
}

// 2. Экран таймера — отдельный блок СРАЗУ ПОД BrewStep
struct TimerStepView: View {
    // Входные данные (то, что приходит с прошлого экрана)
    let method: BrewMethod
    let coffeeWeight: Double
    let totalWater: Int
    
    // Состояние таймера
    @State private var secondsElapsed: Int = 0
    @State private var isRunning: Bool = false
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    
    
    // Вот СЮДА вставляй steps, currentStep, nextStep, countdownSeconds
    private var steps: [BrewStep] {
        // ... твой код расчёта ...
    }
    
    var body: some View {
        
        NavigationLink {
            TimerStepsView(
                
            )
        } label: {
            Text("Далее: этапы вливания")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundStyle(Color.coffeeCreamBg)
                .background(Color.coffeeRoastDark)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .padding(.top, 8)
        // ... здесь будет интерфейс ...
    }
}
*/
