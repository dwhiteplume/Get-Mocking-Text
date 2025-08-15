#!/usr/bin/env -S pwsh -File

<#
.SYNOPSIS
Randomly alters the casing of alphabetic characters in a given string.

.DESCRIPTION
This script takes a string input and randomly converts each alphabetic character 
to either uppercase or lowercase. Non-letter characters are preserved as-is. 
The randomness is applied per character, making each execution potentially yield 
a different result. Useful for generating mock text or testing case-insensitive 
string handling.

Verbose output is included to indicate how each character was processed:
- True: converted to uppercase
- False: converted to lowercase
- 'not letter': character was non-alphabetic

.PARAMETER Text
The input string to be processed. Each character will be evaluated and randomly 
converted to upper or lower case if it's a letter.

.EXAMPLE
.\GetMockingText.ps1 -Text "Hello, World!" [-Verbose]

Output (example):
HeLLo, wORLd!

Verbose Output (example):
VERBOSE: False
VERBOSE: True
VERBOSE: True
VERBOSE: False
VERBOSE: 'not letter'
VERBOSE: False
VERBOSE: True
VERBOSE: True
VERBOSE: False
VERBOSE: 'not letter'
VERBOSE: 'not letter'

.LINK
https://github.com/dwhiteplume/Mocking-Text-Generator
#>


[CmdletBinding()]
param(
    [string]$Text
)

$Result = @()

$Text.ToCharArray() | ForEach-Object {
    if([char]::IsLetter($PSItem)){
        if((@($true,$false) | Get-Random)){
            $Result += $([char]([string]$PSItem).ToUpper())
            Write-Verbose $true
        } else {
            Write-Verbose $false
            $Result += $([char]([string]$PSItem).ToLower())
        }
    } else {
        $Result += $($PSItem)
        Write-Verbose 'not  letter'
    }
}

Write-Output $($Result -Join '')