fn main() {
    println!("cargo:rerun-if-changed=assets/rusty-commander.ico");
    println!("cargo:rerun-if-env-changed=RUSTY_COMMANDER_VERSION");
    #[cfg(windows)]
    if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("windows") {
        let version = std::env::var("RUSTY_COMMANDER_VERSION")
            .unwrap_or_else(|_| std::env::var("CARGO_PKG_VERSION").unwrap_or_default());
        let mut res = winresource::WindowsResource::new();
        res.set_icon("assets/rusty-commander.ico")
            .set("ProductName", "Rusty-Commander")
            .set("FileDescription", "Rusty-Commander — файловый менеджер")
            .set("LegalCopyright", "MIT")
            .set("FileVersion", &version)
            .set("ProductVersion", &version);
        if let Err(e) = res.compile() {
            println!("cargo:warning=не удалось встроить иконку: {e}");
        }
    }
}
