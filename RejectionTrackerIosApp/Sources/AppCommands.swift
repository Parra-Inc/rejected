//
//  AppCommands.swift
//  Rejection Tracker iOS
//

import SwiftUI

/// The "new rejection" action published by the Rejections tab while it is on
/// screen, so the menu bar and Command-N can open the add sheet.
struct NewRejectionActionKey: FocusedValueKey {
    typealias Value = () -> Void
}

extension FocusedValues {
    var newRejectionAction: (() -> Void)? {
        get { self[NewRejectionActionKey.self] }
        set { self[NewRejectionActionKey.self] = newValue }
    }
}

/// Menu bar commands for iPad (and hardware keyboards on iPhone).
struct RejectionCommands: Commands {
    @FocusedValue(\.newRejectionAction) private var newRejectionAction

    var body: some Commands {
        CommandGroup(replacing: .newItem) {
            Button("New Rejection") {
                newRejectionAction?()
            }
            .keyboardShortcut("n", modifiers: .command)
            .disabled(newRejectionAction == nil)
        }
    }
}
