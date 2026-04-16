#!/bin/bash

# Create ASM files for experiments exp1 to exp6

for i in {1..6}
do
    filename="exp${i}.asm"
    
    if [ -f "$filename" ]; then
        echo "$filename already exists"
    else
        touch "$filename"
        echo "; Experiment $i" > "$filename"
        echo "; Description: " >> "$filename"
        echo "; Author: " >> "$filename"
        echo "; Date: $(date +%Y-%m-%d)" >> "$filename"
        echo "" >> "$filename"
        echo "ORG 0000H" >> "$filename"
        echo "" >> "$filename"
        echo "MAIN:" >> "$filename"
        echo "    ; Write your code here" >> "$filename"
        echo "" >> "$filename"
        echo "END" >> "$filename"
        
        echo "Created $filename"
    fi
done