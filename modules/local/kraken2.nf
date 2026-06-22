#!/usr/bin/env nextflow

   
process KRAKEN2 {
    conda "bioconda::kraken2=2.17.1"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/kraken2", mode: 'copy'

    cpus 20
    memory '32 GB'

    input:
    tuple val(sample_id),
    val(condition),
    path(forward_read),
    path(reverse_read)

val(k2_db)
    
    output:
      tuple val(sample_id),
            val(condition),
          path("${sample_id}_classified_1.fastq"),
          path("${sample_id}_classified_2.fastq"),
          path("${sample_id}_unclassified_1.fastq"),
          path("${sample_id}_unclassified_2.fastq"),
          path("${sample_id}_report.txt"),
          path("${sample_id}_kraken2_out.txt")

    
    script:
    """
    kraken2 --db ${k2_db} \
    --paired ${forward_read} ${reverse_read} \
    --memory-mapping \
    --use-names --threads ${task.cpus} \
    --classified-out '${sample_id}_classified#.fastq' \
    --unclassified-out '${sample_id}_unclassified#.fastq' \
    --report ${sample_id}_report.txt  \
    --output ${sample_id}_kraken2_out.txt
    
    """
}