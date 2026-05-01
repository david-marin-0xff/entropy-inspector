import Foundation

func calculateEntropy(data: Data) -> Double {

    guard !data.isEmpty else {
        return 0
    }

    var frequency = [Int](repeating: 0, count: 256)

    for byte in data {
        frequency[Int(byte)] += 1
    }

    let length = Double(data.count)

    var entropy: Double = 0

    for count in frequency {

        if count == 0 {
            continue
        }

        let probability = Double(count) / length

        entropy -= probability * log2(probability)
    }

    return entropy
}

func analyzeBlocks(
    data: Data,
    blockSize: Int = 512
) -> [EntropyBlock] {

    var offset = 0

    var blocks: [EntropyBlock] = []

    while offset < data.count {

        let end = min(offset + blockSize, data.count)

        let block = data.subdata(in: offset..<end)

        let entropy = calculateEntropy(data: block)

        let classification = entropyLabel(entropy: entropy)

        print(
            "Offset: \(String(format: "%04d", offset)) | " +
            "Entropy: \(String(format: "%.2f", entropy)) | " +
            "\(classification) | " +
            "\(entropyBar(entropy: entropy))"
        )

        let blockInfo = EntropyBlock(
            offset: offset,
            entropy: entropy,
            classification: classification
        )

        blocks.append(blockInfo)

        offset += blockSize
    }

    return blocks
}

func entropyBar(entropy: Double) -> String {

    let normalized = entropy / 8.0

    let barLength = Int(normalized * 30)

    return String(repeating: "█", count: barLength)
}

func entropyLabel(entropy: Double) -> String {

    switch entropy {

    case 0..<3:
        return "LOW"

    case 3..<6:
        return "MEDIUM"

    default:
        return "HIGH"
    }
}