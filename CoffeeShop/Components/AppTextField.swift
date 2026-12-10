//
//  AppTextField.swift
//  CoffeeShop
//

import SwiftUI

/// Shared text field for names, card details, and any other typed input.
///
/// `sanitize` runs before a keystroke appears. The default keeps the text as
/// typed. Pass a closure when a screen must reject or rewrite input (letters
/// only, a length cap, a formatted expiry). SwiftUI `TextField` still shows
/// the typed character when the bound value does not change. Pass colors from
/// the screen; the defaults are the shared text tokens. `keyboardType` chooses
/// the keyboard; the default is `.default`. `borderColor` draws a 1-point
/// stroke around the field when it is set. `textAreaHeight` replaces the
/// single-line field with a wrapping text area of that height.
struct AppTextField: View {
    @Binding var text: String
    var placeholder: String
    var keyboardType: UIKeyboardType = .default
    var isSecure: Bool = false
    var autocapitalization: UITextAutocapitalizationType = .none
    var textColor: Color = .Text.title
    var tint: Color = .Buttons.active
    var placeholderColor: Color = .Text.secondary
    var borderColor: Color? = nil
    /// When set, the field wraps text inside a box of this height.
    var textAreaHeight: CGFloat? = nil
    var sanitize: (String) -> String = { $0 }

    var body: some View {
        field
            .padding(.horizontal, usesChrome ? 17 : 0)
            .padding(.vertical, verticalPadding)
            .frame(height: fieldHeight)
            .overlay {
                if let borderColor {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .strokeBorder(borderColor, lineWidth: 1)
                }
            }
    }

    private var usesChrome: Bool {
        borderColor != nil || textAreaHeight != nil
    }

    private var verticalPadding: CGFloat {
        if textAreaHeight != nil { return 12 }
        return borderColor == nil ? 0 : 5
    }

    private var fieldHeight: CGFloat? {
        if let textAreaHeight { return textAreaHeight }
        return borderColor == nil ? nil : 40
    }

    @ViewBuilder
    private var field: some View {
        if textAreaHeight != nil {
            ZStack(alignment: .topLeading) {
                AppTextAreaRepresentable(
                    text: $text,
                    keyboardType: keyboardType,
                    autocapitalization: autocapitalization,
                    textColor: textColor,
                    tint: tint,
                    sanitize: sanitize
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                if text.isEmpty {
                    Text(placeholder)
                        .font(.callout)
                        .foregroundStyle(placeholderColor)
                        .allowsHitTesting(false)
                }
            }
        } else {
            AppTextFieldRepresentable(
                text: $text,
                placeholder: placeholder,
                keyboardType: keyboardType,
                isSecure: isSecure,
                autocapitalization: autocapitalization,
                textColor: textColor,
                tint: tint,
                placeholderColor: placeholderColor,
                sanitize: sanitize
            )
        }
    }
}

private struct AppTextFieldRepresentable: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String
    var keyboardType: UIKeyboardType = .default
    var isSecure: Bool = false
    var autocapitalization: UITextAutocapitalizationType = .none
    var textColor: Color = .Text.title
    var tint: Color = .Buttons.active
    var placeholderColor: Color = .Text.secondary
    var sanitize: (String) -> String = { $0 }

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()
        textField.delegate = context.coordinator
        textField.borderStyle = .none
        textField.backgroundColor = .clear
        textField.font = .preferredFont(forTextStyle: .callout)
        textField.adjustsFontForContentSizeCategory = true
        textField.autocorrectionType = .no
        textField.spellCheckingType = .no
        textField.smartDashesType = .no
        textField.smartQuotesType = .no
        textField.smartInsertDeleteType = .no
        textField.setContentHuggingPriority(.defaultLow, for: .horizontal)
        textField.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return textField
    }

    func updateUIView(_ textField: UITextField, context: Context) {
        context.coordinator.parent = self
        textField.keyboardType = keyboardType
        textField.isSecureTextEntry = false
        textField.autocapitalizationType = autocapitalization
        textField.textColor = UIColor(textColor)
        textField.tintColor = UIColor(tint)
        textField.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [.foregroundColor: UIColor(placeholderColor)]
        )
        if textField.text != displayedText {
            textField.text = displayedText
        }
    }

    /// Secure fields show bullets. The binding still holds the real value.
    private var displayedText: String {
        isSecure ? String(repeating: "•", count: text.count) : text
    }

    final class Coordinator: NSObject, UITextFieldDelegate {
        var parent: AppTextFieldRepresentable

        init(parent: AppTextFieldRepresentable) {
            self.parent = parent
        }

        func textField(
            _ textField: UITextField,
            shouldChangeCharactersIn range: NSRange,
            replacementString string: String
        ) -> Bool {
            let current = parent.text
            let proposed = AppTextFieldEditing.proposedText(
                current: current,
                range: range,
                replacement: string
            )
            let sanitized = parent.sanitize(proposed)
            guard sanitized != current else { return false }
            parent.text = sanitized
            textField.text = parent.isSecure
                ? String(repeating: "•", count: sanitized.count)
                : sanitized
            let end = textField.endOfDocument
            textField.selectedTextRange = textField.textRange(from: end, to: end)
            return false
        }
    }
}

