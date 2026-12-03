# nl-btw-id

Use this package when you take a Dutch VAT identification number (btw-identificatienummer) as text and need to know it is well-formed before you store or send it. Start from `NL.BTW.ID`. A value that passes is well-formed. It is not necessarily issued.

## Laws

- Text is never cleaned up. Spaces and lowercase letters are refused, and `value` holds the text exactly as given.
- `NL.BTW.ID` takes exactly 14 characters: uppercase `NL`, nine ASCII digits, uppercase `B`, two ASCII digits. Length is checked before shape.
- A `NL.BTW.ID` is accepted if its nine digits pass the eleven test, as numbers built on an RSIN do, or if the whole text passes ISO 7064 MOD 97-10 with letters converted as in an IBAN, as sole-proprietor numbers issued since 2020 do. Under the eleven test the last two digits are not checked. No published source found so far states a check-digit rule for the btw-id itself.
- Nine zero digits are refused, even where MOD 97-10 would hold, as in `NL000000000B73`.
