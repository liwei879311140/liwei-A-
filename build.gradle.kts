// AGP 9.x 默认启用「内置 Kotlin」，不要再应用 org.jetbrains.kotlin.android
// Compose 编译器插件版本需 >= 2.2.10，会自动与内置 KGP 对齐
plugins {
    id("com.android.application") version "9.5.3" apply false
    id("org.jetbrains.kotlin.plugin.compose") version "2.2.10" apply false
}
