import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
println(">>> KeystorePropertiesFile: ${keystorePropertiesFile.absolutePath}, exists=${keystorePropertiesFile.exists()}")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.sharifibrahimdev.alfuhadithinwahadith"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.sharifibrahimdev.alfuhadithinwahadith"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            val keyAliasProp = keystoreProperties.getProperty("keyAlias")
                ?: keystoreProperties.getProperty("\uFEFFkeyAlias")
                ?: "upload"
            val keyPasswordProp = keystoreProperties.getProperty("keyPassword")?.trim()
            val storeFileProp = keystoreProperties.getProperty("storeFile")?.trim()
            val storePasswordProp = keystoreProperties.getProperty("storePassword")?.trim()

            val resolvedStoreFile = if (storeFileProp != null) file(storeFileProp) else null

            if (storeFileProp != null && resolvedStoreFile != null && resolvedStoreFile.exists() && keyPasswordProp != null && storePasswordProp != null) {
                keyAlias = keyAliasProp.trim()
                keyPassword = keyPasswordProp
                storeFile = resolvedStoreFile
                storePassword = storePasswordProp
                println(">>> [SUCCESS] release signingConfig properly configured for alias: $keyAlias")
            } else {
                println(">>> [WARNING] release signingConfig missing required properties or keystore file!")
            }
        }
    }

    buildTypes {
        release {
            val releaseSigning = signingConfigs.getByName("release")
            if (releaseSigning.storeFile != null && releaseSigning.storeFile!!.exists()) {
                signingConfig = releaseSigning
            } else {
                // Fallback to debug signing if key.properties is not yet provided locally
                signingConfig = signingConfigs.getByName("debug")
            }
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}

flutter {
    source = "../.."
}
