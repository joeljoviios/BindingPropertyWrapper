//
//  Binding.swift
//  BindingPropertyWrapper
//

//  Created by Joel on 24/11/25.
//

/*
 @Binding is a property wrapper in SwiftUI. Which is reference to state owned by another view.
 SITUATION:
 Parent view owns the state, child view needs to ready and modify that state.
 But SwiftUI says “child views are not allowed to own parent data”.
 Why?: To avoid confusion, to avoid two sources of truth and to keep ui predictable.
 So how does the child change parent data then
 Answer is @Binding.
 @Binding allows a child view to read and modify state that is owned by its parent. It maintains a single source of truth while enabling two-way data flow between views.
 */

import SwiftUI

struct LoginParentView: View {
    @State private var email = ""
    @State private var password = ""

    enum Field: Hashable { case email, password }

    @FocusState private var focusedField: Field?   // 👈 Must be optional

    var body: some View {
        VStack(spacing: 20) {
            LoginChildView(email: $email)
                .focused($focusedField, equals: .email)

            SecureField("Password", text: $password)
                .padding()
                .background(.gray.opacity(0.2))
                .focused($focusedField, equals: .password)

            Button("Focus Password") {
                focusedField = .password
            }
        }
        .focusedValue(\.focusedField, Binding(
            get: {
                focusedField ?? .email
            },
            set: { newValue in
                focusedField = newValue
            }
        ))
        .padding()
        .onAppear { focusedField = .email }
    }
}

// MARK: - Share optional binding
private struct FocusedFieldKey: FocusedValueKey {
    typealias Value = Binding<LoginParentView.Field>
}


extension FocusedValues {
    var focusedField: Binding<LoginParentView.Field>? {
        get { self[FocusedFieldKey.self] }
        set { self[FocusedFieldKey.self] = newValue }
    }
}

struct LoginChildView: View {
    @Binding var email: String

    // 👇 Must read optional
    @FocusedBinding(\.focusedField) private var activeField: LoginParentView.Field?

    var body: some View {
        VStack {
            TextField("Email", text: $email)
                .padding()
                .background(.gray.opacity(0.2))

            Text(activeField == .email ? "Editing Email" :
                 (activeField == .password ? "Editing Password" : "None"))
                .foregroundColor(.blue)
        }
    }
}


#Preview("LoginParentView") {
    LoginParentView()
}
