#!/usr/bin/env python3
"""Writes every theme file in files/ from palette.json (Charm's official CharmTone colours).
$Name becomes "#rrggbb", $Name.rgb "r,g,b", $Name.hex "rrggbb". Besides palette names there are accent roles, see ACCENTS.
Rerun after editing, then: charm-theme full. Without arguments it builds every accent."""
import json, re, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parent
PAL = json.loads((ROOT / "palette.json").read_text())

def blend(a, b, t):
    a, b = ([int(PAL[n][i:i+2], 16) for i in (1, 3, 5)] for n in (a, b))
    return "#" + "".join(f"{round(x + (y - x) * t):02x}" for x, y in zip(a, b))

# Strong: fills behind Butter text (selections, active tabs). Accent: coloured text. Second: cursor and small highlights. Tint: soft second text colour.
# Soft: Dux's sliders, switches and pills; they cover a lot of area, so it is muted. Selected: selected rows in Dux.
# Edge: focused window border, from A to B. Ramp: graphs in btop, low to high.
ACCENTS = {
    "purple": dict(Strong=PAL["Charple"], Accent=PAL["Hazy"], Second=PAL["Dolly"], Tint=PAL["Blush"], Soft=blend("Hazy", "Steam", .40), Selected=blend("Char", "Charple", .22),
                   EdgeA=PAL["Charple"], EdgeB=PAL["Dolly"], RampA=PAL["Charple"], RampB=PAL["Violet"], RampC=PAL["Dolly"]),
    "magenta": dict(Strong=blend("Urchin", "Pepper", .18), Accent=PAL["Blush"], Second=PAL["Pony"], Tint=PAL["Cheeky"], Soft=blend("Dolly", "Steam", .50), Selected=blend("Char", "Urchin", .22),
                    EdgeA=PAL["Pony"], EdgeB=PAL["Violet"], RampA=PAL["Urchin"], RampB=PAL["Pony"], RampC=PAL["Uni"]),
    "green": dict(Strong=blend("Pickle", "Pepper", .32), Accent=PAL["Guac"], Second=PAL["Julep"], Tint=PAL["Bok"], Soft=PAL["Mojito"], Selected=blend("Char", "Pickle", .22),
                  EdgeA=PAL["Pickle"], EdgeB=PAL["Julep"], RampA=PAL["Pickle"], RampB=PAL["Julep"], RampC=PAL["Zest"]),
}
BARS = {"purple": "Charple Plum Violet Mochi Dolly Cheeky Salmon Uni", "magenta": "Prince Urchin Flamingo Pony Cherry Tuna Salmon Uni", "green": "Damson Zinc Pickle Guac Julep Bok Zest Citron"}
# The gradient in rmpc, left to right.
RMPC = {"purple": "Charple Dolly Salmon", "magenta": "Charple Pony Tang", "green": "Malibu Julep Citron"}
if len(sys.argv) < 2:
    sys.exit(max(subprocess.run([sys.executable, __file__, a]).returncode for a in ACCENTS))
ACCENT = sys.argv[1]
OUT = ROOT / "files" / ACCENT
PAL |= ACCENTS[ACCENT]

def fill(text):
    def sub(m):
        h = PAL[m[1]]
        return {None: h.lower(), ".rgb": ",".join(str(int(h[i:i+2], 16)) for i in (1, 3, 5)), ".hex": h[1:].lower()}[m[2]]
    return re.sub(r"\$([A-Z][A-Za-z]+)(\.rgb|\.hex)?\b", sub, text)

def write(name, text):
    p = OUT / name; p.parent.mkdir(parents=True, exist_ok=True); p.write_text(fill(text))

def recolour(text, table):
    out = re.sub(r"#[0-9a-fA-F]{6}", lambda m: fill(table.get(m[0].lower(), m[0])), text)
    return out

