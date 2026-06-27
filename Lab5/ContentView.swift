import SwiftUI

struct ContentView: View {

    //Состояния для выбранных опций
    @State private var selectedSize = "M"
    @State private var selectedMilk = "Обычное"
    @State private var selectedSyrup = "Карамель"
    @State private var amountOfCups = 1

    //Опции
    let sizeOptions = ["S", "M", "L"]
    let milkOptions = ["Без молока", "Обычное", "Овсяное", "Кокосовое"]
    let syrupOptions = ["Без сиропа", "Карамель", "Ваниль", "Лесной орех"]

    // Вычисляемый свойства 
    var basePrice: Int {
        switch selectedSize {
        case "S": return 150
        case "M": return 200
        case "L": return 300
        default: return 0
        }
    }

    var milkPrice: Int {
        switch selectedMilk {
        case "Без молока": return 0
        case "Обычное": return 30
        case "Овсяное": return 60
        case "Кокосовое": return 70
        default: return 0
        }
    }

    var syrupPrice: Int {
        switch selectedSyrup {
        case "Без сиропа": return 0
        case "Карамель": return 40
        case "Ваниль": return 40
        case "Лесной орех": return 50
        default: return 0
        }
    }

    var totalPerCup: Int {
        basePrice + milkPrice + syrupPrice
    }

    var totalOrder: Int {
        totalPerCup * amountOfCups
    }

    // Интерфейс
    var body: some View {
        NavigationStack {
            Form {

                // Превью 
                Section {
                    HStack {
                        Spacer()
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(.brown.opacity(0.25))
                                .frame(width: 120, height: 160)

                            RoundedRectangle(cornerRadius: 16)
                                .fill(.brown.opacity(0.35))
                                .frame(width: 90, height: 130)

                            Text(selectedSize)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                        }
                        Spacer()
                    }
                }

               
                Section("Размер напитка") {
                    Picker("Размер", selection: $selectedSize) {
                        ForEach(sizeOptions, id: \.self) { size in
                            Text(size)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                // MARK: - Milk
                Section("Тип молока") {
                    Picker("Молоко", selection: $selectedMilk) {
                        ForEach(milkOptions, id: \.self) { milk in
                            Text(milk)
                        }
                    }
                }

                // MARK: - Syrup
                Section("Сироп") {
                    Picker("Сироп", selection: $selectedSyrup) {
                        ForEach(syrupOptions, id: \.self) { syrup in
                            Text(syrup)
                        }
                    }
                }

                // MARK: - Cups
                Section("Количество стаканчиков") {
                    Stepper("Стаканчиков: \(amountOfCups)",
                            value: $amountOfCups,
                            in: 1...10)
                }

                // MARK: - Total
                Section("Итог") {
                    Row(title: "Базовая стоимость", price: basePrice)
                    Row(title: "Молоко", price: milkPrice)
                    Row(title: "Сироп", price: syrupPrice)
                    Row(title: "Итого за стакан", price: totalPerCup)
                    Row(title: "Итого за заказ", price: totalOrder, isHighlighted: true)
                }
            }
            .navigationTitle("Coffee")
        }
    }
}

#Preview {
    ContentView()
}
