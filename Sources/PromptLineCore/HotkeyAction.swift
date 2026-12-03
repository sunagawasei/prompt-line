/// トグル用ホットキーを押したときの動作。
/// 「表示中」だけでは別アプリが前面でも閉じてしまうので、パネルがキー入力を受けているかで分ける
public enum HotkeyAction: Equatable {
    case show, refocus, close

    public static func toggle(isVisible: Bool, panelHasKeyFocus: Bool) -> HotkeyAction {
        guard isVisible else { return .show }
        return panelHasKeyFocus ? .close : .refocus
    }
}
