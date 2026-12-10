// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Firebase",
  platforms: [.iOS(.v11), .macOS(.v10_12), .tvOS(.v12), .watchOS(.v7)],
  products: [
    .library(
      name: "FirebaseABTesting",
      targets: ["FirebaseABTestingTarget"]
    ),
    .library(
      name: "FirebaseAILogic",
      targets: ["FirebaseAILogicTarget"]
    ),
    .library(
      name: "FirebaseAnalytics",
      targets: ["FirebaseAnalyticsTarget"]
    ),
    .library(
      name: "FirebaseAppCheck",
      targets: ["FirebaseAppCheckTarget"]
    ),
    .library(
      name: "FirebaseAppDistribution",
      targets: ["FirebaseAppDistributionTarget"]
    ),
    .library(
      name: "FirebaseAuth",
      targets: ["FirebaseAuthTarget"]
    ),
    .library(
      name: "FirebaseCrashlytics",
      targets: ["FirebaseCrashlyticsTarget"]
    ),
    .library(
      name: "FirebaseDatabase",
      targets: ["FirebaseDatabaseTarget"]
    ),
    .library(
      name: "FirebaseFirestore",
      targets: ["FirebaseFirestoreTarget"]
    ),
    .library(
      name: "FirebaseFunctions",
      targets: ["FirebaseFunctionsTarget"]
    ),
    .library(
      name: "FirebaseInAppMessaging",
      targets: ["FirebaseInAppMessagingTarget"]
    ),
    .library(
      name: "FirebaseMessaging",
      targets: ["FirebaseMessagingTarget"]
    ),
    .library(
      name: "FirebasePerformance",
      targets: ["FirebasePerformanceTarget"]
    ),
    .library(
      name: "FirebaseRemoteConfig",
      targets: ["FirebaseRemoteConfigTarget"]
    ),
    .library(
      name: "FirebaseStorage",
      targets: ["FirebaseStorageTarget"]
    )
  ],
  dependencies: [
  ],
  targets: [
    .target(
      name: "Firebase",
      publicHeadersPath: "./"
    ),
    .target(
      name: "FirebaseABTestingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting"
      ],
      path: "Sources/FirebaseABTesting"
    ),
    .target(
      name: "FirebaseAILogicTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAILogic",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAILogic"
    ),
    .target(
      name: "FirebaseAnalyticsTarget",
      dependencies: [
        "Firebase",
        "_FBLPromises",
        "_FirebaseAnalytics",
        "_FirebaseCore",
        "_FirebaseCoreInternal",
        "_FirebaseInstallations",
        .target(name: "_GoogleAdsOnDeviceConversion", condition: .when(platforms: [.iOS])),
        "_GoogleAppMeasurement",
        "_GoogleAppMeasurementIdentitySupport",
        "_GoogleUtilities",
        "_nanopb"
      ],
      path: "Sources/FirebaseAnalytics"
    ),
    .target(
      name: "FirebaseAppCheckTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppCheck"
    ),
    .target(
      name: "FirebaseAppDistributionTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        .target(name: "_FirebaseAppDistribution", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppDistribution"
    ),
    .target(
      name: "FirebaseAuthTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuth",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_GTMSessionFetcher",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAuth"
    ),
    .target(
      name: "FirebaseCrashlyticsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseCoreExtension",
        "_FirebaseCrashlytics",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseCrashlytics",
      exclude: [
        "run",
        "upload-symbols"
      ]
    ),
    .target(
      name: "FirebaseDatabaseTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseDatabase",
        "_FirebaseSharedSwift",
        "_leveldb"
      ],
      path: "Sources/FirebaseDatabase"
    ),
    .target(
      name: "FirebaseFirestoreTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_absl",
        "_FirebaseAppCheckInterop",
        "_FirebaseCoreExtension",
        "_FirebaseFirestore",
        "_FirebaseFirestoreInternal",
        "_FirebaseSharedSwift",
        "_grpc",
        "_grpcpp",
        "_leveldb",
        "_openssl_grpc"
      ],
      path: "Sources/FirebaseFirestore"
    ),
    .target(
      name: "FirebaseFunctionsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_FirebaseFunctions",
        "_FirebaseMessagingInterop",
        "_FirebaseSharedSwift",
        "_GTMSessionFetcher"
      ],
      path: "Sources/FirebaseFunctions"
    ),
    .target(
      name: "FirebaseInAppMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        .target(name: "_FirebaseInAppMessaging", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseInAppMessaging"
    ),
    .target(
      name: "FirebaseMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseMessaging",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseMessaging"
    ),
    .target(
      name: "FirebasePerformanceTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseCoreExtension",
        .target(name: "_FirebasePerformance", condition: .when(platforms: [.iOS, .tvOS])),
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_FirebaseSharedSwift",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebasePerformance"
    ),
    .target(
      name: "FirebaseRemoteConfigTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSharedSwift"
      ],
      path: "Sources/FirebaseRemoteConfig"
    ),
    .target(
      name: "FirebaseStorageTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_FirebaseStorage",
        "_GTMSessionFetcher"
      ],
      path: "Sources/FirebaseStorage"
    ),
    .binaryTarget(
      name: "_absl",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_absl.xcframework.zip",
      checksum: "8e3bb1aba6181d61986763aea393ffe4d3cfd415630e2ba63eee2d73b6a23ebd"
    ),
    .binaryTarget(
      name: "_AppCheckCore",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_AppCheckCore.xcframework.zip",
      checksum: "71ee175a050bc1d917983b94a691bc80fd3dd9807d9e5455e9ee1c9eb9734ae4"
    ),
    .binaryTarget(
      name: "_FBLPromises",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FBLPromises.xcframework.zip",
      checksum: "3ed20d851642f1a1a981402e6f4e757e8038eaa6a842ce0ef24f8814b765c3ed"
    ),
    .binaryTarget(
      name: "_FirebaseABTesting",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseABTesting.xcframework.zip",
      checksum: "477b67df5ccaf344881acbee27ae07dc8db5f44ee1d43ad58f630299f51f89e6"
    ),
    .binaryTarget(
      name: "_FirebaseAILogic",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAILogic.xcframework.zip",
      checksum: "d6fb12bfeeea0665de156ce5b628442b7d3f9344de9f28e0203494d8e0aeecdb"
    ),
    .binaryTarget(
      name: "_FirebaseAnalytics",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAnalytics.xcframework.zip",
      checksum: "2009b2582316f44c97f040163dfd43d1d71f735ae055f12b2c608b29c1ac4740"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheck",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheck.xcframework.zip",
      checksum: "49ad918bf814d9e03cc9bf3ce385e23ef54ac2081e5ba8486aa68141d919610a"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheckInterop",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheckInterop.xcframework.zip",
      checksum: "85007eac45bea22fcb87f3e220eb71673de0a5c77343eed5cdb35e4ffbd67180"
    ),
    .binaryTarget(
      name: "_FirebaseAppDistribution",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppDistribution.xcframework.zip",
      checksum: "3881ddbe2e760e651b426b6af854d370a4e756fbefc8a0e21e824c329199266a"
    ),
    .binaryTarget(
      name: "_FirebaseAuth",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAuth.xcframework.zip",
      checksum: "955eb6750443564472f29d5c86a698d10a2e2707e4a472baf210c0b8a4f34569"
    ),
    .binaryTarget(
      name: "_FirebaseAuthInterop",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAuthInterop.xcframework.zip",
      checksum: "7e1020b8c7a9feb59ebc262a6364ed0203d2dc037f598aa05aded7e0995f4e54"
    ),
    .binaryTarget(
      name: "_FirebaseCore",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCore.xcframework.zip",
      checksum: "795a5b63b1a4c2ff659d4853a23739e05557be1c67566479b2d53667d47a5cbc"
    ),
    .binaryTarget(
      name: "_FirebaseCoreExtension",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreExtension.xcframework.zip",
      checksum: "f1679943206b85b8f42b8faefcbe02f244da8fadcfc9f9587a46ec551ab8238b"
    ),
    .binaryTarget(
      name: "_FirebaseCoreInternal",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreInternal.xcframework.zip",
      checksum: "8c9163219725e06c69348be32fce130dcaaabc52484fbf4e9a2e58512cdf7d1f"
    ),
    .binaryTarget(
      name: "_FirebaseCrashlytics",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCrashlytics.xcframework.zip",
      checksum: "f6b404a7ee1db742b60d86c653b861b98fa572e27fcc2c509347f2fb93d9594a"
    ),
    .binaryTarget(
      name: "_FirebaseDatabase",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseDatabase.xcframework.zip",
      checksum: "3b869ff0f4cb61fa6382b69551b6b43965454bacd992437d780435323a2b8d96"
    ),
    .binaryTarget(
      name: "_FirebaseFirestore",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFirestore.xcframework.zip",
      checksum: "1249266d8c437c111792f3fc42c792e127299fd347f339aac143398d1d86d6c8"
    ),
    .binaryTarget(
      name: "_FirebaseFirestoreInternal",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFirestoreInternal.xcframework.zip",
      checksum: "24c5e7525d1cbd5e4086009c9fe10e4e319f74deae4e12b6b95d5eda76c0f0fb"
    ),
    .binaryTarget(
      name: "_FirebaseFunctions",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFunctions.xcframework.zip",
      checksum: "de5297fca58b893c2d2334a1025b614209038fa1a9e99a1f01613bde9fe1e3ab"
    ),
    .binaryTarget(
      name: "_FirebaseInAppMessaging",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInAppMessaging.xcframework.zip",
      checksum: "9f0bcda3af1cb1afc6aa9c8eb98d2ec02b16042bdc1d7c78d6a3b3ca004c7450"
    ),
    .binaryTarget(
      name: "_FirebaseInstallations",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInstallations.xcframework.zip",
      checksum: "019de046697965ed65c4a4cad06b4bb405f28130108a36f49f3c525461f4ede9"
    ),
    .binaryTarget(
      name: "_FirebaseMessaging",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessaging.xcframework.zip",
      checksum: "1fd12c16d54029696802db71dc2062bfacf86938fed1a630e16f6149b9cc84a3"
    ),
    .binaryTarget(
      name: "_FirebaseMessagingInterop",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessagingInterop.xcframework.zip",
      checksum: "760c06fa3a1a0769a79c5f1ccaddcd1e712c2faadb96785d6f8fc62554be8523"
    ),
    .binaryTarget(
      name: "_FirebasePerformance",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebasePerformance.xcframework.zip",
      checksum: "5b12546f44c27610082fda0ab841e396bf85c6e4eb34abe9345d3a09ce2c8b39"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfig",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfig.xcframework.zip",
      checksum: "5daac82876650e0553f61cd11b0f41a5910210063c20bda8533e8025c56ccc06"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfigInterop",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfigInterop.xcframework.zip",
      checksum: "c50175fa34a91ce12029eeb0afc853be01f9a59bb0bee09f59635a12233930e8"
    ),
    .binaryTarget(
      name: "_FirebaseSessions",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSessions.xcframework.zip",
      checksum: "e0066b667bc9cf0d2340d0dbfeacf8d47d450b635eef309bddf297407f224c54"
    ),
    .binaryTarget(
      name: "_FirebaseSharedSwift",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSharedSwift.xcframework.zip",
      checksum: "006a7b1e901034441b4a987ca97f74845d7027299c9d6e6d2f859b2b31e77b63"
    ),
    .binaryTarget(
      name: "_FirebaseStorage",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseStorage.xcframework.zip",
      checksum: "f5432ea8f941e1d5410f6ba2ae9577fa30f7ac1ace093185ee030b070abb8ac7"
    ),
    .binaryTarget(
      name: "_GoogleAdsOnDeviceConversion",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAdsOnDeviceConversion.xcframework.zip",
      checksum: "8b9583f1fa4d8ddf0efb4af7d11af7cdae3f9d96043a59714c2035f05d432be0"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurement",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurement.xcframework.zip",
      checksum: "e9b16d8627415973ec1e195638c9ff8de87c41153529398591f8543c76934118"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurementIdentitySupport",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurementIdentitySupport.xcframework.zip",
      checksum: "1724438944672cc00b12c69e717c810d165c20402f785c2308d0cd91620414ac"
    ),
    .binaryTarget(
      name: "_GoogleDataTransport",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleDataTransport.xcframework.zip",
      checksum: "221e4a4cf2757b18398f9e701e669bcf09fbe269459589ca20ac1094165eda47"
    ),
    .binaryTarget(
      name: "_GoogleUtilities",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleUtilities.xcframework.zip",
      checksum: "86578321452f9eaa7140850a4de5234435985cc512d576427cc8aaaae8b6b3ad"
    ),
    .binaryTarget(
      name: "_grpc",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_grpc.xcframework.zip",
      checksum: "cd4a9a21daf13cae24482ee5cc3f330d325225aba336b47bfbbd4bc7bdb2b1d9"
    ),
    .binaryTarget(
      name: "_grpcpp",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_grpcpp.xcframework.zip",
      checksum: "d22a9f3dd3b42391571ad732847dbfb6ce930b77231b523c762a8a1d69703fe7"
    ),
    .binaryTarget(
      name: "_GTMSessionFetcher",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GTMSessionFetcher.xcframework.zip",
      checksum: "f915a5d6bc0fd972f3d2cc413c91df19b2277324c7a7a5e6277540f2d55d4211"
    ),
    .binaryTarget(
      name: "_leveldb",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_leveldb.xcframework.zip",
      checksum: "5118a061dfce3bd7612ee5a9344af16802f9419d51742ae8a13f360a9f1547bc"
    ),
    .binaryTarget(
      name: "_nanopb",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_nanopb.xcframework.zip",
      checksum: "db6e68f0fde07ed4a6690dbfcaf1a46b56eaf13b7c8d924bb2f9c95f2aa3ba36"
    ),
    .binaryTarget(
      name: "_openssl_grpc",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_openssl_grpc.xcframework.zip",
      checksum: "c0dedc23b4c3e40d69074aad5be69c805ebc2141f95fd0c5f346daaa12c38a4c"
    ),
    .binaryTarget(
      name: "_RecaptchaInterop",
      url: "https://github.com/Entertech/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_RecaptchaInterop.xcframework.zip",
      checksum: "ae517950557f8fc1766a2888194e5259df14f992cac32372101a3bb0753e8164"
    )
  ]
)
    