extension String {
    func normalize() -> String {
        return self.lowercased()
                  .replacingOccurrences(of: " ", with: "")
                  .replacingOccurrences(of: "-", with: "")
                  .replacingOccurrences(of: "_", with: "")
    }
}