# ---------------------------------------------------------------- terminals
# Crush's own ANSI mapping, except blue (Charple) and bright black (Iron): both are too dark to read as text on Pepper.
ANSI = "BBQ Coral Guac Mustard Hazy Dolly Malibu Smoke Squid Tuna Julep Zest Anchovy Blush Sardine Salt".split()
write("kitty.conf", "# Charm (CharmTone) - made by charm-theme\n" + "\n".join(f"color{i} ${c}" for i, c in enumerate(ANSI)) + """
background $Pepper
foreground $Sash
cursor $Second
cursor_text_color $Pepper
cursor_trail_color $Second
selection_background $Strong
selection_foreground $Butter
url_color $Bok
active_border_color $Strong
inactive_border_color $Char
bell_border_color $Zest
active_tab_background $Strong
active_tab_foreground $Butter
inactive_tab_background $BBQ
inactive_tab_foreground $Smoke
tab_bar_background $Pepper
mark1_background $Dolly
mark1_foreground $Pepper
mark2_background $Julep
mark2_foreground $Pepper
mark3_background $Zest
mark3_foreground $Pepper
""")
names = "black red green yellow blue magenta cyan white".split()
row = lambda cs: "\n".join(f"{n:<7} = '${c}'" for n, c in zip(names, cs))
write("alacritty.toml", f"""# Charm (CharmTone) - made by charm-theme
[colors.primary]
background = '$Pepper'
foreground = '$Sash'

[colors.cursor]
text = '$Pepper'
cursor = '$Second'

[colors.vi_mode_cursor]
text = '$Pepper'
cursor = '$Julep'

[colors.search.matches]
foreground = '$Pepper'
background = '$Zest'

[colors.search.focused_match]
foreground = '$Pepper'
background = '$Second'

[colors.footer_bar]
foreground = '$Butter'
background = '$Strong'

[colors.hints.start]
foreground = '$Pepper'
background = '$Zest'

[colors.hints.end]
foreground = '$Pepper'
background = '$Bok'

[colors.selection]
text = '$Butter'
background = '$Strong'

[colors.normal]
{row(ANSI[:8])}

[colors.bright]
{row(ANSI[8:])}
""")

# ---------------------------------------------------------------- terminal apps
grad = lambda k, a, b, c: f'theme[{k}_start]="{a}"\ntheme[{k}_mid]="{b}"\ntheme[{k}_end]="{c}"\n'
write("btop.theme", """# Charm (CharmTone) - made by charm-theme
theme[main_bg]="$Pepper"
theme[main_fg]="$Sash"
theme[title]="$Butter"
theme[hi_fg]="$Second"
theme[selected_bg]="$Strong"
theme[selected_fg]="$Butter"
theme[inactive_fg]="$Oyster"
theme[graph_text]="$Squid"
theme[meter_bg]="$Char"
theme[proc_misc]="$Bok"
theme[cpu_box]="$Strong"
theme[mem_box]="$RampB"
theme[net_box]="$Second"
theme[proc_box]="$Strong"
theme[div_line]="$Char"
""" + grad("temp", "$Hazy", "$Dolly", "$Coral") + grad("cpu", "$RampA", "$RampB", "$RampC") + grad("free", "$Guac", "$Julep", "$Bok")
  + grad("cached", "$Thunder", "$Malibu", "$Sardine") + grad("available", "$Charple", "$Hazy", "$Orchid") + grad("used", "$Violet", "$Dolly", "$Tuna")
  + grad("download", "$Charple", "$Malibu", "$Julep") + grad("upload", "$Plum", "$Dolly", "$Uni") + grad("process", "$RampA", "$RampB", "$RampC"))

bars = ["$" + n for n in BARS[ACCENT].split()]
write("cava", "# Charm (CharmTone) - made by charm-theme\n[color]\nbackground = default\nforeground = '$Second'\n\ngradient = 1\n"
      + "".join(f"gradient_color_{i} = '{c}'\n" for i, c in enumerate(bars, 1)))

def mix(a, b, t): return "#" + "".join(f"{round(int(a[i:i+2], 16) * (1 - t) + int(b[i:i+2], 16) * t):02x}" for i in (1, 3, 5))
# rmpc's gradient, from left to right on the tab name, the progress bar and the spectrum. Dim is the part of the song still to come.
# Wave is for an rmpc without our patch, which can only colour the spectrum from the bottom up.
FADE = [PAL[n] for n in RMPC[ACCENT].split()]
def fade(t): i = min(int(t * 2), 1); return mix(FADE[i], FADE[i + 1], t * 2 - i)
PAL |= {"Fade" + n: c for n, c in zip("ABC", FADE)} | {"Dim" + n: mix(PAL["Pepper"], c, .30) for n, c in zip("ABC", FADE)}
PAL |= {"WaveLow": mix(PAL["Pepper"], FADE[0], .8), "WaveMid": FADE[1], "WaveHigh": FADE[2]}
def letters(m): return ", ".join(f'(kind: Text("{c}"), style: (fg: "{fade(i / (len(m[1]) - 1))}", modifiers: "Bold"))' for i, c in enumerate(m[1]))
write("rmpc.ron", re.sub(r'"letters:([^"]+)"', letters, (ROOT / "build-rmpc-base.ron").read_text()))    # the layout and colours are in that file

