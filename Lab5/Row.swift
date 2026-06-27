import SwiftUI

struct Row: View {
    let title: String
    let price: Int
    var isHighlighted: Bool = false

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)

            Spacer()

            Text("\(price) ₽")
                .fontDesign(.rounded)
                .font(isHighlighted ? .title3 : .body)
                .foregroundStyle(isHighlighted ? Color.brown.gradient : Color.primary)
                .fontWeight(isHighlighted ? .bold : .regular)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    Row(title: "Итого за заказ", price: 540, isHighlighted: true)
}
