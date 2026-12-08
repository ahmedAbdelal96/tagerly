import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val releaseSigningProperties = Properties()
val releaseSigningFile = rootProject.file("key.properties")
if (releaseSigningFile.isFile) {
    FileInputStream(releaseSigningFile).use { releaseSigningProperties.load(it) }
}
val releaseStorePath = releaseSigningProperties.getProperty("storeFile")
val releaseStoreFile = releaseStorePath?.let { rootProject.file(it) }
val releaseSigningReady = !releaseStorePath.isNullOrBlank() &&
    releaseStoreFile?.isFile == true &&
    !releaseSigningProperties.getProperty("storePassword").isNullOrBlank() &&
    !releaseSigningProperties.getProperty("keyAlias").isNullOrBlank() &&
    !releaseSigningProperties.getProperty("keyPassword").isNullOrBlank()

android {
    namespace = "com.devspherex.tagerly"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.devspherex.tagerly"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    val releaseSigning = signingConfigs.create("release")
    if (!releaseStorePath.isNullOrBlank()) {
        releaseStoreFile?.let { releaseSigning.storeFile = it }
        releaseSigning.storePassword = releaseSigningProperties.getProperty("storePassword")
        releaseSigning.keyAlias = releaseSigningProperties.getProperty("keyAlias")
        releaseSigning.keyPassword = releaseSigningProperties.getProperty("keyPassword")
    }

    buildTypes {
        release {
            // Production credentials are external and ignored by Git. With
            // no complete key.properties, release packaging fails closed
            // instead of silently using the debug signing identity.
            signingConfig = releaseSigning
        }
    }
}

tasks.matching {
    it.name == "preReleaseBuild" || it.name == "validateSigningRelease"
}.configureEach {
    doFirst {
        if (!releaseSigningReady) {
            throw GradleException(
                "Release signing is unavailable. Configure ignored android/key.properties with the owner-approved keystore; debug signing is not permitted.",
            )
        }
    }
}

dependencies {
    implementation("androidx.core:core:1.13.1")
    implementation("androidx.work:work-runtime-ktx:2.10.0")
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