# The code preview colours reuse the structure of Catppuccin's tmTheme (MIT, licence copied alongside).
MOCHA = {"#89b4fa": "$Hazy", "#94e2d5": "$Bok", "#f9e2af": "$Zest", "#1e1e2e": "$Pepper", "#f5c2e7": "$Dolly", "#f38ba8": "$Coral", "#a6e3a1": "$Guac",
         "#313244": "$BBQ", "#f2cdcd": "$Cheeky", "#cdd6f4": "$Sash", "#7f849c": "$Oyster", "#45475a": "$Char", "#ffffff": "$Butter", "#9399b2": "$Squid",
         "#585b70": "$Iron", "#fab387": "$Tang", "#cba6f7": "$Blush", "#eba0ac": "$Tuna", "#89dceb": "$Malibu", "#f5e0dc": "$Dolly", "#b4befe": "$Hazy",
         "#a6adc8": "$Steam", "#6c7086": "$Oyster", "#3e5767": "$Iron"}
write("yazi/flavor.toml", """# Charm (CharmTone) - made by charm-theme, for yazi 26
[mgr]
cwd = { fg = "$Accent" }
find_keyword = { fg = "$Zest", bold = true, italic = true, underline = true }
find_position = { fg = "$Dolly", bg = "reset", bold = true, italic = true }
symlink_target = { fg = "$Squid", italic = true }
marker_copied = { fg = "$Julep", bg = "$Julep" }
marker_cut = { fg = "$Coral", bg = "$Coral" }
marker_marked = { fg = "$Bok", bg = "$Bok" }
marker_selected = { fg = "$Dolly", bg = "$Dolly" }
count_copied = { fg = "$Pepper", bg = "$Julep" }
count_cut = { fg = "$Pepper", bg = "$Coral" }
count_selected = { fg = "$Pepper", bg = "$Dolly" }
border_style = { fg = "$Char" }

[tabs]
active = { fg = "$Butter", bg = "$Strong", bold = true }
inactive = { fg = "$Smoke", bg = "$BBQ" }

[mode]
normal_main = { fg = "$Butter", bg = "$Strong", bold = true }
normal_alt = { fg = "$Accent", bg = "$BBQ" }
select_main = { fg = "$Pepper", bg = "$Dolly", bold = true }
select_alt = { fg = "$Dolly", bg = "$BBQ" }
unset_main = { fg = "$Pepper", bg = "$Coral", bold = true }
unset_alt = { fg = "$Coral", bg = "$BBQ" }

[indicator]
parent = { fg = "$Sash", bg = "$Char" }
current = { fg = "$Butter", bg = "$Strong", bold = true }
preview = { bg = "$BBQ" }

[status]
perm_sep = { fg = "$Oyster" }
perm_type = { fg = "$Accent" }
perm_read = { fg = "$Zest" }
perm_write = { fg = "$Coral" }
perm_exec = { fg = "$Guac" }
progress_label = { fg = "$Butter", bold = true }
progress_normal = { fg = "$Strong", bg = "$Char" }
progress_error = { fg = "$Coral", bg = "$Char" }

[which]
border = { fg = "$Strong" }
mask = { bg = "$BBQ" }
cand = { fg = "$Bok" }
rest = { fg = "$Squid" }
desc = { fg = "$Dolly" }
separator_style = { fg = "$Iron" }

[confirm]
border = { fg = "$Strong" }
title = { fg = "$Accent" }
btn_yes = { fg = "$Pepper", bg = "$Dolly" }

[spot]
border = { fg = "$Strong" }
title = { fg = "$Accent" }
tbl_col = { fg = "$Accent" }
tbl_cell = { fg = "$Butter", bg = "$Strong" }

[notify]
title_info = { fg = "$Julep" }
title_warn = { fg = "$Zest" }
title_error = { fg = "$Coral" }

[pick]
border = { fg = "$Strong" }
active = { fg = "$Dolly", bold = true }

[input]
border = { fg = "$Strong" }

[cmp]
border = { fg = "$Strong" }
active = { fg = "$Butter", bg = "$Strong" }

[tasks]
border = { fg = "$Strong" }
hovered = { fg = "$Dolly", bold = true }

[help]
border = { fg = "$Strong" }
chord = { fg = "$Bok" }
action = { fg = "$Smoke" }
hovered = { fg = "$Butter", bg = "$Strong", bold = true }

[filetype]
rules = [
  { mime = "**/image/*", fg = "$Bok" },
  { mime = "**/{audio,video}/*", fg = "$Dolly" },
  { mime = "**/application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}", fg = "$Tang" },
  { mime = "**/application/{pdf,doc,rtf}", fg = "$Zest" },
  { mime = "vfs/{absent,stale}", fg = "$Oyster" },
  { url = "*", is = "orphan", fg = "$Coral" },
  { url = "*", is = "exec", fg = "$Guac" },
  { url = "*/", fg = "$Accent" },
  { url = "*", fg = "$Sash" },
]
""")
write("yazi/tmtheme.xml", recolour((ROOT / "build-yazi-base.xml").read_text(), MOCHA).replace("Catppuccin Mocha", "Charm").replace("theme.dark.catppuccin-mocha", "theme.dark.charm"))
(OUT / "yazi/LICENSE").write_text((ROOT / "build-yazi-LICENSE").read_text())

