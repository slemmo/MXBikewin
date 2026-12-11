//! On Windows, embeds the icon and version info in MX Bike.exe.
fn main() {
    println!("cargo:rerun-if-changed=assets/icon/mx_bike.ico");
    #[cfg(windows)]
    {
        if std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("windows") {
            let mut res = winresource::WindowsResource::new();
            res.set_icon("assets/icon/mx_bike.ico")
                .set("ProductName", "MX Bike")
                .set("FileDescription", "MX Bike")
                .set("CompanyName", "MX Bike");
            if let Err(e) = res.compile() {
                println!("cargo:warning=could not embed the Windows icon: {e}");
            }
        }
    }
}
