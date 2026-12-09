// 本地拷贝唯一的改动：安卓 64 位按 16 KB 页对齐链接。
// 上游 0.5.5 没加这一行，产物的 LOAD 段按 4 KB 对齐，安卓 15+ 的 16 KB 页设备
// 会弹「此应用不符合 16 KB 对齐要求」（Google Play 也会拒）。上游发了修好的
// 正式版就删掉这份拷贝和 pubspec 里对应的 dependency_overrides。
// 见 https://developer.android.com/guide/practices/page-sizes#other-build-systems
fn main() {
    let target_os = std::env::var("CARGO_CFG_TARGET_OS").unwrap_or_default();
    let target_arch = std::env::var("CARGO_CFG_TARGET_ARCH").unwrap_or_default();
    if target_os == "android" && (target_arch == "aarch64" || target_arch == "x86_64") {
        println!("cargo:rustc-link-arg=-Wl,-z,max-page-size=16384");
    }
}