# ---------------------------------------------------------------- GTK
G = dict(accent=("$Strong", "$Butter"), destructive=("$Coral", "$Pepper"), error=("$Coral", "$Pepper"), success=("$Guac", "$Pepper"), warning=("$Zest", "$Pepper"),
         window=("$Pepper", "$Sash"), view=("$Pepper", "$Sash"), headerbar=("$BBQ", "$Sash"), popover=("$BBQ", "$Sash"), card=("$BBQ", "$Sash"),
         dialog=("$BBQ", "$Sash"), overview=("$BBQ", "$Sash"), sidebar=("$BBQ", "$Sash"), secondary_sidebar=("$Pepper", "$Sash"), thumbnail=("$Char", "$Sash"))
flat = {f"{k}_{p}_color": v for k, (bg, fg) in G.items() for p, v in (("bg", bg), ("fg", fg))}
flat |= dict(accent_color="$Accent", destructive_color="$Coral", error_color="$Coral", success_color="$Julep", warning_color="$Zest",
             headerbar_backdrop_color="$Pepper", sidebar_backdrop_color="$Pepper", sidebar_border_color="$Pepper", headerbar_border_color="$Sash")
defs = "".join(f"@define-color {k} {v};\n" for k, v in flat.items())
defs += """@define-color theme_selected_bg_color @accent_bg_color;
@define-color theme_selected_fg_color @accent_fg_color;
@define-color theme_unfocused_fg_color @window_fg_color;
@define-color theme_unfocused_text_color @view_fg_color;
@define-color theme_unfocused_bg_color @window_bg_color;
@define-color theme_unfocused_base_color @window_bg_color;
@define-color theme_unfocused_selected_bg_color @accent_bg_color;
@define-color theme_unfocused_selected_fg_color @accent_fg_color;
"""
head = "/* Charm (CharmTone) - made by charm-theme */\n"
# Without these GTK keeps selections and sidebar icons grey, and the theme looks like stock Adwaita
SIDE = """
/* accent on selected rows, sidebar icons and selected files */
{side}:selected, {side}:selected:hover {{ background-color: $Selected; color: $Sash; }}
{side} image {{ color: $Soft; opacity: 1; }}
{side}:selected image, {side} button image {{ color: $Sash; }}
"""
write("gtk3.css", head + defs + SIDE.format(side="placessidebar row"))
write("gtk4.css", head + defs + "\n:root {\n" + "".join(f"  --{k.replace('_', '-')}: {v};\n" for k, v in flat.items()) + "}\n" + SIDE.format(side=".navigation-sidebar > row")
      + "gridview > child:selected, columnview > listview > row:selected { background-color: $Selected; color: $Sash; }\n")

