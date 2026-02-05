# Flutter specific rules for ProGuard.
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.accessibility.**  { *; }
-keep class io.flutter.embedding.android.**  { *; }
-keep class io.flutter.embedding.engine.**  { *; }
-keep class io.flutter.plugin.common.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Google-provided library rules
# -----------------------------

# Tink (Cryptography)
-keep class com.google.crypto.tink.** { *; }
-keepclassmembers class com.google.crypto.tink.** { *; }
-dontwarn com.google.crypto.tink.**

# Error Prone Annotations
-keep class com.google.errorprone.annotations.** { *; }
-dontwarn com.google.errorprone.annotations.**

# Google Play Core
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**

# Google HTTP Client
-keep class com.google.api.client.http.** { *; }
-dontwarn com.google.api.client.http.**

# Javax Annotations (often used by Google libs)
-keep class javax.annotation.** { *; }
-dontwarn javax.annotation.**
