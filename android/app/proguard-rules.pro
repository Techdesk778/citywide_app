# Flutter Keep Rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.provider.** { *; }
-keep class io.flutter.plugins.** { *; }

# Firebase Keep Rules
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Keep annotations and signatures
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod

# Flutter Secure Storage & Local Auth
-keep class com.it_3158.flutter_secure_storage.** { *; }
-keep class io.flutter.plugins.localauth.** { *; }
