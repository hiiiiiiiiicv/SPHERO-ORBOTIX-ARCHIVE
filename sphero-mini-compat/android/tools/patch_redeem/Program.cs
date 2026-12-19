// Points CodeRedemptionManager.GenerateCodeURL at SpheroMiniOffline.OfflineCodes.RedeemUrl.
// Usage: patch_redeem <Managed dir> <SpheroMiniOffline.dll> <backup of original Assembly-CSharp.dll>
// Rewrites Assembly-CSharp.dll in place, always starting from the backup (made
// on the first run; keep it OUTSIDE the Managed dir so it isn't packed into
// the APK), and fixes the helper's runtime version so the game's old Mono loads it.
using System;
using System.IO;
using System.Linq;
using Mono.Cecil;
using Mono.Cecil.Cil;

static class Program
{
    static int Main(string[] args)
    {
        string managed = args[0];
        string helperPath = args[1];
        string asmPath = Path.Combine(managed, "Assembly-CSharp.dll");
        string orig = args[2];
        if (!File.Exists(orig)) File.Copy(asmPath, orig);

        var resolver = new DefaultAssemblyResolver();
        resolver.AddSearchDirectory(managed);
        var rp = new ReaderParameters { AssemblyResolver = resolver };

        // 1. Helper: match the game's runtime version and copy it in.
        string helperOut = Path.Combine(managed, "SpheroMiniOffline.dll");
        using (var helper = AssemblyDefinition.ReadAssembly(helperPath, rp))
        {
            var corlib = ModuleDefinition.ReadModule(Path.Combine(managed, "mscorlib.dll"));
            helper.MainModule.RuntimeVersion = corlib.RuntimeVersion;
            Console.WriteLine("helper runtime version -> " + corlib.RuntimeVersion);
            helper.Write(helperOut + ".tmp");
        }
        File.Copy(helperOut + ".tmp", helperOut, true);
        File.Delete(helperOut + ".tmp");

        // 2. Game: always patch from the original.
        using (var asm = AssemblyDefinition.ReadAssembly(orig, rp))
        using (var helper = AssemblyDefinition.ReadAssembly(helperOut, rp))
        {
            var mgr = asm.MainModule.Types.Single(t => t.Name == "CodeRedemptionManager");
            var gen = mgr.Methods.Single(m => m.Name == "GenerateCodeURL");
            var target = helper.MainModule.Types.Single(t => t.FullName == "SpheroMiniOffline.OfflineCodes")
                .Methods.Single(m => m.Name == "RedeemUrl");
            var imported = asm.MainModule.ImportReference(target);

            var body = gen.Body;
            body.Instructions.Clear();
            body.Variables.Clear();
            body.ExceptionHandlers.Clear();
            var il = body.GetILProcessor();
            il.Append(il.Create(OpCodes.Ldarg_1));          // code
            il.Append(il.Create(OpCodes.Call, imported));   // OfflineCodes.RedeemUrl(code)
            il.Append(il.Create(OpCodes.Ret));
            body.InitLocals = false;
            asm.Write(asmPath + ".tmp");
            Console.WriteLine("patched " + gen.FullName);
        }
        File.Copy(asmPath + ".tmp", asmPath, true);
        File.Delete(asmPath + ".tmp");
        return 0;
    }
}
