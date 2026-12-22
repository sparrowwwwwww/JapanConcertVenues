// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "JapanConcertVenues",
    products: [
        .library(
            name: "JapanConcertVenues",
            targets: ["JapanConcertVenues"]
        ),
    ],
    targets: [
        .target(
            name: "JapanConcertVenues"
        ),
    ]
)
