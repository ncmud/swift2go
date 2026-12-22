import Foundation

public func stringProtocolComponents() {
    func paragraphs(_ reply: some StringProtocol) -> [String] {
        reply.components(separatedBy: "\n\n").map {
            $0.split(whereSeparator: \.isWhitespace).joined(separator: " ")
        }.filter { !$0.isEmpty }
    }
    print(paragraphs("one  two\n\nthree\n\n\n\nfour"))
    let whole = "head\n\nbody  text\n\nTAIL"
    let cut = whole[..<whole.range(of: "\n\nTAIL")!.lowerBound]
    print(paragraphs(cut))
}
