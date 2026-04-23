#!/bin/bash

for i in {7..10}
do
    filename="exp${i}.asm"
    
    if [ -f "$filename" ]; then
        echo "$filename already exists"
    else
        {
            echo "; Experiment $i"
            echo "; Description: "
            echo "; Author: "
            echo "; Date: $(date +%Y-%m-%d)"
            echo ""
            echo "ORG 0000H"
            echo ""
            echo "MAIN:"
            echo "    ; Write your code here"
            echo ""
            echo "END"
        } > "$filename"
        
        echo "Created $filename"
    fi
done