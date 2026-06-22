import Foundation

// Задание 1. Rectangle


struct Rectangle {
    var width: Double
    var height: Double

    func area() -> Double {
        return width * height
    }
    //изменяем свойства структуры
    mutating func scale(by factor: Double) {
        width *= factor
        height *= factor
    }
}

func demoRectangle() {

    print(" Задание 1: Rectangle ")
    var rect = Rectangle(width: 3.0, height: 4.0)
    print("Исходный прямоугольник: width = \(rect.width), height = \(rect.height)")
    print("Площадь: \(rect.area())")
    rect.scale(by: 2.0)
    print("После масштабирования (x2): width = \(rect.width), height = \(rect.height)")
    print("Новая площадь: \(rect.area())")
    print()
}


// Задание 2. Vehicle / ElectricCar


class Vehicle {
    var brand: String
    var maxSpeed: Int

    init(brand: String, maxSpeed: Int) {
        //собственные инициализаторы
        self.brand = brand
        self.maxSpeed = maxSpeed
    }

    func describe() -> String {
        return "\(brand), макс. скорость: \(maxSpeed) км/ч"
    }
}

class ElectricCar: Vehicle {
    var batteryCapacity: Int

    //инициализируем наследуемые свойства
    init(brand: String, maxSpeed: Int, batteryCapacity: Int) {
        self.batteryCapacity = batteryCapacity
        //вывод инициализатора родительского класса
        super.init(brand: brand, maxSpeed: maxSpeed)
    }

    override func describe() -> String {
        return "\(brand), макс. скорость: \(maxSpeed) км/ч, емкость батареи: \(batteryCapacity) кВт·ч"
    }
}

func demoVehicle() {
    print(" Задание 2: Vehicle / ElectricCar ")
    let car = Vehicle(brand: "BMW", maxSpeed: 240)
    print("Обычное авто: \(car.describe())")

    let tesla = ElectricCar(brand: "Tesla", maxSpeed: 250, batteryCapacity: 100)
    print("Электромобиль: \(tesla.describe())")
    print()
}


// Задание 3. User / Admin / Guest


class User {
    var login: String
    var email: String

    init(login: String, email: String) {
        self.login = login
        self.email = email
    }
}

class Admin: User {
    var accessLevel: Int

    init(login: String, email: String, accessLevel: Int) {
        self.accessLevel = accessLevel
        super.init(login: login, email: email)
    }

    func role() -> String {
        return "Администратор (логин: \(login), уровень доступа: \(accessLevel))"
    }
}

class Guest: User {
    var expirationDays: Int

    init(login: String, email: String, expirationDays: Int) {
        self.expirationDays = expirationDays
        //вывод инициализатора родительского класса
        super.init(login: login, email: email)
    }

    func role() -> String {
        return "Гость (логин: \(login), доступ истекает через \(expirationDays) дней)"
    }
}

func demoUsers() {
    print(" Задание 3: User / Admin / Guest ")
    //экземпляры:
    let admin = Admin(login: "root", email: "root@example.com", accessLevel: 10)
    let guest = Guest(login: "guest123", email: "guest@example.com", expirationDays: 7)

    print(admin.role())
    print(guest.role())
    print()
}


// Задание 4. Temperature


struct Temperature {
    //хранимое свойство
    var celsius: Double

    //вычисляемое свойство
    var fahrenheit: Double {
        get {
            // F = C * 9/5 + 32
            return celsius * 9.0 / 5.0 + 32.0
        }
        //пересчитываем обратно в цельсии
        set {
            // C = (F - 32) * 5/9
            celsius = (newValue - 32.0) * 5.0 / 9.0
        }
    }
    //свойствл только для чтения
    var kelvin: Double {
        // K = C + 273.15
        return celsius + 273.15
    }
}

func demoTemperature() {
    print(" Задание 4: Temperature ")
    //создание экземпляра
    var temp = Temperature(celsius: 25.0)
    print("Цельсий: \(temp.celsius)")
    //чтение через fahrenheit и kelvin
    print("Фаренгейт (геттер): \(temp.fahrenheit)")
    print("Кельвин (только чтение): \(temp.kelvin)")

    //устаовка значения через fahrenheit
    temp.fahrenheit = 212.0
    print("После установки через fahrenheit = 212:")
    print("Цельсий: \(temp.celsius)")
    print("Кельвин: \(temp.kelvin)")
    print()
}


// Задание 5. Counter


struct Counter {
    //приватное свойство
    private(set) var value: Int = 0

    mutating func increment() {
        value += 1
    }

    mutating func decrement() {
        value -= 1
    }

    mutating func reset() {
        value = 0
    }
}

func demoCounter() {
    print(" Задание 5: Counter ")
    var counter = Counter()
    print("Начальное значение: \(counter.value)")

    counter.increment()
    counter.increment()
    print("После двух increment(): \(counter.value)")

    counter.decrement()
    print("После decrement(): \(counter.value)")

    counter.reset()
    print("После reset(): \(counter.value)")

    // Следующая строка НЕ скомпилируется (проверка контроля доступа):
    print("Прямое присваивание counter.value = 10 запрещено (private(set)).")
    print()
}


// Задание 6. Journal


class Journal {
    private var entries: [String] = []

    func addEntry(_ entry: String) {
        entries.append(entry)
    }

    func allEntries() -> [String] {
        return entries
    }

    var totalEntries: Int {
        return entries.count
    }

    func removeLastEntry() -> String? {
        return entries.popLast()
    }
}

func demoJournal() {
    print(" Задание 6: Journal ")
    let journal = Journal()

    journal.addEntry("Первая запись")
    journal.addEntry("Вторая запись")
    journal.addEntry("Третья запись")

    print("Все записи:", journal.allEntries())
    print("Всего записей: \(journal.totalEntries)")

    if let removed = journal.removeLastEntry() {
        print("Удалена запись: \(removed)")
    } else {
        print("Журнал пуст, удалять нечего")
    }

    print("Оставшиеся записи:", journal.allEntries())
    print("Всего записей: \(journal.totalEntries)")

    // Следующая строка НЕ скомпилируется (entries приватный):
    // journal.entries.append("Нельзя так")
    print("Прямой доступ к массиву entries невозможен (private).")
    print()
}


// Запуск всех демо


func runAllDemos() {
    demoRectangle()
    demoVehicle()
    demoUsers()
    demoTemperature()
    demoCounter()
    demoJournal()
}

runAllDemos()


