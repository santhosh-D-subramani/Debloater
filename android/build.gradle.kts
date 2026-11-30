allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    plugins.withId("com.android.library") {
        val extension = project.extensions.findByName("android")
        if (extension is com.android.build.gradle.LibraryExtension) {
            extension.compileSdkVersion(36)
            if (extension.namespace == null) {
                extension.namespace = project.group.toString()
            }
        }
    }
    plugins.withId("com.android.application") {
        val extension = project.extensions.findByName("android")
        if (extension is com.android.build.gradle.AppExtension) {
            extension.compileSdkVersion(36)
            if (extension.namespace == null) {
                extension.namespace = project.group.toString()
            }
        }
    }
}

// Some plugins (e.g. native_toast) hardcode an old compileSdk in their own
// android {} block, which runs after the override above — re-apply it once
// the project is evaluated so it wins.
subprojects {
    afterEvaluate {
        val extension = project.extensions.findByName("android")
        if (project.plugins.hasPlugin("com.android.library") &&
            extension is com.android.build.gradle.LibraryExtension
        ) {
            extension.compileSdkVersion(36)
        }
    }
}

subprojects {
    if (project.path != ":app") {
        project.evaluationDependsOn(":app")
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
