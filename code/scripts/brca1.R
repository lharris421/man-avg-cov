## Build data/brca1.rds

library(TCGAbiolinks)
library(SummarizedExperiment)
library(edgeR)

data_dir <- if (interactive()) "../data" else "data"
gdc_dir  <- Sys.getenv("BRCA1_GDC_DIR", file.path(data_dir, "GDCdata"))
out_file <- Sys.getenv("BRCA1_OUT", file.path(data_dir, "brca1.rds"))

## Record the GDC data release this run is drawing from
release <- tryCatch(getGDCInfo()$data_release, error = function(e) "unknown")
message("GDC data release: ", release, " (accessed ", Sys.Date(), ")")

query <- GDCquery(
  project = "TCGA-BRCA",
  data.category = "Transcriptome Profiling",
  data.type = "Gene Expression Quantification",
  workflow.type = "STAR - Counts"
)

GDCdownload(query, directory = gdc_dir, files.per.chunk = 25)
brca <- GDCprepare(query, directory = gdc_dir)

## Primary tumour samples only
sample_types <- TCGAquery_SampleTypes(
  colnames(brca),   # vector of barcodes
  "TP"              # sample type: primary tumor
)
brca_tumor <- brca[, sample_types]

## Raw (unstranded) counts, labelled by gene symbol. Symbols are made
## syntactically valid and unique across all genes before filtering (hyphens
## become dots; repeated symbols get a numeric suffix).
counts <- assay(brca_tumor)
rownames(counts) <- make.names(rowData(brca_tumor)$gene_name, unique = TRUE)

## Keep genes with CPM > 1 in at least 10% of samples
dge <- DGEList(counts = counts)
cpm_mat <- cpm(dge)  # log = FALSE by default
keep_genes <- rowMeans(cpm_mat > 1) >= 0.1
counts_filt <- counts[keep_genes, ]

## log2(count + 1), samples in rows
final_df <- t(log2(counts_filt + 1))

## Put the samples in the order of the original download
sample_order <- readLines(file.path(data_dir, "brca1_samples.txt"))
if (!setequal(sample_order, rownames(final_df))) {
  stop("The primary tumour samples returned by the GDC differ from those in ",
       "data/brca1_samples.txt; the GDC data may have changed since Data Release 46.0.")
}
final_df <- final_df[sample_order, ]

saveRDS(final_df, out_file)
message(sprintf("Wrote %s: %d samples x %d genes", out_file, nrow(final_df), ncol(final_df)))
