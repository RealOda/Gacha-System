
https://github.com/user-attachments/assets/bbbfa40d-2ced-4ffd-8ba7-eeb2cd6da7df
# Modular Weighted Gacha System

A secure, modular Gacha System designed for Roblox games with exploit-proof server validation and dynamic probability calculations.

## Key Features
* **Modular Design:** Driven by a centralized ModuleScript config for easy balance tweaks.
* **Exploit-Proof Architecture:** All currency checks, RNG selection, and inventory modifications are validated strictly on the server.
* **Dynamic Weighted Probability:** Uses an algorithm that calculates weights dynamically rather than relying on hardcoded percentages.
* **Responsive UI Handshake:** Smooth client-server communication using RemoteEvents to update leaderstats and on-screen displays.
## 📹 Preview
![Gacha System Demo](https://github.com/user-attachments/assets/8a986195-a97f-4e6e-b1f5-794c8a71833f)

## 📁 Project Structure
* **ReplicatedStorage/**
  * `GachaData` — Stores item data, weights, and price configurations.
  * `RollGEvent` — RemoteEvent handling client-server network signals.
* **ServerScriptService/**
  * `GachaServer` — Secure server script handling currency checks, roll execution, and data saving.
* **StarterGui/**
  * `GachaClient` — LocalScript managing button triggers, toggle states, and visual drop displays.

## 🛠️ Tech Stack
* **Language:** Luau
* **Platform:** Roblox Studio
* **Patterns:** Client-Server Handshake, Data Modules, Event-Driven UI


