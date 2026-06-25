##---------- Flutter ----------##
# Flutter Gradle Plugin adds flutter_proguard_rules.pro automatically.
# This file handles third-party native dependencies that ship with insufficient
# consumer ProGuard rules.

##---------- ML Kit Text Recognition ----------##
# VisionCommonRegistrar (kept by its own ServiceLoader rule) loads the bundled
# text-recognition provider via Class.forName(). Without these rules, R8 renames
# MultiFlavorDetectorCreator and related classes, causing ClassNotFoundException
# on the first call to TextRecognition.getClient() at app startup.
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.internal.mlkit_** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.gms.internal.mlkit_**