# ---------------------------------------------------------------- Qt and KDE
# windowText button light midlight dark mid text brightText buttonText base window shadow highlight highlightedText link visited altBase none tipBase tipText placeholder accent
# Fusion lightens the button colour a lot, so it gets a darker one than GTK to end up looking the same
qt = "$Sash $BBQ $Oyster $Iron $Pepper $BBQ $Sash $Butter $Sash $Pepper $Pepper #000000 $Strong $Butter $Bok $Tint $BBQ $Pepper $Char $Sash $Squid $Strong".split()
off = "$Oyster $BBQ $Oyster $Iron $Pepper $BBQ $Oyster $Squid $Oyster $Pepper $Pepper #000000 $Char $Squid $Squid $Squid $BBQ $Pepper $Char $Squid $Oyster $Char".split()
write("qt6ct.conf", f"[ColorScheme]\nactive_colors={', '.join(qt)}\ndisabled_colors={', '.join(off)}\ninactive_colors={', '.join(qt)}\n")
def kde(section, bg, alt, fg="$Sash", inactive="$Steam", active="$Tint", link="$Bok"):
    keys = dict(BackgroundAlternate=alt, BackgroundNormal=bg, DecorationFocus="$Strong", DecorationHover="$Accent", ForegroundActive=active, ForegroundInactive=inactive,
                ForegroundLink=link, ForegroundNegative="$Coral", ForegroundNeutral="$Zest", ForegroundNormal=fg, ForegroundPositive="$Guac", ForegroundVisited="$Violet")
    return f"[{section}]\n" + "".join(f"{k}={v}{'.rgb' if v[0] == '$' else ''}\n" for k, v in keys.items()) + "\n"
write("kde.colors", """[General]
ColorScheme=Charm
Name=Charm

[ColorEffects:Disabled]
Color=$Pepper.rgb
ColorAmount=0
ColorEffect=0
ContrastAmount=0.65
ContrastEffect=1
IntensityAmount=0.1
IntensityEffect=2

[ColorEffects:Inactive]
ChangeSelectionColor=true
Color=$BBQ.rgb
ColorAmount=0.025
ColorEffect=2
ContrastAmount=0.1
ContrastEffect=2
Enable=false
IntensityAmount=0
IntensityEffect=0

""" + kde("Colors:Button", "$Char", "$BBQ") + kde("Colors:Complementary", "$Pepper", "$BBQ") + kde("Colors:Header", "$BBQ", "$Pepper")
    + kde("Colors:Header][Inactive", "$Pepper", "$BBQ") + kde("Colors:Selection", "$Strong", "$Strong", "$Butter", "$Sash", "$Butter", "$Bok")
    + kde("Colors:Tooltip", "$Char", "$BBQ") + kde("Colors:View", "$Pepper", "$BBQ") + kde("Colors:Window", "$BBQ", "$Char")
    + "[WM]\nactiveBackground=$BBQ.rgb\nactiveBlend=$Sash.rgb\nactiveForeground=$Sash.rgb\ninactiveBackground=$Pepper.rgb\ninactiveBlend=$Squid.rgb\ninactiveForeground=$Squid.rgb\n")

# ---------------------------------------------------------------- Dux Shell: Crush's near-black surfaces, colour only as an accent
# secondaryContainer is what Dux paints "off" parts with (empty slider track, unselected pills), so it has to stay neutral
write("dux-theme.json", json.dumps({"name": "Charm", "id": "charm", "dark": {
    "name": "Charm", "primary": "$Soft", "primaryText": "$Pepper", "primaryContainer": "$Jelly", "onPrimaryContainer": "$Butter",
    "secondary": "$Second", "secondaryContainer": "$Iron", "onSecondaryContainer": "$Sash",
    "selectedContainer": "$Selected", "onSelectedContainer": "$Sash", "accentOnSelectedContainer": "$Sash",
    "tertiary": "$Bok", "tertiaryContainer": "$Gator", "onTertiaryContainer": "$Dew",
    "surface": "$Pepper", "background": "$Pepper", "surfaceText": "$Sash", "backgroundText": "$Sash",
    "surfaceVariant": "$Char", "surfaceVariantText": "$Smoke", "surfaceTint": "$Soft", "outline": "$Oyster", "outlineVariant": "$Char",
    "surfaceContainerLowest": "#19181e", "surfaceContainerLow": "#26252d", "surfaceContainer": "$BBQ", "surfaceContainerHigh": "$Char",
    "surfaceContainerHighest": "$Iron", "surfaceBright": "$Iron", "surfaceDim": "#19181e",
    "inversePrimary": "$Strong", "inverseSurface": "$Sash", "inverseOnSurface": "$Pepper",
    "error": "$Coral", "errorText": "$Pepper", "errorContainer": "$Steak", "errorContainerText": "$Sakura",
    "warning": "$Zest", "info": "$Malibu", "success": "$Julep"}}, indent=2) + "\n")

