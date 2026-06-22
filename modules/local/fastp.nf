process FASTP {

    conda "bioconda::fastp=0.23.4"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/fastp",
               mode: 'copy'

    cpus 8
    memory '16 GB'

    input:
    tuple val(sample_id),
          val(condition),
          path(read1),
          path(read2)

    output:
    tuple val(sample_id),
          val(condition),
          path("${sample_id}_R1_trimmed.fastq.gz"),
          path("${sample_id}_R2_trimmed.fastq.gz")
         
    script:
    """
    fastp \
        --thread ${task.cpus} \
        --in1 ${read1} \
        --in2 ${read2} \
        --out1 ${sample_id}_R1_trimmed.fastq.gz \
        --out2 ${sample_id}_R2_trimmed.fastq.gz \
        --html ${sample_id}.fastp.html \
        --json ${sample_id}.fastp.json
    """
}