import Foundation

guard CommandLine.arguments.count > 1 else {

    print("Usage:")
    print("swift run <filename>")

    exit(1)
}

let filePath = CommandLine.arguments[2]

do {

    let data = try Data(contentsOf: URL(fileURLWithPath: filePath))

    print("")
    print("Entropy Inspector")
    print("----------------------------")
    print("File: \(filePath)")
    print("Size: \(data.count) bytes")
    print("")

    let entropy = calculateEntropy(data: data)

    print("Overall Entropy: \(String(format: "%.2f", entropy))")
    print("Classification: \(entropyLabel(entropy: entropy))")
    print("")

    let blocks = analyzeBlocks(data: data)

    print("")
    print("Total Blocks: \(blocks.count)")
    print("")

} catch {

    print("Failed to load file:")
    print(error)
}