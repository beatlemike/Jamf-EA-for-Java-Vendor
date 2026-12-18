#!/bin/zsh --no-rcs

####################################################################################################
#
# Java Vendor EA
#
####################################################################################################
#
# Description
#
#   Reports the vendor of every Java JDK installed in /Library/Java/JavaVirtualMachines
#
####################################################################################################
#
# HISTORY
#
#   Version 1.0.0, 12.17.2026, Mike Fredette (@beatlemike)
#
####################################################################################################

####################################################################################################
#
# Do The Thing
#
####################################################################################################

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# Find JDK Vendors
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# Bucket for every vendor we find
vendors=()

# Check each JDK's Info.plist ((N) = skip quietly if there are no JDKs)
for info_plist in /Library/Java/JavaVirtualMachines/*/Contents/Info.plist(N); do

    # Grab the 2nd chunk of the bundle ID (net.temurin.21.jdk = temurin)
    bundle_vendor=$(/usr/bin/defaults read "$info_plist" CFBundleIdentifier 2>/dev/null | /usr/bin/awk -F. '{print $2}')

    # Turn it into a friendly vendor name
    case "$bundle_vendor" in
        adoptopenjdk) vendors+=("AdoptOpenJDK") ;;
        amazon)       vendors+=("Amazon") ;;
        apple)        vendors+=("Apple") ;;
        azul)         vendors+=("Azul") ;;
        bellsoft)     vendors+=("BellSoft") ;;
        ibm)          vendors+=("IBM") ;;
        java)         vendors+=("OpenJDK") ;;
        microsoft)    vendors+=("Microsoft") ;;
        openlogic)    vendors+=("OpenLogic") ;;
        oracle)       vendors+=("Oracle") ;;
        sap)          vendors+=("SAP") ;;
        temurin)      vendors+=("Eclipse") ;;
        *)            vendors+=("Unknown") ;;
    esac
done

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# Build Result
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# No JDKs, no vendors
if [[ ${#vendors[@]} -eq 0 ]]; then
    result="None"

# Sort the vendors and toss the duplicates, one per line
else
    result=$(printf '%s\n' "${vendors[@]}" | /usr/bin/sort -u)
fi

####################################################################################################
#
# Exit
#
####################################################################################################

echo "<result>${result}</result>"
