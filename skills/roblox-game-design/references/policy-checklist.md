# Policy checklist (check every feature)
- [ ] Content maturity: would this change a Maturity & Compliance Questionnaire answer? If yes, flag.
      Minimal/Mild needed for the youngest account tiers.
- [ ] No illegal/regulated drugs, misuse of Rx/OTC drugs, intoxication, or drug paraphernalia.
- [ ] Paid random items: all outcomes + numeric odds shown before purchase; luck boosts explained and
      odds updated live; blocked when PolicyService ArePaidRandomItemsRestricted is true; no trading
      of paid-random outcomes for ineligible users (IsPaidItemTradingAllowed).
- [ ] No simulated gambling.
- [ ] Player text filtered with TextService (names, signs, chat-like inputs).
- [ ] No social handles/links in-experience; links only via experience page Social Links.
- [ ] Assets (audio, meshes, images) have provenance + license recorded.
- [ ] Remote events validated server-side (rate, distance, ownership, type).
