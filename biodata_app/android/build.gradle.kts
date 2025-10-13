// Tambahkan blok buildscript di paling atas
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // Versi plugin Android dan Kotlin yang stabil untuk Gradle 8.11.1
        classpath("com.android.tools.build:gradle:8.7.1")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:1.9.24")
    }
}

// Repositori global untuk semua subproject
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Atur ulang lokasi folder build agar rapi
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

// Set lokasi build untuk tiap subproject (misal :app)
subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Pastikan evaluasi dependensi app dilakukan lebih dulu
subprojects {
    project.evaluationDependsOn(":app")
}

// Task untuk membersihkan hasil build
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
