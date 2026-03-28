#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Avishi Verma

echo "Answer the following questions to generate your Open Source Manifesto."
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

DATE=$(date)
OUTPUT="manifesto_$(whoami).txt"

echo "Open Source Manifesto" > $OUTPUT
echo "Date: $DATE" >> $OUTPUT
echo "" >> $OUTPUT

echo "I believe that open source represents $FREEDOM." >> $OUTPUT
echo "Tools like $TOOL show how collaboration and transparency can create powerful technology." >> $OUTPUT
echo "In the future, I would like to build $BUILD and share it freely with the world." >> $OUTPUT
echo "Open knowledge allows communities to learn, innovate, and improve technology together." >> $OUTPUT

echo ""
echo "Manifesto saved to $OUTPUT"
echo ""
cat $OUTPUT