# ---------------------------------------------------------------- Hyprland
write("hypr-charm.lua", """-- Charm (CharmTone) - made by charm-theme. Two-colour gradient on the focused window.
-- Corner radius comes from Dux (dms/layout.lua), so this file is the same in both modes.
local focused = { colors = { "rgb($EdgeA.hex)", "rgb($EdgeB.hex)" }, angle = 45 }
local idle = "rgb($Char.hex)"

hl.config({
    general = { col = { active_border = focused, inactive_border = idle } },
    group = {
        col = { border_active = focused, border_inactive = idle, border_locked_active = "rgb($Zest.hex)", border_locked_inactive = idle },
        groupbar = {
            text_color = "rgb($Butter.hex)",
            col = { active = "rgb($Strong.hex)", inactive = "rgb($Char.hex)", locked_active = "rgb($Prince.hex)", locked_inactive = "rgb($Char.hex)" },
        },
    },
    misc = { background_color = "rgb($Pepper.hex)" }, -- shown for a moment before the wallpaper loads
})
""")

# ---------------------------------------------------------------- Charm CLI tools
glow = json.loads((ROOT / "build-glow-base.json").read_text())
glow["document"]["color"] = "$Smoke"
glow["heading"]["color"] = "$Accent"
glow["h1"] |= {"color": "$Zest", "background_color": "$Strong"}
glow["h2"]["color"] = "$Second"; glow["h3"]["color"] = "$Tint"; glow["h6"]["color"] = "$Guac"
glow["hr"]["color"] = "$Char"
glow["link"]["color"] = "$Zinc"; glow["link_text"]["color"] = "$Guac"
glow["image"]["color"] = "$Cheeky"; glow["image_text"]["color"] = "$Squid"
glow["code"] |= {"color": "$Coral", "background_color": "$Char"}
glow["code_block"]["color"] = "$Squid"
CH = dict(text="$Smoke", comment="$Oyster", comment_preproc="$Bengal", keyword="$Malibu", keyword_reserved="$Pony", keyword_namespace="$Pony", keyword_type="$Guppy",
          operator="$Salmon", punctuation="$Zest", name="$Smoke", name_builtin="$Cheeky", name_tag="$Mauve", name_attribute="$Hazy", name_class="$Salt",
          name_decorator="$Citron", name_function="$Guac", literal_number="$Julep", literal_string="$Cumin", literal_string_escape="$Bok",
          generic_deleted="$Coral", generic_inserted="$Guac", generic_subheading="$Squid")
for k, v in CH.items(): glow["code_block"]["chroma"][k]["color"] = v
glow["code_block"]["chroma"]["error"] = {"color": "$Butter", "background_color": "$Sriracha"}
glow["code_block"]["chroma"]["background"]["background_color"] = "$BBQ"
write("glow.json", json.dumps(glow, indent=2, ensure_ascii=False) + "\n")

