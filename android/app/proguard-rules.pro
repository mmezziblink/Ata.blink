# ML Kit text recognition keep rules
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

# Firebase Instance ID (deprecated but required by ML Kit Link Firebase)
-keep class com.google.firebase.iid.FirebaseInstanceId { *; }
-dontwarn com.google.firebase.iid.FirebaseInstanceId

# Google Play services internal classes
