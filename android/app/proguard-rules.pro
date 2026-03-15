# Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Isar database
-keep class com.isar.** { *; }
-keep class **.isar.** { *; }
-keep class **.isar_collection.** { *; }

# Keep all models
-keep class com.pathpulse.app.models.** { *; }

# Location services
-keep class com.google.android.gms.location.** { *; }
-keep class com.lyokone.location.** { *; }

# Pedometer
-keep class com.example.pedometer.** { *; }

# Map tiles
-keep class org.osmdroid.** { *; }