GUM = dict(CHOOSE_CURSOR_FOREGROUND="$Second", CHOOSE_HEADER_FOREGROUND="$Accent", CHOOSE_ITEM_FOREGROUND="$Smoke", CHOOSE_SELECTED_FOREGROUND="$Julep",
           CONFIRM_PROMPT_FOREGROUND="$Accent", CONFIRM_SELECTED_FOREGROUND="$Pepper", CONFIRM_SELECTED_BACKGROUND="$Second", CONFIRM_UNSELECTED_FOREGROUND="$Smoke",
           CONFIRM_UNSELECTED_BACKGROUND="$Char", INPUT_PROMPT_FOREGROUND="$Second", INPUT_CURSOR_FOREGROUND="$Second", INPUT_PLACEHOLDER_FOREGROUND="$Oyster",
           INPUT_HEADER_FOREGROUND="$Accent", WRITE_CURSOR_FOREGROUND="$Second", WRITE_HEADER_FOREGROUND="$Accent", FILTER_INDICATOR_FOREGROUND="$Second",
           FILTER_MATCH_FOREGROUND="$Second", FILTER_PROMPT_FOREGROUND="$Accent", FILTER_HEADER_FOREGROUND="$Accent", FILTER_SELECTED_PREFIX_FOREGROUND="$Julep",
           FILTER_PLACEHOLDER_FOREGROUND="$Oyster", SPIN_SPINNER_FOREGROUND="$Second", SPIN_TITLE_FOREGROUND="$Smoke")
write("fish-charm.fish", "# Charm colours for gum and glow - made by charm-theme\n" + "".join(f"set -gx GUM_{k} '{v}'\n" for k, v in GUM.items())
      + "set -gx GLAMOUR_STYLE ~/.config/glow/charm.json\n")
write("glow.yml", "# made by charm-theme\nstyle: \"~/.config/glow/charm.json\"\nmouse: false\npager: false\nwidth: 100\n")

# ---------------------------------------------------------------- Claude Code
# Code inside its diffs is always Monokai. The dark-ansi base would use the colours from kitty there, but turns added and removed lines the same grey.
tint = lambda c, t, base="Pepper": mix(PAL[base], PAL[c], t)
CLAUDE = dict(
    claude="$Accent", claudeShimmer="$Second", clawd_body="$Accent", clawd_background="$Pepper",
    text="$Sash", inverseText="$Pepper", inactive="$Steam", inactiveShimmer="$Steep", subtle="$Squid",
    suggestion="$Accent", permission="$Tint", permissionShimmer="$Butter", remember="$Malibu",
    success="$Guac", error="$Coral", warning="$Zest", warningShimmer="$Butter", merged="$Violet",
    promptBorder="$Strong", promptBorderShimmer="$Accent", planMode="$Malibu", autoAccept="$Orchid", bashBorder="$Tuna",
    ide="$Sardine", fastMode="$Tang", fastModeShimmer="$Yam", effortUltra="$Mochi",
    diffAdded=tint("Guac", .15), diffAddedDimmed=tint("Guac", .08), diffAddedWord=tint("Guac", .36),
    diffRemoved=tint("Coral", .15), diffRemovedDimmed=tint("Coral", .08), diffRemovedWord=tint("Coral", .36),
    userMessageBackground=tint("Strong", .18, "BBQ"), userMessageBackgroundHover=tint("Strong", .30, "BBQ"), selectionBg="$Strong",
    bashMessageBackgroundColor="$BBQ", memoryBackgroundColor="$BBQ", composerSidebarBackground="$BBQ",
    rate_limit_fill="$Accent", rate_limit_empty="$Char", briefLabelYou="$Tint", briefLabelClaude="$Accent")
CLAUDE |= {f"{k}_FOR_SUBAGENTS_ONLY": "$" + v for k, v in dict(red="Coral", blue="Malibu", green="Guac", yellow="Zest", purple="Orchid", orange="Tang", pink="Cheeky", cyan="Turtle").items()}
for k, v in dict(red="Coral Salmon", orange="Tang Yam", yellow="Mustard Zest", green="Guac Julep", blue="Malibu Sardine", indigo="Hazy Anchovy", violet="Violet Mauve").items():
    CLAUDE[f"rainbow_{k}"], CLAUDE[f"rainbow_{k}_shimmer"] = ("$" + c for c in v.split())
write("claude.json", json.dumps({"name": "Crush", "base": "dark", "overrides": CLAUDE}, indent=2) + "\n")

left = [str(p.relative_to(OUT)) for p in OUT.rglob("*") if p.is_file() and p.suffix != ".png" and re.search(r"\$[A-Z][a-z]+", p.read_text())]
print(f"{ACCENT}: built", sum(p.is_file() for p in OUT.rglob("*")), "files;", "unresolved: " + ", ".join(left) if left else "all colours resolved")
