import Foundation


// Блок №1. Простые данные


// Задание №1
func describeUser(name: String, age: Int, city: String) -> String {
    return "Меня зовут \(name), мне \(age) лет, я живу в городе \(city)."
}

// Пример вызова
print("Задание 1:")
print(describeUser(name: "Полина", age: 19, city: "Пермь"))


// Задание №2
func analyzeNumbers(_ numbers: [Int]) -> (min: Int, max: Int, average: Double) {
    //если массив пустой тогда 0
    let minValue = numbers.min() ?? 0
    let maxValue = numbers.max() ?? 0
    let avg = Double(numbers.reduce(0, +)) / Double(numbers.count)
    //(numbers.reduce(0, +)) метод суммирования элементов в массиве
    //0-начальное значение аккумулятора 
    //+ — операция, которая последовательно применяется к каждому элементу массива.
    return (minValue, maxValue, avg)
}

// Пример вызова
print("Задание 2:")
let stats = analyzeNumbers([1, 5, 10, -3, 8])
print("min:", stats.min, "max:", stats.max, "avg:", stats.average)


// Задание №3
func uniqueCount(_ items: [String]) -> Int {
    return Set(items).count
    //set-коллекция уникальных элементов
}

// Пример вызова
print("Задание 3:")
print(uniqueCount(["a", "b", "a", "c", "b"]))




// Блок №2. Условия и циклы


// Задание №4 — вариант 1 (isMultiple)
func isEven1(_ number: Int) -> Bool {
    return number.isMultiple(of: 2)
}

// Задание №4 — вариант 2 
func isEven2(_ number: Int) -> Bool {
    return number % 2 == 0
}

// Примеры вызова
print("Задание 4: ")
print(isEven1(10))
print(isEven2(11))


// Задание №5
func timeOfDay(for hour: Int) -> String {
    switch hour {
    //используем полуоткрытый диапзон то есть 1 число входит а второе нет
    case 6..<12: return "утро"
    case 12..<18: return "день"
    case 18..<24: return "вечер"
    case 0..<6: return "ночь"
    default: return "Некорректный час"
    }
}

// Пример вызова
print("Задание 5: ")
print(timeOfDay(for: 15))


// Задание №6
func printDays(for day: String) {
    switch day.lowercased() {
    case "понедельник":
        print("Понедельник"); fallthrough
    case "вторник":
        print("Вторник"); fallthrough
    case "среда":
        print("Среда"); fallthrough
    case "четверг":
        print("Четверг"); fallthrough
    case "пятница":
        print("Пятница"); fallthrough
    case "суббота":
        print("Суббота"); fallthrough
    case "воскресенье":
        print("Воскресенье")
    default:
        print("Это не день недели")
    }
}

// Пример вызова
print("Задание 6: ")
printDays(for: "среда")


// Задание №7
func sumUpTo(_ n: Int) -> Int {
    var sum = 0
    //закрытый диапазон(включаем все числа промежутка)
    for i in 1...n {
        sum += i
    }
    return sum
}

// Пример вызова
print("Задание 7: ")
print(sumUpTo(10))


// Задание №8
//ищем наименьший делитель числа
func firstDivisor(of number: Int) -> Int? {
    if number <= 2 { return nil }
    var i = 2
    while i < number {
        if number % i == 0 {
            return i
        }
        i += 1
    }
    return nil
}

// Пример вызова
print("Задание 8: ")
print(firstDivisor(of: 91) ?? "Простое")
//если значение равно нулю то выведет "Простое"




// Блок №3. Функции


// Задание №9
//анализ результатов
func analyzeGrades(_ grades: [Int]) -> (passed: Int, failed: Int, average: Double) {
    //filter создает массив оставляя элементы удовлетворяющие условию
    let passed = grades.filter { $0 >= 40 }.count
    let failed = grades.filter { $0 < 40 }.count
    let average = Double(grades.reduce(0, +)) / Double(grades.count)
    return (passed, failed, average)
}

// Пример вызова
print("Задание 9: ")
let gradeStats = analyzeGrades([20, 50, 100, 39, 40])
print(gradeStats)


// Задание №10
let guests = [
    "Анна": "Россия",
    "John": "USA",
    "Maria": "Spain"
]

func greetGuest(name: String) -> String {
    if let country = guests[name] {
        return "\(name) из \(country). Добро пожаловать!"
    } else {
        return "Гость не найден"
    }
}

// Пример вызова
print("Задание 10: ")
print(greetGuest(name: "Анна"))
print(greetGuest(name: "Bob"))


// Задание №11
//переиспользование кода
func studentReport(name: String, grades: [Int]) -> String {
    let result = analyzeGrades(grades)
    return "Студент \(name): сдал - \(result.passed), не сдал - \(result.failed), средний балл - \(result.average)"
}

// Пример вызова
print("Задание 11: ")
print(studentReport(name: "Полина", grades: [100, 80, 30, 40, 90]))
