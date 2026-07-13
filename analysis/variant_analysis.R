#!/usr/bin/env Rscript
vcf_file <- "data/processed/filtered.vcf"
lines <- readLines(vcf_file)
data_lines <- lines[!grepl("^#", lines)]
variants <- data.frame()
for (line in data_lines) {
    fields <- strsplit(line, "\t")[[1]]
    variants <- rbind(variants, data.frame(
        CHROM = fields[1],
        POS = as.numeric(fields[2]),
        REF = fields[4],
        ALT = fields[5],
        QUAL = as.numeric(fields[6])
    ))
}
cat("\n=== VARIANT ANALYSIS ===\n")
cat("Total variants:", nrow(variants), "\n")
cat("Mean quality:", round(mean(variants$QUAL), 2), "\n")
png("results/figures/quality_distribution.png", width = 800, height = 600)
hist(variants$QUAL, main = "Quality Distribution", xlab = "Quality Score", col = "steelblue")
dev.off()
write.csv(variants, "results/tables/variants_summary.csv", row.names = FALSE)
cat("Done!\n\n")
