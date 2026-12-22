import Foundation

/// The amounts derived from a bill, a tip percentage and the number of people sharing it.
struct TipCalculation: Equatable {
    let billAmount: Decimal
    let tipPercentage: Int
    let numberOfPeople: Int

    init(billAmount: Decimal, tipPercentage: Int, numberOfPeople: Int) {
        self.billAmount = max(billAmount, 0)
        self.tipPercentage = max(tipPercentage, 0)
        self.numberOfPeople = max(numberOfPeople, 1)
    }

    var tipAmount: Decimal {
        billAmount * Decimal(tipPercentage) / 100
    }

    var totalAmount: Decimal {
        billAmount + tipAmount
    }

    var amountPerPerson: Decimal {
        totalAmount / Decimal(numberOfPeople)
    }
}
