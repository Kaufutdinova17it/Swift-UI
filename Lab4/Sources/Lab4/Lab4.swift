import Foundation

print("ЛАБОРАТОРНАЯ РАБОТА №4")

//Задание 1
//Протокол описания объекта

protocol Describable {
    //только для чтения
    var name: String { get }
    func describe() -> String
}

struct Book: Describable {
    let name: String
    let author: String

    func describe() -> String {
        return "Книга: \(name), автор: \(author)"
    }
}

struct Movie: Describable {
    let name: String
    let durationMinutes: Int

    func describe() -> String {
        return "Фильм: \(name), длительность: \(durationMinutes) мин."
    }
}

print("\n Задание 1")

let book = Book(name: "1984", author: "Джордж Оруэлл")
let movie = Movie(name: "Интерстеллар", durationMinutes: 169)
//массив позволяет единообразно вызывать describe() у разных типов
let items: [Describable] = [book, movie]

for item in items {
    //вызываем свою версию метода
    print(item.describe())
}


//Задание 2
//Протокол с расчетом и принудительное раскрытие

protocol Priceable {
    //только для чтения
    var price: Double { get }
    func priceWithTax() -> Double
}

struct Product: Priceable {
    let title: String
    let price: Double

    func priceWithTax() -> Double {
        return price * 1.22
    }
}

func findProduct(by title: String, in products: [Product]) -> Product? {
    return products.first { $0.title == title }
    //возвращает первый эл-т если условие истино
}

print("\n Задание 2 ")

let products = [
    Product(title: "Ноутбук", price: 1200),
    Product(title: "Мышь", price: 40),
    Product(title: "Клавиатура", price: 80)
]

// Принудительное раскрытие
let foundProduct = findProduct(by: "Ноутбук", in: products)
//говорим компилятору что  foundProduct точно не nil и со значением безопасно работать
print("Цена с налогом: \(foundProduct!.priceWithTax())")

// Безопасное раскрытие
if let missingProduct = findProduct(by: "Телефон", in: products) {
    print(missingProduct.priceWithTax())
} else {
    print("Товар не найден")
}


//Задание 3
//Парсинг даты с guard let

func parseDate(_ input: String) -> (day: Int, month: Int, year: Int)? {
   
    //разбиваем строку на массив подстрок
    let parts = input.split(separator: ".")

    guard parts.count == 3 else {
        return nil
    }

    //преобразование строки в число
    guard let day = Int(parts[0]),
          let month = Int(parts[1]),
          let year = Int(parts[2]) else {
        return nil
    }

    guard day >= 1 && day <= 31 else {
        return nil
    }

    guard month >= 1 && month <= 12 else {
        return nil
    }

    guard year > 0 else {
        return nil
    }

    return (day, month, year)
}

print("\n Задание 3")

let testDates = [
    "12.04.2025",
    "12-04-2025",
    "абв.02.2025",
    "20.15.2025"
]

for date in testDates {
    if let parsed = parseDate(date) {
        print("Дата корректна: \(parsed.day).\(parsed.month).\(parsed.year)")
    } else {
        print("Некорректная дата: \(date)")
    }
}


//Задание 4
//Профиль пользователя и оператор ??

struct UserProfile {
    let username: String
    let nickname: String?
    let city: String?
    let phone: String?

    func displayInfo() -> String {
        //nill-coalesce(??)
        let finalNickname = nickname ?? username
        let finalCity = city ?? "не указан"
        let finalPhone = phone ?? "не указан"

        return """
        Пользователь: \(username)
        Никнейм: \(finalNickname)
        Город: \(finalCity)
        Телефон: \(finalPhone)
        """
    }
}

print("\n Задание 4")

let user1 = UserProfile(
    username: "polina",
    nickname: "poly",
    city: "Frankfurt",
    phone: "+49123456789"
)

let user2 = UserProfile(
    username: "alex",
    nickname: nil,
    city: nil,
    phone: nil
)

print(user1.displayInfo())
print()
print(user2.displayInfo())


//Задание 5
//Опциональная цепочка в иерархии классов

class Address {
    let street: String

    init(street: String) {
        self.street = street
    }
}

class Company {
    let name: String
    let address: Address?

    init(name: String, address: Address?) {
        self.name = name
        self.address = address
    }
}

class Employee {
    let fullName: String
    let company: Company?

    init(fullName: String, company: Company?) {
        self.fullName = fullName
        self.company = company
    }
}

func printEmployeeStreet(_ employee: Employee) {

    if let street = employee.company?.address?.street {
        print("Улица: \(street)")
    } else {
        print("Улица недоступна")
    }
}

print("\n Задание 5 ")

let employee1 = Employee(fullName: "Иван Иванов", company: nil)

let companyWithoutAddress = Company(name: "TechSoft", address: nil)
let employee2 = Employee(
    fullName: "Анна Смирнова",
    company: companyWithoutAddress
)

let address = Address(street: "Main Street")
let company = Company(name: "Apple", address: address)
let employee3 = Employee(
    fullName: "Петр Петров",
    company: company
)

printEmployeeStreet(employee1)
printEmployeeStreet(employee2)
printEmployeeStreet(employee3)


//Задание 6
//Словарь конфигурации с опциональным поиском

struct Settings {

    private var storage: [String: String]

    init(storage: [String: String]) {
        self.storage = storage
    }

    func value(for key: String) -> String? {
        return storage[key]
    }

    func value(for key: String, default defaultValue: String) -> String {
        return storage[key] ?? defaultValue
    }

    //опциональная цепочка(есть ли значение в словаре:да->первый символ)
    func firstCharacter(for key: String) -> Character? {
        return storage[key]?.first
    }
}

func demonstrateGuardLet(settings: Settings, key: String) {

    guard let value = settings.value(for: key) else {
        print("Ключ '\(key)' отсутствует")
        return
    }

    print("Значение ключа '\(key)': \(value)")
}

print("\n Задание 6 ")

let settings = Settings(storage: [
    "theme": "dark",
    "language": "Swift",
    "empty": ""
])

// guard let
demonstrateGuardLet(settings: settings, key: "theme")

// значение по умолчанию
let missingValue = settings.value(for: "font", default: "Arial")
print("Значение отсутствующего ключа: \(missingValue)")

// первый символ
print("Первый символ theme:",
      settings.firstCharacter(for: "theme") ?? "-")

print("Первый символ отсутствующего ключа:",
      settings.firstCharacter(for: "unknown") ?? "-")

print("Первый символ пустой строки:",
      settings.firstCharacter(for: "empty") ?? "-")

print("\n КОНЕЦ РАБОТЫ")