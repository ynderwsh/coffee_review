import SwiftUI
import Combine

struct BrewStep: Identifiable {
    let id = UUID()
    let title: String
    let startTime: Double
    let targetWater: Int
}

struct TimerStepView: View {
    let method: BrewMethod
    let coffeeWeight: Double
    let totalWater: Int
    
    @State private var secondsElapsed: Double = 0
    @State private var isRunning: Bool = false
    let timer = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()
    
    private var steps: [BrewStep] {
        let bloom = Int((coffeeWeight * 3).rounded())
        let pour = (totalWater - bloom) / 3
        return [
            BrewStep(title: "Блуминг", startTime: 0, targetWater: 45),
            BrewStep(title: "Второй влив", startTime: 45, targetWater: 110),
            BrewStep(title: "Третий влив", startTime: 90, targetWater: 175),
            BrewStep(title: "Четвёртый влив", startTime: 135, targetWater: 240),
            BrewStep(title: "Снимай воронку", startTime: 180, targetWater: 240)
                ]
    }
    
    struct BrewRecipe: Identifiable {
        let id = UUID()
        let name: String
        let method: BrewMethod
        let coffeeWeight: Double
        let totalWater: Int
        let steps: [BrewStep]
    }

    private var backgroundColor: Color{
        switch currentStep?.title{
        case "Блуминг":
               return Color.orange.opacity(0.25)
           case "Второй влив":
               return Color.blue.opacity(0.25)
           case "Третий влив":
               return Color.green.opacity(0.25)
           case "Четвёртый влив":
               return Color.purple.opacity(0.25)
            case "Снимай воронку":
                return Color.red.opacity(0.25)
           default:
               return Color(.systemBackground)
        }
    }
    
    
    // 2. Текущий этап: последний шаг, время которого уже наступило
    private var currentStep: BrewStep? {
        steps.last { $0.startTime <= secondsElapsed }
    }

    // 3. Следующий этап: первый шаг, время которого ещё впереди
    private var nextStep: BrewStep? {
        steps.first { $0.startTime > secondsElapsed }
    }

    
    var body: some View {
        ZStack{
            backgroundColor
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.5), value: currentStep?.id)

            
            VStack{
                if let step = currentStep{
                    if step.title == "Снимай воронку"{
                        Text(step.title)
                        Text("Заваривание окончено")
                        
                    } else {
                        Text("Влей до \(step.targetWater) г.")
                    }
                }
                
                
                
                Text(String(format: "%.2f", secondsElapsed))
                    .font(.system(size: 64, weight: .bold, design: .monospaced))
                
                if let next = nextStep{
                    let remaining = Double(next.startTime) - secondsElapsed
                    Text("Next step \(next.title) across \((Int(ceil(remaining)))) secund")
                }
                
            
                Button(isRunning ? "Stop" : "Start" ){
                    isRunning.toggle()
                
                }
                
                Button("Reset") {
                    isRunning = false
                    secondsElapsed = 0
                }
                
            }
            .onReceive(timer) { _ in
                if isRunning {
                    if let lastTime = steps.last?.startTime, secondsElapsed >= lastTime {
                        isRunning = false
                    } else {
                        secondsElapsed += 0.01
                    }
                }
            }
        }
    }
}





#Preview {
        NavigationStack {
            TimerStepView(
                method: brewMethods[0],
                coffeeWeight: 15,
                totalWater: 240
            )
        }
    }
