import Testing
@testable import PromptLineCore

@Suite struct HotkeyActionTests {
    @Test func showsWhenHidden() {
        #expect(HotkeyAction.toggle(isVisible: false, panelHasKeyFocus: false) == .show)
    }

    @Test func refocusesWhenVisibleButAnotherAppHasFocus() {
        #expect(HotkeyAction.toggle(isVisible: true, panelHasKeyFocus: false) == .refocus)
    }

    @Test func closesWhenVisibleAndPanelHasFocus() {
        #expect(HotkeyAction.toggle(isVisible: true, panelHasKeyFocus: true) == .close)
    }
}
