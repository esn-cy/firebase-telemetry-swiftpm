// swift-tools-version: 5.9

import PackageDescription

let package = Package(
  name: "FirebaseTelemetrySwiftPM",
  platforms: [.iOS("15.5")],
  products: [
    .library(
      name: "FirebaseCore",
      targets: ["FirebaseCoreTarget"]
    ),
    .library(
      name: "FirebaseAnalytics",
      targets: ["FirebaseAnalyticsTarget"]
    ),
    .library(
      name: "FirebaseCrashlytics",
      targets: ["FirebaseCrashlyticsTarget"]
    ),
    .library(
      name: "FirebasePerformance",
      targets: ["FirebasePerformanceTarget"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/firebase/nanopb.git", "2.30910.0"..<"2.30911.0"),
    .package(url: "https://github.com/google/GoogleDataTransport.git", "10.1.0"..."10.1.1"),
    .package(url: "https://github.com/google/GoogleUtilities.git", "8.1.0"..."8.1.5"),
    .package(url: "https://github.com/google/promises.git", "2.4.0"..."2.4.1"),
  ],
  targets: [
    .target(
      name: "FirebaseCoreTarget",
      dependencies: [
        "_FirebaseCore",
        "_FirebaseCoreInternal",
        "_FirebaseInstallations",
        .product(name: "FBLPromises", package: "promises"),
        .product(name: "GULAppDelegateSwizzler", package: "GoogleUtilities"),
        .product(name: "GULEnvironment", package: "GoogleUtilities"),
        .product(name: "GULLogger", package: "GoogleUtilities"),
        .product(name: "GULMethodSwizzler", package: "GoogleUtilities"),
        .product(name: "GULNSData", package: "GoogleUtilities"),
        .product(name: "GULNetwork", package: "GoogleUtilities"),
        .product(name: "GULUserDefaults", package: "GoogleUtilities"),
        .product(name: "nanopb", package: "nanopb"),
      ],
      path: "Sources/FirebaseCore"
    ),
    .target(
      name: "FirebaseAnalyticsTarget",
      dependencies: [
        "FirebaseCoreTarget",
        "_FirebaseAnalytics",
        .target(name: "_GoogleAdsOnDeviceConversion", condition: .when(platforms: [.iOS])),
        "_GoogleAppMeasurement",
        "_GoogleAppMeasurementIdentitySupport",
      ],
      path: "Sources/FirebaseAnalytics"
    ),
    .target(
      name: "FirebaseCrashlyticsTarget",
      dependencies: [
        "FirebaseAnalyticsTarget",
        "_FirebaseCoreExtension",
        "_FirebaseCrashlytics",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        .product(name: "GoogleDataTransport", package: "GoogleDataTransport"),
      ],
      path: "Sources/FirebaseCrashlytics"
    ),
    .target(
      name: "FirebasePerformanceTarget",
      dependencies: [
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseCoreExtension",
        .target(name: "_FirebasePerformance", condition: .when(platforms: [.iOS, .tvOS])),
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_FirebaseSharedSwift",
        .product(name: "GoogleDataTransport", package: "GoogleDataTransport"),
      ],
      path: "Sources/FirebasePerformance"
    ),
    .binaryTarget(
      name: "_FirebaseABTesting",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseABTesting.xcframework.zip",
      checksum: "1fd8c1c2b9f675f6429ba5d7f03887d636301aad12103694985acabad477546e"
    ),
    .binaryTarget(
      name: "_FirebaseAnalytics",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAnalytics.xcframework.zip",
      checksum: "462d6508f5ba16bd43d53b924ad09d1e26152f380d3773b90eafcdb73be1871d"
    ),
    .binaryTarget(
      name: "_FirebaseCore",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCore.xcframework.zip",
      checksum: "6c95c7762a7fb6d8f11f6010f06036f4c8f9320c375de971435d805a2d3aa74b"
    ),
    .binaryTarget(
      name: "_FirebaseCoreExtension",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreExtension.xcframework.zip",
      checksum: "b46300e9dbe0ac4283443500d426e1531f03febb4b924d036ab0f1ef0b88386d"
    ),
    .binaryTarget(
      name: "_FirebaseCoreInternal",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreInternal.xcframework.zip",
      checksum: "f5f409d31e0c4e3975f4c9899dcf17c1f421737df2f3dde5e687a8bbeb87fe15"
    ),
    .binaryTarget(
      name: "_FirebaseCrashlytics",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCrashlytics.xcframework.zip",
      checksum: "e366b55f06de950d392d1b3bc9ca5703fe773021ae80a44b7da76a8dc7eeacc8"
    ),
    .binaryTarget(
      name: "_FirebaseInstallations",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInstallations.xcframework.zip",
      checksum: "66e56357fb09f477ef5292d5826dc339994f08b2a9fe12e1eb7f8c7c86b37bcb"
    ),
    .binaryTarget(
      name: "_FirebasePerformance",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebasePerformance.xcframework.zip",
      checksum: "9c03cc84e68ec4995a1f4af5ad645f9a5ae5621cf76b9f20f1a3820e6626df49"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfig",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfig.xcframework.zip",
      checksum: "5a146bb6b3aec3691461a3a4b333e81c14679148837745f681d9424464757b51"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfigInterop",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfigInterop.xcframework.zip",
      checksum: "101ff841ddebea9d227c8d20bfa4b74c9879521fc78cd92bfcc2b05052ce1670"
    ),
    .binaryTarget(
      name: "_FirebaseSessions",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSessions.xcframework.zip",
      checksum: "2046552d103f7779a1e7cda930c59648f826c16b3811378e1e2026724c24947e"
    ),
    .binaryTarget(
      name: "_FirebaseSharedSwift",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSharedSwift.xcframework.zip",
      checksum: "f7eef38d2a325f8bc695d3e07eee60549b9af493ae42d72c3228507861eacd02"
    ),
    .binaryTarget(
      name: "_GoogleAdsOnDeviceConversion",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAdsOnDeviceConversion.xcframework.zip",
      checksum: "8b9583f1fa4d8ddf0efb4af7d11af7cdae3f9d96043a59714c2035f05d432be0"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurement",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurement.xcframework.zip",
      checksum: "4d9d6058181527fee7618c6d4b2bf4e02b03dbebd42d0e5c5b6d480da3e3786d"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurementIdentitySupport",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurementIdentitySupport.xcframework.zip",
      checksum: "c78a6d95f59726c5c938a36165468cfb608ca9264c6ccc51dcac8a9d3b508f0e"
    ),
  ]
)
