#!/bin/bash
INPUT_VCF="data/raw/sample.vcf"
OUTPUT_DIR="data/processed"
echo "=========================================="
echo "NGS Quality Control Pipeline"
echo "=========================================="
BEFORE=$(grep -v "^#" $INPUT_VCF | wc -l)
echo "Total variants before filtering: $BEFORE"
grep "^#" $INPUT_VCF > $OUTPUT_DIR/filtered.vcf
grep -v "^#" $INPUT_VCF | awk '$6 >= 30' >> $OUTPUT_DIR/filtered.vcf
AFTER=$(grep -v "^#" $OUTPUT_DIR/filtered.vcf | wc -l)
echo "Variants after filtering: $AFTER"
echo "=========================================="
