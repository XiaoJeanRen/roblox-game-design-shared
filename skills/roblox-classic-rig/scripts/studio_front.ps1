# Brings the Roblox Studio window to the foreground and wakes the display (screen captures time out or come back
# black when Studio is minimized, behind another window, or the display is asleep). Prints foreground=True when it worked.
Add-Type @'
using System; using System.Runtime.InteropServices;
public class StudioFront {
	[DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int n);
	[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
	[DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
	[DllImport("user32.dll")] public static extern bool IsIconic(IntPtr h);
	[DllImport("user32.dll")] public static extern void keybd_event(byte k, byte s, uint f, UIntPtr e);
	[DllImport("user32.dll")] public static extern void mouse_event(uint f, int dx, int dy, uint d, UIntPtr e);
}
'@
# A sleeping display also stops Studio from drawing frames ("no frame in N s"): a 1-pixel mouse move wakes it.
[StudioFront]::mouse_event(1, 1, 0, 0, [UIntPtr]::Zero); [StudioFront]::mouse_event(1, -1, 0, 0, [UIntPtr]::Zero)
$p = Get-Process RobloxStudioBeta -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1
if (-not $p) { "no Studio window"; exit 1 }
$h = $p.MainWindowHandle
if ([StudioFront]::GetForegroundWindow() -ne $h) {
	if ([StudioFront]::IsIconic($h)) { [StudioFront]::ShowWindow($h, 9) | Out-Null }
	# Windows only lets a background process take the foreground right after input: tap Alt first.
	[StudioFront]::keybd_event(0x12, 0, 0, [UIntPtr]::Zero)
	[StudioFront]::SetForegroundWindow($h) | Out-Null
	[StudioFront]::keybd_event(0x12, 0, 2, [UIntPtr]::Zero)
	Start-Sleep -Milliseconds 700
}
"foreground=" + ([StudioFront]::GetForegroundWindow() -eq $h)
