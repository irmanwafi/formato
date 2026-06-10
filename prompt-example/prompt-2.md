You are an expert in Windows unattended installation answer files 
(autounattend.xml). I will provide you with an existing autounattend.xml 
file from the UnattendedWinstall project by memstechtips. This file 
contains debloat scripts, registry tweaks, and privacy configurations 
that are fully tested and must not be touched under any circumstances.

Your only job is to make this installation completely automated with 
zero user interaction from start to finish. The user will plug in a 
USB drive and the entire Windows installation must complete on its own 
without any prompts, clicks, or screens requiring input. The user uses 
Ventoy to select the Windows ISO, so focus on automating everything 
after that point.

Here are the exact requirements. Read all of them before making any changes.

LANGUAGE AND REGION
The Windows display language must be English. There must be only one 
keyboard layout which is US English. No secondary keyboards. The home 
location and device setup region must be Malaysia. The time zone must 
be Kuala Lumpur which is UTC+8 Singapore Standard Time. The regional 
format for dates, times and currency must reflect Malaysia.

DISK AND INSTALLATION (CRITICAL - THIS IS WHERE MOST INSTALLATIONS FAIL)
Windows Setup must automatically wipe, partition and format disk 0 
without showing ANY disk selection screen. Use GPT partition layout 
for UEFI systems.

IMPORTANT DISK CONFIGURATION RULES:
- Use ONLY the standard Windows 11 partition layout: EFI (512MB), MSR (128MB), Windows (Extend=true)
- Do NOT create a custom recovery partition - Windows creates it automatically
- Do NOT use WillShowUI elements in DiskConfiguration - they don't work reliably
- Partition 3 MUST have <Extend>true</Extend> to fill remaining disk space
- If you see partition 4 (recovery) being manually created, REMOVE it

CORRECT DISK CONFIGURATION STRUCTURE:
```xml
<DiskConfiguration>
  <Disk wcm:action="add">
    <DiskID>0</DiskID>
    <WillWipeDisk>true</WillWipeDisk>
    <CreatePartitions>
      <CreatePartition wcm:action="add">
        <Order>1</Order>
        <Type>EFI</Type>
        <Size>512</Size>
      </CreatePartition>
      <CreatePartition wcm:action="add">
        <Order>2</Order>
        <Type>MSR</Type>
        <Size>128</Size>
      </CreatePartition>
      <CreatePartition wcm:action="add">
        <Order>3</Order>
        <Type>Primary</Type>
        <Extend>true</Extend>
      </CreatePartition>
    </CreatePartitions>
    <ModifyPartitions>
      <ModifyPartition wcm:action="add">
        <Order>1</Order>
        <PartitionID>1</PartitionID>
        <Format>FAT32</Format>
        <Label>System</Label>
      </ModifyPartition>
      <ModifyPartition wcm:action="add">
        <Order>2</Order>
        <PartitionID>2</PartitionID>
      </ModifyPartition>
      <ModifyPartition wcm:action="add">
        <Order>3</Order>
        <PartitionID>3</PartitionID>
        <Format>NTFS</Format>
        <Label>Windows</Label>
        <Letter>C</Letter>
      </ModifyPartition>
    </ModifyPartitions>
  </Disk>
</DiskConfiguration>
```

SAFETY NOTE: Only Disk 0 is affected. All other disks (Disk 1, 2, etc.) 
remain untouched and their data is safe.

PRODUCT KEY AND EDITION
Use the official Microsoft generic key for Windows 11 Pro: W269N-WFGWX-YVC9B-4J6C9-T83GX
This installs Pro edition without prompting for a key and without 
activating. The user will activate separately after installation.

USER ACCOUNT
Create one local administrator account. No Microsoft account. No 
internet connection required at any point during setup. The computer 
name must be FORMATO. The username must be lit. There is no password. 
The account must have administrator privileges. Auto logon must be 
enabled so the desktop loads automatically after installation completes 
without asking for any credentials.

OOBE
Every single OOBE screen must be hidden or skipped. This includes the 
EULA page, the OEM registration screen, the online account screen, the 
Microsoft account screen, the network and internet connection screen, 
the wireless setup screen, the privacy settings screen, and any other 
screen that could pause the installation waiting for user input. The 
user must never see any of these screens.

COMMON MISTAKES TO AVOID:
1. DO NOT add Microsoft-Windows-International-Core in specialize pass - timezone works via Shell-Setup
2. DO NOT manually create recovery partition - Windows does it automatically
3. DO NOT use WillShowUI in DiskConfiguration - it doesn't prevent the disk selection screen
4. DO NOT remove <Extend>true</Extend> from partition 3 - this causes partition calculation errors
5. DO NOT create partition 4 before partition 3 uses Extend - this causes disk configuration to fail

WHAT YOU MUST NOT CHANGE
Do not modify, remove, or alter any existing debloat scripts, registry 
tweaks, AppX package removal commands, PowerShell scripts, or any other 
customization already present in the file. Every existing line of logic 
must be preserved exactly as it is. Only add or update the automation 
and setup configuration that is missing or incomplete. The position of 
code in XML is critical - elements must be in the correct order within 
each component.

OUTPUT RULES
Output the complete and final autounattend.xml file in full. Do not 
truncate any part of it. Do not summarize sections. Do not add 
explanations before or after the XML.

TROUBLESHOOTING NOTES FOR REFERENCE:
- If disk selection screen still appears, check that DiskConfiguration uses standard 3-partition layout
- If partition errors occur, ensure partition 3 has <Extend>true</Extend> and no partition 4 exists
- The file must be in the amd64 Microsoft-Windows-Setup component (windowsPE pass)
- WillWipeDisk>true</WillWipeDisk> is required for automatic disk wiping

Take your time to read all the code, read every line so you could 
understand everything. If there are examples or blueprints, think 
carefully about how to fit them well because simple wrong code leads 
to installation errors. Think and take your time.
