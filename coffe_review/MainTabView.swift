import SwiftUI

struct MainTabView: View {
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    @State private var selectedMethod: BrewMethod? = nil

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    OptionSection(title: "Choose your brewing method") {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(brewMethods) { method in
                                Button(method.name) {
                                    selectedMethod = method
                                }
                                .coffeeOptionButtonStyle(isSelected: selectedMethod == method)
                            }
                        }
                    }
                }
                .padding()
            }
            .background(Color.coffeeCreamBg.ignoresSafeArea())
            .navigationTitle("Your choice")
            .foregroundStyle(Color.coffeeRoastDark)
            .sheet(item: $selectedMethod) { method in
                RatioSelectionView(method: method)
                    .presentationDetents([.large])
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct RatioSelectionView: View {
    let method: BrewMethod
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    let ratios = ["1:14", "1:15", "1:16", "1:17"]
    
    @State private var customRatio: Double
    @State private var selectedRatio: String
    @State private var coffeeWeight: Double
    
    @State private var showWeightAlert = false
    @State private var weightInputText = ""
    @State private var showRatioAlert = false
    @State private var ratioInputText = ""

    init(method: BrewMethod) {
        self.method = method
        _coffeeWeight = State(initialValue: method.defaultWeight)
        _customRatio = State(initialValue: method.defaultRatio)
        
        let initialRatioText = method.defaultRatio.truncatingRemainder(dividingBy: 1) == 0
            ? "1:\(Int(method.defaultRatio))"
            : "1:\(String(format: "%.1f", method.defaultRatio))"
        _selectedRatio = State(initialValue: initialRatioText)
        
        UISlider.appearance().thumbTintColor = UIColor(Color.coffeeRoastDark)
        UISlider.appearance().minimumTrackTintColor = UIColor(Color.coffeeRoastDark)
        UISlider.appearance().maximumTrackTintColor = UIColor(Color.coffeeRoastDark.opacity(0.25))
    }
    
    private var ratioDescription: String {
        switch customRatio {
        case ..<14.5:
            return "Очень плотный, насыщенный вкус"
        case 14.5...16.5:
            return "Сбалансированная чашка (классика)"
        default:
            return "Лёгкий, чайный и более чистый вкус"
        }
    }
    
    private var totalWater: Int {
        Int((coffeeWeight * customRatio).rounded())
    }
    
    var body: some View {
        NavigationStack { // <-- 1. NavigationStack теперь СНАРУЖИ
            ScrollView {  // <-- 2. ScrollView ВНУТРИ него
                VStack(spacing: 16) {
                    
                    // 1. Готовые кнопки ratio
                    OptionSection(title: "Соотношение для \(method.name)") {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(ratios, id: \.self) { ratio in
                                Button(ratio) {
                                    selectedRatio = ratio
                                    if let number = Double(ratio.split(separator: ":").last ?? "") {
                                        customRatio = number
                                    }
                                }
                                .coffeeOptionButtonStyle(isSelected: selectedRatio == ratio)
                            }
                        }
                    }
                    
                    // 2. Вес кофе
                    OptionSection(title: "Вес кофе") {
                        VStack(spacing: 12) {
                            HStack {
                                Button {
                                    weightInputText = String(format: "%.1f", coffeeWeight)
                                    showWeightAlert = true
                                } label: {
                                    Text(coffeeWeight.truncatingRemainder(dividingBy: 1) == 0
                                         ? "\(Int(coffeeWeight)) г"
                                         : String(format: "%.1f г", coffeeWeight))
                                        .font(.title2.bold())
                                        .foregroundStyle(Color.coffeeRoastDark)
                                        .underline()
                                }
                                .buttonStyle(.plain)
                                
                                Spacer()
                                
                                Text("Воды: \(totalWater) г")
                                    .font(.headline)
                                    .foregroundStyle(Color.coffeeRoastDark)
                            }
                            
                            Slider(value: $coffeeWeight, in: method.minWeight...method.maxWeight, step: 0.5)
                                .tint(Color.coffeeRoastDark)
                        }
                    }

                    // 3. Свой ratio
                    OptionSection(title: "Свой ratio") {
                        VStack(spacing: 12) {
                            HStack {
                                Button {
                                    ratioInputText = String(format: "%.1f", customRatio)
                                    showRatioAlert = true
                                } label: {
                                    Text("1:\(customRatio, specifier: "%.1f")")
                                        .font(.title2.bold())
                                        .foregroundStyle(Color.coffeeRoastDark)
                                        .underline()
                                }
                                .buttonStyle(.plain)
                                
                                Spacer()
                                
                                Text("Воды: \(totalWater) г")
                                    .font(.headline)
                                    .foregroundStyle(Color.coffeeRoastDark)
                            }
                            
                            Slider(value: $customRatio, in: 10...20, step: 0.5)
                                .tint(Color.coffeeRoastDark)
                                .onChange(of: customRatio) { _, newValue in
                                    let formatted = newValue.truncatingRemainder(dividingBy: 1) == 0
                                        ? "1:\(Int(newValue))"
                                        : "1:\(String(format: "%.1f", newValue))"
                                    selectedRatio = formatted
                                }
                            
                            Text(ratioDescription)
                                .font(.footnote)
                                .foregroundStyle(Color.coffeeRoastDark.opacity(0.7))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    
                    // 4. Кнопка перехода на новый экран
                    NavigationLink {
                        BrewStepsView(
                            method: method,
                            coffeeWeight: coffeeWeight,
                            ratio: customRatio,
                            totalWater: totalWater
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
                    
                }
                .padding()
            }
            .background(Color.coffeeCreamBg.ignoresSafeArea())
            .navigationTitle(method.name)
            .alert("Вес кофе (г)", isPresented: $showWeightAlert) {
                TextField("Например, 15.5", text: $weightInputText)
                    .keyboardType(.decimalPad)
                
                Button("ОК") {
                    let normalized = weightInputText.replacingOccurrences(of: ",", with: ".")
                    if let newValue = Double(normalized) {
                        coffeeWeight = min(max(newValue, method.minWeight), method.maxWeight)
                    }
                }
                Button("Отмена", role: .cancel) { }
            } message: {
                Text("Введите значение от \(Int(method.minWeight)) до \(Int(method.maxWeight)) г")
            }
            .alert("Свой ratio (1:X)", isPresented: $showRatioAlert) {
                TextField("Например, 15.5", text: $ratioInputText)
                    .keyboardType(.decimalPad)
                
                Button("ОК") {
                    let normalized = ratioInputText.replacingOccurrences(of: ",", with: ".")
                    if let newValue = Double(normalized) {
                        customRatio = min(max(newValue, 10), 20)
                    }
                }
                Button("Отмена", role: .cancel) { }
            } message: {
                Text("Введите число от 10 до 20")
            }
        } // <-- 3. Закрывающая скобка для NavigationStack
    }
}

#Preview {
    MainTabView()
}
