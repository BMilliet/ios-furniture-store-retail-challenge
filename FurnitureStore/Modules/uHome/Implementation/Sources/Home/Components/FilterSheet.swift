import SwiftUI

struct FilterSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var selectedBrand: String
    @Binding var selectedCategory: String
    let onApply: () -> Void

    enum Content {
        static let title = "Filters"
        static let sectionTitle = "Filters"
        static let brandPlaceholder = "Brand"
        static let categoryPlaceholder = "Category"
        static let cancelButton = "Cancel"
        static let applyButton = "Apply"
    }

    var body: some View {
        NavigationView {
            Form {
                Section(Content.sectionTitle) {
                    TextField(Content.brandPlaceholder, text: $selectedBrand)
                        .textInputAutocapitalization(.never)
                    TextField(Content.categoryPlaceholder, text: $selectedCategory)
                        .textInputAutocapitalization(.never)
                }
            }
            .navigationTitle(Content.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(Content.cancelButton) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(Content.applyButton) {
                        onApply()
                        dismiss()
                    }
                }
            }
        }
    }
}
