import Foundation

//1. Enum - перечисления(тип данных, с ограниченным набором вариантов)
//создаем собствеенный тип данных который принимает значения которые я прописала
enum Season {
    case winter, spring, summer, autumn
}
//ф-ция принимает время года и возращает его описание с температурой
func seasonDescription(_ season: Season) -> String {
    switch season {
    case .winter: return "Зима: обычно от -25 до -5°С"
    case .spring: return "Весна: от +5 до +15°С"
    case .summer: return "Лето: от +20 до +35°С"
    case .autumn: return "Осень: от +5 до +10°С"
    }
}
print("Задание 1:", seasonDescription(.winter))

//перечисление планет с числовыми(raw) значениями

enum Planet: Int {
    case mercury = 1, venus, earth, mars, jupiter, saturn, uranus, neptune
}

//ф-ция возвращает планету по ее порядковому номеру 
func planet(byOrder number: Int) -> Planet? {
    //Planet?-опциональный тип 
    return Planet(rawValue: number)// rawValue пытается создать планету из числа,
    //  вернет nil если числа нет в перечислении
}

print("Задание 2:", planet(byOrder: 3) ?? "Нет планеты")

enum Shape {
    case circle(radius: Double)
    case rectangle(width: Double, height: Double)
    case triangle(base: Double, height: Double)
}

func area(of shape: Shape) -> Double {
    switch shape {
    case .circle(let r): return Double.pi * r * r
    case .rectangle(let w, let h): return w * h
    case .triangle(let b, let h): return 0.5 * b * h
    }
}
print("Задание 3:", area(of: .circle(radius: 5)))

enum Coin {
    case one, two, five, ten
    //возвращает числовое значение монеты
    var value: Int {
        switch self {
        case .one: return 1
        case .two: return 2
        case .five: return 5
        case .ten: return 10
        }
    }
}
// Функция считает общую сумму всех монет в массиве
func totalValue(of coins: [Coin]) -> Int {
    //пребразуем через map массив монет в массив их значений
    //и складываем 
    return coins.map { $0.value }.reduce(0, +)
}
print("Задание 4:", totalValue(of: [.one, .five, .ten]))

//2. Ошибки и их обработка

enum AgeError: Error {
    case negative, tooYoung, tooOld
}

func checkAge(_ age: Int) throws -> String {
    if age < 0 { throw AgeError.negative }
    if age < 18 { throw AgeError.tooYoung }
    if age > 90 { throw AgeError.tooOld }
    return "Доступ разрешен"
}

do {
    print("Задание 5:", try checkAge(25))
} catch {
    print("Задание 5: Ошибка:", error)
}

// Перечисление математических ошибок
enum MathError: Error {
    case divisionByZero 
}

func safeDivide(a: Double, b: Double) throws -> Double {
    if b == 0 { throw MathError.divisionByZero }
    return a / b
}

do {
    print("Задание 6:", try safeDivide(a: 10, b: 2))
} catch {
    print("Задание 6: Ошибка:", error)
}

enum RegistrationError: Error {
    case emptyUsername, shortPassword, invalidEmail
}

func registerUser(username: String, password: String, email: String) throws -> String {
    if username.isEmpty { throw RegistrationError.emptyUsername }
    if password.count < 6 { throw RegistrationError.shortPassword }
    if !email.contains("@") { throw RegistrationError.invalidEmail }
    return "Регистрация успешна"
}

do {
    print("Задание 7:", try registerUser(username: "Polina", password: "123456", email: "test@mail.com"))
} catch {
    print("Задание 7: Ошибка:", error)
}

//3. Замыкания(ф-ция которую можно передать как значение)

// Функция применяет преобразование (transform) к каждому числу в массиве
func applyToEach(_ numbers: [Int], transform: (Int) -> Int) -> [Int] {
    // map проходит по каждому элементу и применяет к нему transform
    return numbers.map(transform)
}
print("Задание 8 (удвоение):", applyToEach([1,2,3], transform: { $0 * 2 }))
print("Задание 8 (квадрат):", applyToEach([1,2,3], transform: { $0 * $0 }))

//Фильтрация с замыканием
func filterStrings(_ strings: [String], predicate: (String) -> Bool) -> [String] {
    return strings.filter(predicate)
}
print("Задание 9 (длиннее 5):", filterStrings(["apple", "banana", "kiwi"], predicate: { $0.count > 5 }))
print("Задание 9 (начинаются на 'a'):", filterStrings(["apple", "banana", "kiwi"], predicate: { $0.hasPrefix("a") }))
//создает замыкание 
func makeMultiplier(_ multiplier: Int) -> (Int) -> Int {
    return { value in value * multiplier }
}
//замыкания для умножения
let triple = makeMultiplier(3)
let quintuple = makeMultiplier(5)
print("Задание 10 (x3):", triple(4))
print("Задание 10 (x5):", quintuple(4))
//makeMultiplier(3)
//     |
//возвращает { value * 3 }
//     |
//triple хранит multiplier = 3

//makeMultiplier(5)
        |
//возвращает { value * 5 }
        |
//quintuple хранит multiplier = 5

