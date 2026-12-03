---
name: roblox-monetization-setup
description: Creating a Roblox game's game passes and developer products automatically (names, descriptions, prices, icons) through the Roblox Open Cloud API or the Studio MCP, then wiring them into the shop UI and purchase handling. Use when the user asks to "monetize the game", "make game passes", "add dev products", "set up the shop", "make the shop items and icons", or when a shop UI needs real product IDs. Decide what to sell with roblox-game-design first.
---

# Roblox monetization setup

Claude can create every pass and product, with its price and icon, from one prompt, once it has an Open Cloud API key. What to sell comes from `roblox-game-design` (fair, cosmetic or convenience, nothing pay-to-win, no paid random items for a young audience).

## One-time setup (the user does this; Claude never sees the key in chat)

1. In the Creator Dashboard at create.roblox.com, open **All tools -> API Keys**, then **Create API Key**.
2. Name it (e.g. `claude-monetization`). Under **Access Permissions**, add the **game-passes** and **developer-products** API systems, select the game (experience), and give each **read + write**. Add nothing else (least privilege).
3. Optional: restrict it by IP and set an expiration date.
4. Click **Save & Generate Key**, then store the key as a **user environment variable**, never in the repo or the chat:
   ```powershell
   [Environment]::SetEnvironmentVariable("ROBLOX_OPEN_CLOUD_KEY", "<paste key>", "User")
   ```
   Open a new terminal afterwards. Claude reads `$env:ROBLOX_OPEN_CLOUD_KEY` at runtime and never prints it.
5. Note the game's **Universe ID** (Creator Dashboard -> the experience -> copy Universe ID).

Alternative: the Roblox Studio MCP server can use Open Cloud with the "Money & monetization" permission section (scopes `developer-product:*`, `game-pass:*`), so no separate key file is needed when that MCP is connected.

## Steps

1. **Catalog.** Write `docs/monetization.md`: each item's type (game pass = one-time, permanent; developer product = consumable, repeatable), name, one-line description, price in Robux, what it grants, and which discovery signal it supports (spend days favour small repeatable products).
2. **Icons.** Generate one icon per item in the game's UI style (`roblox-ui-builder` style sheet): square, 512x512 PNG, clear silhouette, readable at small size, no text. Use whatever image tool is available (an image MCP, the Codex image plugin, or ChatGPT image generation through Codex). Save them in `assets/icons/`.
3. **Create through Open Cloud** with a script in the repo (`scripts/create_products.py` or `.ps1`) that reads the catalog and calls:
   - Developer products: `POST https://apis.roblox.com/developer-products/v2/universes/{universeId}/developer-products`, and `PATCH .../developer-products/{productId}` to update.
   - Game passes: the Game passes Create/Update endpoints (multipart form with name, description, price, for-sale flag and image file).
   Header `x-api-key: $env:ROBLOX_OPEN_CLOUD_KEY`. **Fetch the exact paths and field names from create.roblox.com/docs/cloud/reference/features/game-passes and .../developer-products before running**, because these APIs are beta and change. The script must be idempotent: list the existing items first and update by name instead of creating duplicates.
4. **Write the returned IDs** to a single Luau config module (`ReplicatedStorage/Config/Products.luau`) so the UI and handlers never hard-code IDs.
5. **Purchase handling (server):**
   - Developer products: one `MarketplaceService.ProcessReceipt` callback that grants the item, records the `PurchaseId` in a DataStore so a receipt is never granted twice, and returns `PurchaseGranted` only after the save succeeds.
   - Game passes: `UserOwnsGamePassAsync` on join (pcall + cache), and `PromptGamePassPurchaseFinished` to grant immediately after purchase.
   - The server validates every grant; the client only prompts.
6. **Wire the shop UI** to the config IDs (`PromptProductPurchase` / `PromptGamePassPurchase`) and show the price from `GetProductInfo`.
7. **Test in Studio** (purchases are free in Studio): buy every item, check each grants exactly once, then rejoin to check game-pass ownership persists.

Done when: every catalog item exists on Roblox with its icon and price, its ID is in `Products.luau`, and a Studio test purchase of each grants the right reward exactly once.

## Common mistakes

- Pasting the API key into chat or committing it; the key goes in an environment variable only.
- Granting the key more scopes than game-passes and developer-products.
- `ProcessReceipt` that grants before saving, or without a PurchaseId check, which double-grants on retries.
- Hard-coded product IDs scattered through scripts.
- Pay-to-win passes or paid random items aimed at kids (see the `roblox-game-design` policy checklist).
- Re-running the create script and making duplicate products.

## Quality checks

- [ ] Key read from `ROBLOX_OPEN_CLOUD_KEY`; nothing secret in the repo, logs or vault.
- [ ] Catalog reviewed against `roblox-game-design` monetization rules.
- [ ] Script is idempotent (list, then create or update).
- [ ] Every item test-purchased in Studio and granted exactly once.
