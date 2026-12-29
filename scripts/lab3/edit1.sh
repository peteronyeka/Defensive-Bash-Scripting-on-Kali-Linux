#!/bin/bash
# Lab 3: editing text with sed
# Note: sed '/root/,+3d' deletes a block at EVERY line containing "root"
# (including nm-openvpn, whose path contains "chroot"). Use '/^root/,+3d'
# to target only the real root line. Uncomment the diff line to check the result.

text="this is a sample text string for demonstration purposes only"
echo $text \(original text\)
echo $text>demotext
sed 's/sample/demo/' <demotext
echo "/home/kali/pp" | sed 's/.*\///'
echo $text | sed 's/\(only\)/just \1 for this lab/'
cp /etc/passwd .
cat passwd | sed '/root/,+3d' >passwd2; cat passwd2
echo ---------
#diff passwd passwd2
