// Offline code redemption for the Sphero app (personal use).
//
// The game used to send redeem codes to Sphero's server (orbotixplay.com),
// which replied with the reward as JSON. That server is gone. The patched
// CodeRedemptionManager.GenerateCodeURL calls RedeemUrl() instead: it works
// out the reward here, writes the same JSON the server used to send into a
// file, and returns a file:// address, so the game's own download, parsing
// and reward code runs unchanged.
//
// Codes (not case-sensitive, spaces and dashes ignored):
//   ALLTRICKS        every trick, including ones normally bought with cores
//   CORES / CORES500 cores (default 100, max 9999)
//   XP / XP120       experience minutes (default 60, max 9999)
//   TOKENS / TOKENS3 supply drop tokens (default 1, max 254)
//   <a trick id>     that one trick
//   anything else    (e.g. a code from a product box) unlocks every trick
//                    that could only be got with a code

using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using Tricks;
using UnityEngine;

namespace SpheroMiniOffline
{
    public static class OfflineCodes
    {
        public static string RedeemUrl(string code)
        {
            string json;
            try
            {
                json = Answer(code);
            }
            catch (Exception e)
            {
                Debug.LogError("[SpheroMini] offline code failed: " + e);
                json = Error("Something went wrong with that code.");
            }
            string path = Path.Combine(Application.persistentDataPath, "offline-redeem.json");
            File.WriteAllText(path, json);
            Debug.Log("[SpheroMini] offline code '" + code + "' -> " + json);
            return "file://" + path;
        }

        private static string Answer(string raw)
        {
            string typed = raw == null ? "" : raw.Trim();
            string code = typed.ToUpper().Replace(" ", "").Replace("-", "");
            if (code.Length == 0)
            {
                return Error("Type a code first.");
            }
            if (code == "ALLTRICKS")
            {
                return Ok("All tricks unlocked!", "allTricks", null);
            }
            int n;
            if (Amount(code, "CORES", 100, 9999, out n))
            {
                return Ok(n + " cores!", "cores", n.ToString());
            }
            if (Amount(code, "XP", 60, 9999, out n))
            {
                return Ok(n + " minutes of experience!", "xp", n.ToString());
            }
            if (Amount(code, "TOKENS", 1, 254, out n))
            {
                return Ok(n + (n == 1 ? " supply drop token!" : " supply drop tokens!"), "sdtoken", n.ToString());
            }

            List<Trick> tricks = AllTricks();
            foreach (Trick t in tricks)
            {
                if (t.Id != null && string.Equals(t.Id.Replace(" ", "").Replace("-", ""), code, StringComparison.OrdinalIgnoreCase))
                {
                    return Ok("Unlocked " + t.Name + "!", t.Id, null);
                }
            }

            // Any other code: the code-only tricks, as a product code would have given.
            List<string> names = new List<string>();
            int codeOnly = 0;
            foreach (Trick t in tricks)
            {
                if (!t.UnlockedByCodeRedemption)
                {
                    continue;
                }
                codeOnly++;
                if (!t.IsUnlocked)
                {
                    t.Gift();
                    names.Add(t.Name);
                }
            }
            if (names.Count > 0)
            {
                return Ok("Unlocked " + string.Join(", ", names.ToArray()) + "!", "", null);
            }
            if (codeOnly > 0)
            {
                return Error("You already have every code trick. Try ALLTRICKS, CORES500, XP120 or TOKENS3.");
            }
            return Error("Offline codes: ALLTRICKS, CORES500, XP120, TOKENS3.");
        }

        private static List<Trick> AllTricks()
        {
            SpheroApp app = UnityEngine.Object.FindObjectOfType<SpheroApp>();
            if (app == null || app.TrickManager == null)
            {
                return new List<Trick>();
            }
            return app.TrickManager.Tricks;
        }

        private static bool Amount(string code, string prefix, int dflt, int max, out int n)
        {
            n = 0;
            if (!code.StartsWith(prefix, StringComparison.Ordinal))
            {
                return false;
            }
            string rest = code.Substring(prefix.Length);
            if (rest.Length == 0)
            {
                n = dflt;
                return true;
            }
            foreach (char c in rest)
            {
                if (c < '0' || c > '9')
                {
                    return false;
                }
            }
            if (rest.Length > 6)
            {
                return false;
            }
            n = Math.Max(1, Math.Min(max, int.Parse(rest)));
            return true;
        }

        private static string Ok(string description, string typeCode, string quantity)
        {
            StringBuilder sb = new StringBuilder();
            sb.Append("{\"success\":\"1\",\"description\":\"").Append(Esc(description))
              .Append("\",\"type_code\":\"").Append(Esc(typeCode)).Append('"');
            if (quantity != null)
            {
                sb.Append(",\"quantity\":\"").Append(Esc(quantity)).Append('"');
            }
            return sb.Append('}').ToString();
        }

        private static string Error(string message)
        {
            return "{\"success\":\"0\",\"error\":\"" + Esc(message) + "\"}";
        }

        // The game's JSON reader has no escapes: a double quote would end the
        // text early, so swap any for a single quote.
        private static string Esc(string s)
        {
            return s.Replace('"', '\'');
        }
    }
}
