# Windows Auto-Mount VHD/VHDX

A comprehensive guide and script to automatically mount Virtual Hard Disks (VHD or VHDX) on Windows 10/11 startup without UAC (User Account Control) prompts, and prevent them from randomly unmounting during usage.

## 🚀 The Problem
Windows does not reconnect virtual drives (VHD/VHDX) after a reboot or shutdown. Furthermore, aggressive power-saving settings can sometimes disconnect the virtual drive after a period of inactivity.

## ⚙️ Solution 1: Auto-Mount on Startup

To mount the drive automatically in the background without annoying UAC pop-ups, we use **Windows Task Scheduler**:

1. Press `Win + R`, type `taskschd.msc`, and press **Enter** to open Task Scheduler.
2. On the right panel, click **Create Task...** (Not Basic Task).
3. **General Tab:** Name it `AutoMount VHD` and check the box **Run with highest privileges**.
4. **Triggers Tab:** Click **New**, and set "Begin the task" to **At log on**, then click OK.
5. **Actions Tab:** Click **New**. 
   * In Program/script, type: `powershell.exe`
   * In Add arguments, paste the following (make sure to change the path to your actual `.vhdx` file):
     `-WindowStyle Hidden -Command "Mount-DiskImage -ImagePath 'C:\Virtuele Datenträger\Umschulung.vhdx'"`
6. **Conditions Tab:** Uncheck **Start the task only if the computer is on AC power** (crucial for laptops).
7. Click **OK** to save. The drive will now mount silently every time you log in!

## 🔋 Solution 2: Prevent Drive from Unmounting (Power Fix)

If your virtual drive disconnects randomly while the PC is running, it's likely due to Windows turning off the hard disk to save power. To fix this:

1. Press `Win + R`, type `control`, and press **Enter** to open Control Panel.
2. Go to **Power Options** -> **Change plan settings** (next to your active plan).
3. Click **Change advanced power settings**.
4. Expand **Hard disk** -> **Turn off hard disk after**.
5. Change the time for both "On battery" and "Plugged in" to **0** (which means "Never").
6. Click **Apply** and **OK**.

## 📝 Included Script
The repository includes an `AutoMount.ps1` file for reference. You can run this script manually in PowerShell (as Administrator) if you prefer not to use Task Scheduler.
