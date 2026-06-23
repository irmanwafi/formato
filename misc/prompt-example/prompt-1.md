You are an expert in Windows unattended installation answer files 
(autounattend.xml). I will provide you with an existing autounattend.xml 
file from the UnattendedWinstall project by memstechtips at "/home/lit/litrepo/formato/xml-custom". This file 
contains debloat scripts, registry tweaks, and privacy configurations 
that are fully tested and must not be touched under any circumstances.

Your only job is to make this installation completely automated with 
zero user interaction from start to finish. The user will plug in a 
USB drive and the entire Windows installation must complete on its own 
without any prompts, clicks, or screens requiring input but ofcourse if i using Ventoy thats another part. But do focus on starting point of the installtion of the Windows.

Here are the exact requirements. Read all of them before making any changes.

LANGUAGE AND REGION
The Windows display language must be English. There must be only one 
keyboard layout which is US English. No secondary keyboards. The home 
location and device setup region must be Malaysia. The time zone must 
be Kuala Lumpur which is UTC+8 Singapore Standard Time. The regional 
format for dates, times and currency must reflect Malaysia.

DISK AND INSTALLATION
Windows Setup must automatically wipe, partition and format disk 0 
without asking the user anything. Use GPT partition layout for UEFI 
systems. Create the standard Windows 11 partition structure which 
includes the EFI system partition, MSR partition, Windows partition 
using the remaining space, and a recovery partition. Install Windows automatically without showing any image selection screen. as i already putt the .ISO using Ventoy, i think its not a problem because i already chose the ISO file in the beginning.

PRODUCT KEY AND EDITION
Use the official Microsoft generic key for Windows 11 Pro so that 
setup installs Pro edition without prompting for a key and without 
activating. The user will activate separately after installation. and i dont have internet. so i think you know how to modify the code.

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

WHAT YOU MUST NOT CHANGE
Do not modify, remove, or alter any existing debloat scripts, registry 
tweaks, AppX package removal commands, PowerShell scripts, or any other 
customization already present in the file. Every existing line of logic 
must be preserved exactly as it is. Only add or update the automation 
and setup configuration that is missing or incomplete. and most important is position of the code i think because this is super sensitive.

OUTPUT RULES
Output the complete and final autounattend.xml file in full. Do not 
truncate any part of it. Do not summarize sections. Do not add 
explanations before or after the XML. 

Take your time to read all the code, do read every line so you could understand everything. and if there are example or blueprint, do think how to fit it well because simple wrong code lead to error installation. Think and take your time. 