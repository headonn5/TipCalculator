import SwiftUI

struct TipCalculatorView: View {
    @State private var viewModel = TipCalculatorViewModel()
    @FocusState private var isBillFocused: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section("Bill") {
                    TextField("Bill amount", text: $viewModel.billText)
                        .keyboardType(.decimalPad)
                        .focused($isBillFocused)
                        .accessibilityIdentifier("billAmountField")
                }

                Section("Tip") {
                    Picker("Tip percentage", selection: $viewModel.selectedTipPercentage) {
                        ForEach(viewModel.tipOptions, id: \.self) { option in
                            Text("\(option)%").tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Split") {
                    Stepper(
                        "People: \(viewModel.numberOfPeople)",
                        value: $viewModel.numberOfPeople,
                        in: viewModel.peopleRange
                    )
                }

                Section("Summary") {
                    LabeledContent("Tip", value: viewModel.formattedTip)
                    LabeledContent("Total", value: viewModel.formattedTotal)
                    LabeledContent("Per person", value: viewModel.formattedPerPerson)
                }
            }
            .navigationTitle("Tip Calculator")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Reset") {
                        viewModel.reset()
                        isBillFocused = false
                    }
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { isBillFocused = false }
                }
            }
        }
    }
}

#Preview {
    TipCalculatorView()
}
