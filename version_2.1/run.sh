
p=3

for B_VAL in $(seq -f "%.1f" -0.1 -0.1 -4.7); do
    A_VAL=${B_VAL#-}
    echo "--------------------------------------------"
    echo "Setting A = $A_VAL and B = $B_VAL starting simulation..."

    cp "input.dts" input_tmp.dts
    sed -i '' "s/^1    1       1    1.*/1    1       1    $p  $A_VAL  $B_VAL/" input_tmp.dts

    echo "Running with:"
    ./DTS -in "input_tmp.dts" -nt 4 -top "top.top"

    TARGET_DIR="p$p/NumberOfDeclinations/output_B_$B_VAL/"
    mkdir -p "$TARGET_DIR"
    mv VTU_F/*.vtu "$TARGET_DIR"
    echo "Finished simulation for A = $A_VAL B = $B_VAL"
done

cp -i "input.dts" p$p/NumberOfDeclinations/input_N-epsilon.dts