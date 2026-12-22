import Foundation
import Observation

@Observable
final class TipCalculatorViewModel {
    let tipOptions = [10, 15, 18, 20, 25]
    let peopleRange = 1...20

    var billText = ""
    var selectedTipPercentage = 15
    var numberOfPeople = 1

    private let locale: Locale

    init(locale: Locale = .current) {
        self.locale = locale
    }

    var calculation: TipCalculation {
        TipCalculation(
            billAmount: parsedBillAmount,
            tipPercentage: selectedTipPercentage,
            numberOfPeople: numberOfPeople
        )
    }

    var formattedTip: String { format(calculation.tipAmount) }
    var formattedTotal: String { format(calculation.totalAmount) }
    var formattedPerPerson: String { format(calculation.amountPerPerson) }

    func reset() {
        billText = ""
        selectedTipPercentage = 15
        numberOfPeople = 1
    }

    /// The bill typed by the user, or zero if the text is not a plain non-negative number.
    private var parsedBillAmount: Decimal {
        let separator = locale.decimalSeparator ?? "."
        var normalized = ""
        for character in billText.trimmingCharacters(in: .whitespaces) {
            if let digit = character.wholeNumberValue, (0...9).contains(digit) {
                normalized += String(digit)
            } else if String(character) == separator, !normalized.contains(".") {
                normalized += "."
            } else {
                return 0
            }
        }
        return Decimal(string: normalized, locale: Locale(identifier: "en_US_POSIX")) ?? 0
    }

    private func format(_ amount: Decimal) -> String {
        amount.formatted(
            .currency(code: locale.currency?.identifier ?? "USD").locale(locale)
        )
    }
}
