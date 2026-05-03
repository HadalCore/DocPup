import SwiftUI
import UIKit

/// Presents the system share sheet for files and other activity items. Keeps `UIActivityViewController` out of feature views.
struct ActivityShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
        Self.configurePopoverIfNeeded(controller)
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {
        Self.configurePopoverIfNeeded(uiViewController)
    }

    private static func configurePopoverIfNeeded(_ controller: UIActivityViewController) {
        guard let popover = controller.popoverPresentationController else { return }
        guard let view = keyWindow()?.rootViewController?.view else { return }
        popover.sourceView = view
        popover.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
        popover.permittedArrowDirections = []
    }

    private static func keyWindow() -> UIWindow? {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene else { return nil }
        return scene.windows.first { $0.isKeyWindow }
    }
}
