import SwiftUI

/// Explica qué falta para leer la fototeca. El botón que lo resuelve es `AccessButton`.
struct AccessMessage: View {
    let issue: AccessIssue

    var body: some View {
        VStack(alignment: .leading, spacing: Metrics.tightSpacing) {
            Text(issue.title)
                .font(.title2)
                .bold()
            Text(issue.message)
        }
        .frame(maxWidth: Metrics.readableWidth, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
