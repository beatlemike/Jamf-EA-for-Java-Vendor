<img src="Java%20Vendor%20EA%20Icon.png" alt="Java Vendor EA" width="128">

# Java Vendor EA
![platform][platform-Jamf-shield] ![language][language-zshell-shield]

**macOS** extension attribute for use in **Jamf** that reports the vendor of every Java JDK installed on a Mac computer.

---

## Overview

| Extension Attribute | Multiple JDKs | Friendly Vendor Names | Removes Duplicates |
|---------------------|---------------|-----------------------|--------------------|
| [Java Vendor EA](Java%20Vendor%20EA.zsh) | ✅ | ✅ | ✅ |

---

## Table of Contents

- [What It Does](#what-it-does)
- [Where It Looks](#where-it-looks)
- [How It Works](#how-it-works)
- [Usage](#usage)
- [Notes for Developers](#notes-for-developers)

---

## What It Does

- Finds every JDK installed in the system Java folder
- Reads each JDK's bundle ID to work out who made it
- Converts the bundle ID into a friendly vendor name (e.g. `temurin` → `Eclipse`)
- Returns a sorted list of unique vendors, one per line, or `None` if no JDKs are installed

---

## Where It Looks

**JDK Info.plist files:**
```
/Library/Java/JavaVirtualMachines/*/Contents/Info.plist
```

**Binaries used:**
- `/usr/bin/defaults`
- `/usr/bin/awk`
- `/usr/bin/sort`

---

## How It Works

1. **Find JDKs**
   - Loops through every `Info.plist` under `/Library/Java/JavaVirtualMachines/*/Contents/`
   - Skips quietly if no JDKs are installed

2. **Read the Bundle ID**
   - Reads `CFBundleIdentifier` from each `Info.plist`
   - Grabs the second chunk of the ID (e.g. `com.azul.zulu.21.jdk` → `azul`)

3. **Map to a Vendor Name**

   | Bundle ID Chunk | Result |
   |-----------------|--------|
   | `adoptopenjdk` | AdoptOpenJDK |
   | `amazon` | Amazon |
   | `apple` | Apple |
   | `azul` | Azul |
   | `bellsoft` | BellSoft |
   | `ibm` | IBM |
   | `java` | OpenJDK |
   | `microsoft` | Microsoft |
   | `openlogic` | OpenLogic |
   | `oracle` | Oracle |
   | `sap` | SAP |
   | `temurin` | Eclipse |
   | anything else | Unknown |

4. **Build the Result**
   - Sorts the vendors and removes duplicates
   - Returns `None` if no JDKs were found

---

## Usage

Intended to be deployed as a Jamf extension attribute:

- Runs as root during inventory update (Jamf handles this)
- Runs on all managed Mac computers at recurring inventory
- No logged-in user or extra tools required

**Example results:**

| Installed | Result |
|-----------|--------|
| Nothing | `None` |
| Temurin 17 and Temurin 21 | `Eclipse` |
| Corretto 17 and Zulu 21 | `Amazon`<br>`Azul` |

---

## Notes for Developers

- To add a vendor, add a line to the `case` block using the second chunk of that vendor's bundle ID
- Results are multi-line, so use **like** instead of **is** in Smart Group criteria
- Only system-level JDKs are checked; per-user JDKs in `~/Library/Java/JavaVirtualMachines` aren't included
- The `(N)` on the glob is zsh's null-glob, which keeps the script from erroring when no JDKs exist

[platform-Jamf-shield]: https://img.shields.io/badge/platform-Jamf-blue
[language-zshell-shield]: https://img.shields.io/badge/language-zshell-green