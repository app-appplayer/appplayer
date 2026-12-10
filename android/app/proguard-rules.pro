# WorkManager finds its Room database by the class name of the generated
# implementation (WorkDatabase -> WorkDatabase_Impl). Shrunk or renamed, the
# lookup fails in the startup provider and the app stops before any screen.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
