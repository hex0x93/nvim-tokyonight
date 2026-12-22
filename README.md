# Neovim – Tokyo Night IDE

Modulare, deutsch kommentierte Einstiegskonfiguration für Arch Linux. Sie setzt Neovim 0.11.3 oder neuer voraus; 0.12+ verwendet die neue Tree-sitter-API.

## 1. Abhängigkeiten

Auf **deinem Arch-PC / Laptop**, nicht auf der Nextcloud-VM:

    nvim --version

Für Plugins, Parser, Suche und Mason sind diese Pakete hilfreich. Prüfe den Paketnamen deiner installierten Neovim-Version; für Neovim 0.12+ benötigt der moderne Tree-sitter-Branch die CLI in der vom Plugin geforderten Version.

    sudo pacman -S --needed neovim git base-devel curl unzip ripgrep fd nodejs npm python python-pip tree-sitter-cli

Für Copy/Paste in die Desktop-Zwischenablage unter Wayland:

    sudo pacman -S --needed wl-clipboard

Alternativ unter X11:

    sudo pacman -S --needed xclip

Für Rust-Projekte brauchst du außerdem eine Rust-Toolchain (z. B. rustup mit rustfmt). C/C++ benötigt die jeweiligen Compiler und Build-Werkzeuge; clangd nutzt bei größeren Projekten üblicherweise compile_commands.json.
Ein Nerd Font (z. B. JetBrainsMono Nerd Font) im Terminal ist optional, aber für Datei-Icons empfehlenswert.

## 2. Sicher testen

Entpacke das ZIP aus dem Download-Verzeichnis:

    unzip -n nvim-tokyonight.zip -d ~/.config

Starte das neue Profil (funktioniert auch mit Fish):

    env NVIM_APPNAME=nvim-tokyonight nvim

Das normale ~/.config/nvim bleibt unberührt. Auch Plugin-Cache und Mason-Dateien liegen in eigenen Verzeichnissen. Das erste Starten benötigt eine Internetverbindung. lazy.nvim installiert die Plugins, Mason die Language-Server und Formatter; Tree-sitter lädt Parser. Das dauert je nach System einige Minuten. Starte Neovim danach einmal neu.

## 3. Prüfen

- :Lazy – Plugin-Manager, Status der Installation und spätere Updates.
- :Mason – Language-Server und Werkzeuge; bei fehlgeschlagenen Paketen steht dort der Grund.
- :checkhealth – Gesundheitsprüfung, vor allem Clipboard und Tree-sitter.
- :ConformInfo – installierte Formatter für die geöffnete Datei.
- :LspInfo – Language-Server für die geöffnete Datei (bei Bedarf erst eine Datei im Projekt öffnen).
- Falls Highlighting direkt nach Installation der Parser noch fehlt: Datei erneut öffnen oder Neovim neu starten.
- Fehlende Rust-/C++-Projektwerkzeuge sind keine Neovim-Fehler.

## 4. Tastenkombinationen

- Space ist die Leader-Taste. Drücke sie und warte kurz: which-key zeigt dir die Auswahl.
- HJKL, Normal-, Visual- und Insert-Modus bleiben wie gewohnt.
- Ctrl+C: ausgewählten Text kopieren (nur Visual-Modus). Ohne Auswahl bleibt Ctrl+C unverändert.
- Ctrl+V: System-Zwischenablage in Normal-, Visual- und Insert-Modus.
- Space, v: visueller Blockmodus (Ersatz für Ctrl+V).
- Ctrl+S / Space, w: speichern. Einige Terminals fangen Ctrl+S ab; dann Space, w nutzen.
- Ctrl+Z (Normal-Modus): Undo. Space, r: Redo.
- Ctrl+B / Space, e: Dateibaum.
- Ctrl+P / Space, f, f: Datei suchen.
- Space, f, g: Text im Projekt suchen.
- Space, b, n / p: nächste / vorige Datei.
- Space, b, d: Datei schließen.
- F2: Symbol umbenennen. F12 / gd: Definition. K: Dokumentation. gr: Referenzen.
- Space, c, a: Code-Aktion. Space, c, d: Fehlerdetails.
- Space, c, f: formatieren, bewusst nur auf Anforderung.
- Space, x, x: Diagnosen. Space, t: Terminal.
- Tab / Shift+Tab: Autocomplete (in Snippets auch Tab-Navigation).
- Escape: zurück in den Normalmodus bzw. Suchmarkierungen entfernen.
- :q oder Space, q: Fenster schließen.

Wenn das Terminal Ctrl+V oder Ctrl+C selbst abfängt, müssen seine Keybindings ggf. angepasst werden. Alternativ funktionieren die normalen y/p-Tasten mit der Systemzwischenablage.

## 5. Später übernehmen oder Dotfiles sichern

Du kannst dauerhaft mit dem Profil arbeiten oder nach dem Test das Verzeichnis nach ~/.config/nvim verschieben. Falls dort bereits eine alte Konfiguration liegt, sichere sie vorher; überschreibe nichts blind. Wenn du das getrennte Profil beibehältst, kannst du z. B. in Fish eine Funktion namens nvim-ide anlegen, die env NVIM_APPNAME=nvim-tokyonight nvim $argv aufruft.

Für OneDev: Committe die Lua-Dateien, README.md, .gitignore und nach dem ersten Start die automatisch generierte lazy-lock.json. Die Lockdatei erleichtert identische Plugin-Versionen auf PC und Laptop. Die heruntergeladenen Plugins, Parser und Language-Server gehören dagegen nicht ins Repo.

## Wichtige Hinweise

Die Konfiguration installiert Plugins und Developer-Tools aus deren üblichen Online-Quellen. Prüfe diese bei Bedarf und behalte lazy-lock.json im Versionsmanagement. Updates werden bewusst nicht automatisch durchgeführt. Prüfe insbesondere Versionsanforderungen, wenn Arch später Neovim aktualisiert.

Ein vollständiger Start mit heruntergeladenen Plugins und Language-Servern konnte im Erstellungssystem nicht ausgeführt werden. Die Lua-Dateien wurden syntaktisch überprüft. Die Erstinstallation auf deinem Arch-System ist daher der eigentliche Funktionstest.
