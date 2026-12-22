import Foundation
import Testing
@testable import TipCalculator

struct TipCalculationTests {
    @Test func computesTipTotalAndShare() {
        let calculation = TipCalculation(billAmount: 100, tipPercentage: 20, numberOfPeople: 4)

        #expect(calculation.tipAmount == 20)
        #expect(calculation.totalAmount == 120)
        #expect(calculation.amountPerPerson == 30)
    }

    @Test func clampsInvalidInput() {
        let calculation = TipCalculation(billAmount: -5, tipPercentage: -10, numberOfPeople: 0)

        #expect(calculation.totalAmount == 0)
        #expect(calculation.numberOfPeople == 1)
    }
}
