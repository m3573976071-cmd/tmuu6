import SwiftUI

// MARK: - 主界面（标签页）
struct ContentView: View {
    var body: some View {
        TabView {
            BMICalculatorView()
                .tabItem {
                    Label("BMI / BMR", systemImage: "heart.fill")
                }
            
            AreaCalculatorView()
                .tabItem {
                    Label("Площадь", systemImage: "square.on.circle.fill")
                }
        }
    }
}

// MARK: - BMI & BMR 计算器
struct BMICalculatorView: View {
    @State private var age = ""
    @State private var height = ""
    @State private var weight = ""
    @State private var isMale = true
    @State private var activityLevel = 2
    @State private var result = ""

    private let activities = ["Минимальная", "Низкая", "Средняя", "Высокая", "Очень высокая"]
    private let coefficients: [Double] = [1.2, 1.375, 1.55, 1.725, 1.9]

    var body: some View {
        NavigationStack {
            Form {
                Section("Личные данные") {
                    TextField("Возраст", text: $age).keyboardType(.numberPad)
                    TextField("Рост (см)", text: $height).keyboardType(.decimalPad)
                    TextField("Вес (кг)", text: $weight).keyboardType(.decimalPad)

                    Picker("Пол", selection: $isMale) {
                        Text("Женщина").tag(false)
                        Text("Мужчина").tag(true)
                    }
                    .pickerStyle(.segmented)

                    Picker("Активность", selection: $activityLevel) {
                        ForEach(0..<activities.count, id: \.self) { i in
                            Text(activities[i]).tag(i)
                        }
                    }
                }

                Button("Рассчитать") {
                    computeBMI_BMR()
                }
                .frame(maxWidth: .infinity)
                .foregroundColor(.white)
                .padding()
                .background(.blue)
                .cornerRadius(10)
                .listRowInsets(EdgeInsets())

                Section("Результат") {
                    Text(result)
                }
            }
            .navigationTitle("BMI / BMR")
        }
    }

    private func computeBMI_BMR() {
        guard let a = Double(age),
              let h = Double(height),
              let w = Double(weight),
              a > 0, h > 0, w > 0 else {
            result = "Ошибка: введите корректные данные"
            return
        }

        let hM = h / 100
        let bmi = w / (hM * hM)
        let bmiText: String

        switch bmi {
        case ..<18.5: bmiText = "Недостаточный вес"
        case 18.5..<25: bmiText = "Норма"
        case 25..<30: bmiText = "Избыточный вес"
        default: bmiText = "Ожирение"
        }

        let bmr: Double
        if isMale {
            bmr = 88.362 + 13.397*w + 4.799*h - 5.677*a
        } else {
            bmr = 447.593 + 9.247*w + 3.098*h - 4.330*a
        }

        let kkal = bmr * coefficients[activityLevel]

        result = """
        📊 BMI: \(String(format: "%.1f", bmi)) → \(bmiText)
        🔥 BMR: \(String(format: "%.0f", bmr)) ккал/день
        🏃 Ккал/день: \(String(format: "%.0f", kkal))
        """
    }
}

// MARK: - 面积计算器
struct AreaCalculatorView: View {
    @State private var shape = 0
    @State private var a = ""
    @State private var b = ""
    @State private var c = ""
    @State private var result = ""

    private let shapes = ["Прямоугольник", "Квадрат", "Прям. треугольник", "Треугольник", "Параллелограмм"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Фигура") {
                    Picker("Выберите", selection: $shape) {
                        ForEach(0..<shapes.count, id: \.self) { i in
                            Text(shapes[i]).tag(i)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Параметры") {
                    switch shape {
                    case 0:
                        TextField("Длина", text: $a).keyboardType(.decimalPad)
                        TextField("Ширина", text: $b).keyboardType(.decimalPad)
                    case 1:
                        TextField("Сторона", text: $a).keyboardType(.decimalPad)
                    case 2:
                        TextField("Катет 1", text: $a).keyboardType(.decimalPad)
                        TextField("Катет 2", text: $b).keyboardType(.decimalPad)
                    case 3:
                        TextField("Сторона a", text: $a).keyboardType(.decimalPad)
                        TextField("Сторона b", text: $b).keyboardType(.decimalPad)
                        TextField("Сторона c", text: $c).keyboardType(.decimalPad)
                    case 4:
                        TextField("Основание", text: $a).keyboardType(.decimalPad)
                        TextField("Высота", text: $b).keyboardType(.decimalPad)
                    default: EmptyView()
                    }
                }

                Button("Рассчитать площадь") {
                    computeArea()
                }
                .frame(maxWidth: .infinity)
                .foregroundColor(.white)
                .padding()
                .background(.green)
                .cornerRadius(10)
                .listRowInsets(EdgeInsets())

                Section("Результат") {
                    Text(result)
                }
            }
            .navigationTitle("Площадь фигур")
        }
    }

    private func computeArea() {
        let numA = Double(a) ?? 0
        let numB = Double(b) ?? 0
        let numC = Double(c) ?? 0

        var area = 0.0
        var formula = ""

        switch shape {
        case 0:
            area = numA * numB
            formula = "a × b"
        case 1:
            area = numA * numA
            formula = "a²"
        case 2:
            area = numA * numB / 2
            formula = "(a×b)/2"
        case 3:
            let s = (numA + numB + numC) / 2
            area = sqrt(s*(s-numA)*(s-numB)*(s-numC))
            formula = "Герон"
        case 4:
            area = numA * numB
            formula = "a × h"
        default: break
        }

        if area > 0 {
            result = String(format: "Площадь: %.2f см²\nФормула: %@", area, formula)
        } else {
            result = "Ошибка: введите корректные значения"
        }
    }
}

// MARK: - 预览
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