private struct AppTextAreaRepresentable: UIViewRepresentable {
    @Binding var text: String
    var keyboardType: UIKeyboardType
    var autocapitalization: UITextAutocapitalizationType
    var textColor: Color
    var tint: Color
    var sanitize: (String) -> String

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        textView.backgroundColor = .clear
        textView.font = .preferredFont(forTextStyle: .callout)
        textView.adjustsFontForContentSizeCategory = true
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = 0
        textView.autocorrectionType = .no
        textView.spellCheckingType = .no
        textView.smartDashesType = .no
        textView.smartQuotesType = .no
        textView.smartInsertDeleteType = .no
        textView.setContentHuggingPriority(.defaultLow, for: .horizontal)
        textView.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return textView
    }

    func updateUIView(_ textView: UITextView, context: Context) {
        context.coordinator.parent = self
        textView.keyboardType = keyboardType
        textView.autocapitalizationType = autocapitalization
        textView.textColor = UIColor(textColor)
        textView.tintColor = UIColor(tint)
        if textView.text != text {
            textView.text = text
        }
    }

    final class Coordinator: NSObject, UITextViewDelegate {
        var parent: AppTextAreaRepresentable

        init(parent: AppTextAreaRepresentable) {
            self.parent = parent
        }

        func textView(
            _ textView: UITextView,
            shouldChangeTextIn range: NSRange,
            replacementText replacement: String
        ) -> Bool {
            let current = parent.text
            let proposed = AppTextFieldEditing.proposedText(
                current: current,
                range: range,
                replacement: replacement
            )
            let sanitized = parent.sanitize(proposed)
            guard sanitized != current else { return false }
            parent.text = sanitized
            textView.text = sanitized
            let offset = sanitized == proposed
                ? range.location + (replacement as NSString).length
                : sanitized.count
            if let position = textView.position(from: textView.beginningOfDocument, offset: offset) {
                textView.selectedTextRange = textView.textRange(from: position, to: position)
            }
            return false
        }
    }
}

private enum AppTextFieldEditing {
    /// `UITextField` ranges are unreliable for secure entry, so edits are
    /// applied to the bound value. A bad range appends or deletes at the end.
    static func proposedText(
        current: String,
        range: NSRange,
        replacement: String
    ) -> String {
        let nsCurrent = current as NSString
        guard range.location != NSNotFound,
              NSMaxRange(range) <= nsCurrent.length,
              let swiftRange = Range(range, in: current) else {
            return replacement.isEmpty ? String(current.dropLast()) : current + replacement
        }
        return current.replacingCharacters(in: swiftRange, with: replacement)
    }
}

#Preview("Name") {
    struct PreviewWrapper: View {
        @State private var name = ""

        var body: some View {
            AppTextField(
                text: $name,
                placeholder: "Name",
                autocapitalization: .words
            )
            .padding()
        }
    }
    return PreviewWrapper()
}

#Preview("Bordered") {
    struct PreviewWrapper: View {
        @State private var name = ""

        var body: some View {
            AppTextField(
                text: $name,
                placeholder: "Nombre",
                autocapitalization: .words,
                borderColor: Color.Delivery.formFieldBorder
            )
            .padding()
        }
    }
    return PreviewWrapper()
}

#Preview("Text area") {
    struct PreviewWrapper: View {
        @State private var notes = ""

        var body: some View {
            AppTextField(
                text: $notes,
                placeholder: "Ej. Dejar en recepción",
                borderColor: Color.Delivery.formFieldBorder,
                textAreaHeight: 120
            )
            .padding()
        }
    }
    return PreviewWrapper()
}

#Preview("Digits only") {
    struct PreviewWrapper: View {
        @State private var digits = ""

        var body: some View {
            AppTextField(
                text: $digits,
                placeholder: "0000",
                keyboardType: .numberPad,
                sanitize: { String($0.filter(\.isNumber).prefix(4)) }
            )
            .padding()
        }
    }
    return PreviewWrapper()
}
