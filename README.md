# Bagnon_ItemLevel — WotLK 3.3.5a Backport
<img width="1024" height="1024" alt="Bagnon_ItemLevel" src="https://github.com/user-attachments/assets/3e43ec3c-4fca-4f68-9163-77fd8ae1fe88" />

# BEFORE #
<img width="415" height="81" alt="Bagnon item_level Before" src="https://github.com/user-attachments/assets/4fba6307-595c-463a-858e-eb96f2b78496" />

# AFTER #
<img width="411" height="82" alt="Bagnon item_level After" src="https://github.com/user-attachments/assets/a730bf4a-fe39-4a1e-bbff-82f5f2db75f3" />

**Original Addon:** Lars "Goldpaw" Norberg  
**Backported for WotLK 3.3.5a by:** xLT69x  
**Server:** Warmane Icecrown (WotLK 3.3.5a)

---

## What This Addon Does

Bagnon_ItemLevel is a lightweight plugin for the **Bagnon** bag addon.  
It adds a small item level number directly on top of each piece of equipable gear sitting in your bags, making it easy to see at a glance what level your items are without having to hover over each one.

- Displays the item level on every equipable item in your bags
- The number is color-coded to match the item's quality (grey, green, blue, purple, orange)
- Only shows on equipable gear — consumables, quest items, and other non-equippable items are left clean
- Sits neatly in the top-left corner of each bag slot and does not interfere with other Bagnon icons

---

## Requirements

> **Bagnon_ItemLevel will not work without the Bagnon core addon.**

You must have **Bagnon** installed and enabled for this plugin to load.  
Download Bagnon for WotLK 3.3.5a separately and place it in your AddOns folder alongside this addon.

---

## Installation

1. Download and install the **Bagnon** core addon for WotLK 3.3.5a.
2. Extract the `Bagnon_ItemLevel` folder from this zip.
3. Place the `Bagnon_ItemLevel` folder into:  
   `World of Warcraft\Interface\AddOns\`
4. Launch the game and make sure both **Bagnon** and **Bagnon_ItemLevel** are checked in your AddOns list at the character select screen.

---

## Folder Structure

```
Interface/
└── AddOns/
    ├── Bagnon/               ← Required core addon (install separately)
    └── Bagnon_ItemLevel/
        ├── Bagnon_ItemLevel.toc
        └── main.lua
```

---

## Notes

- This is a backport of the original multi-expansion addon, trimmed down to use only the APIs available in WotLK 3.3.5a.
- Legion-specific features (Artifact Relics, Crucible item levels) have been removed as they do not exist in WotLK.
- Tested for use on Warmane Icecrown private server.
