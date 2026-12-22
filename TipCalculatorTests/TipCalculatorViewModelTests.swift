import Foundation
import Testing
@testable import TipCalculator

struct TipCalculatorViewModelTests {
    private let usLocale = Locale(identifier: "en_US")

    @Test func formatsResultsForLocale() {
        let viewModel = TipCalculatorViewModel(locale: usLocale)
        viewModel.billText = "50.00"
        viewModel.selectedTipPercentage = 10
        viewModel.numberOfPeople = 2

        #expect(viewModel.formattedTip == "$5.00")
        #expect(viewModel.formattedTotal == "$55.00")
        #expect(viewModel.formattedPerPerson == "$27.50")
    }

    @Test func readsCommaDecimalSeparator() {
        let viewModel = TipCalculatorViewModel(locale: Locale(identifier: "de_DE"))
        viewModel.billText = "12,50"

        #expect(viewModel.calculation.billAmount == Decimal(25) / 2)
    }

    @Test(arguments: ["", "abc", "12abc", "1.2.3", "-4"])
    func treatsInvalidTextAsZero(text: String) {
        let viewModel = TipCalculatorViewModel(locale: usLocale)
        viewModel.billText = text

        #expect(viewModel.calculation.billAmount == 0)
    }

    @Test func resetRestoresDefaults() {
        let viewModel = TipCalculatorViewModel(locale: usLocale)
        viewModel.billText = "80"
        viewModel.selectedTipPercentage = 25
        viewModel.numberOfPeople = 6

        viewModel.reset()

        #expect(viewModel.billText.isEmpty)
        #expect(viewModel.selectedTipPercentage == 15)
        #expect(viewModel.numberOfPeople == 1)
    }
}
