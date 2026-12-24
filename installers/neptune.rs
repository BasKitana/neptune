use std::{
    collections::hash_map::DefaultHasher,
    env, fs,
    hash::{Hash, Hasher},
    io,
    path::PathBuf,
    process::{Command, ExitCode},
};
const VERSION: &str = env!("NEPTUNE_VERSION");
fn run() -> io::Result<i32> {
    let exe = env::current_exe()?;
    let dir = exe.parent().unwrap();
    let engine = dir.join(if cfg!(windows) { "herdr.exe" } else { "herdr" });
    let home = env::var_os(if cfg!(windows) { "USERPROFILE" } else { "HOME" })
        .ok_or(io::Error::other("home directory unavailable"))?;
    let config = PathBuf::from(home).join(".neptune/config/herdr.toml");
    let settings = if config.is_file() {
        config.clone()
    } else {
        dir.join("preview.toml")
    };
    let args: Vec<_> = env::args().skip(1).collect();
    let mut cmd = Command::new(&engine);
    match args.first().map(String::as_str) {
        Some("--version" | "-V") => println!("Neptune {VERSION}"),
        Some("doctor") => {
            println!(
                "Neptune {VERSION} on {} ({})\nEngine: {}",
                env::consts::OS,
                env::consts::ARCH,
                engine.display()
            );
            if !cmd.arg("--version").status()?.success() {
                return Ok(1);
            }
            if !settings.is_file()
                || !Command::new(&engine)
                    .env("HERDR_CONFIG_PATH", &settings)
                    .args(["config", "check"])
                    .status()?
                    .success()
            {
                return Err(io::Error::other("Missing or invalid Neptune settings"));
            }
            println!(
                "Settings: {} ({}).",
                config.display(),
                if config.exists() { "custom" } else { "defaults" }
            );
        }
        Some("config") => {
            fs::create_dir_all(config.parent().unwrap())?;
            if !config.exists() {
                use std::io::Write;
                fs::File::create_new(&config)?.write_all(include_bytes!("preview.toml"))?;
            }
            println!("{}", config.display());
        }
        Some("agents") => {
            for name in ["codex", "claude", "grok", "wezterm"] {
                let found = env::split_paths(&env::var_os("PATH").unwrap_or_default()).any(|p| {
                    let suffixes: &[&str] = if cfg!(windows) {
                        &[".exe", ".cmd", ".bat", ".ps1"]
                    } else {
                        &[""]
                    };
                    suffixes.iter().any(|s| p.join(format!("{name}{s}")).is_file())
                });
                println!("{name}: {}", if found { "available" } else { "not on PATH" });
            }
        }
        Some("--help" | "-h") => {
            println!("neptune [doctor | config | agents | --version | --wezterm]");
            println!("Run in your project directory. Use the installer for updates and removal.");
        }
        Some("--wezterm") => {
            return Ok(Command::new("wezterm")
                .args(["start", "--cwd"])
                .arg(env::current_dir()?)
                .arg("--")
                .arg(exe)
                .status()?
                .code()
                .unwrap_or(1))
        }
        None => {
            if env::var_os("HERDR_ENV").is_some() {
                return Err(io::Error::other("Already inside Herdr. Open a fresh terminal."));
            }
            let mut hash = DefaultHasher::new();
            env::current_dir()?.hash(&mut hash);
            let path = env::join_paths(
                std::iter::once(dir.to_path_buf()).chain(env::split_paths(&env::var_os("PATH").unwrap_or_default())),
            )
            .map_err(io::Error::other)?;
            cmd.env("PATH", path)
                .env("NEPTUNE_FULL_ACCESS", "0")
                .env("NEPTUNE_SNAP_PREVIEW", "1")
                .env("HERDR_CONFIG_PATH", settings)
                .arg("--session")
                .arg(format!("neptune-preview-{:016x}", hash.finish()));
            #[cfg(unix)]
            {
                use std::os::unix::process::CommandExt;
                return Err(cmd.exec());
            }
            #[cfg(windows)]
            return Ok(cmd.status()?.code().unwrap_or(1));
        }
        _ => return Err(io::Error::other("Unknown command. Try neptune --help.")),
    }
    Ok(0)
}
fn main() -> ExitCode {
    match run() {
        Ok(code) => ExitCode::from(code as u8),
        Err(err) => {
            eprintln!("neptune: {err}");
            ExitCode::FAILURE
        }
    }
}
