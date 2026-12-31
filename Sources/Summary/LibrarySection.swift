import SwiftUI

struct LibrarySection: View {
    @Environment(PhotoLibrary.self) private var library

    var body: some View {
        let issue = library.accessIssue
        VStack(alignment: .leading, spacing: Metrics.sectionSpacing) {
            if issue == nil || issue == .limited {
                LibraryCounts(summary: library.summary)
            }
            if let issue {
                AccessMessage(issue: issue)
            }
        }
    }
}
