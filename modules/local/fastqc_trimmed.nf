process FASTQC {

conda "bioconda::fastqc=0.12.1"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/fastqc/trimmed",
           mode: 'copy'
    cpus 4

    input:
    tuple val(sample_id),
          val(condition),
          path(read1),
          path(read2)

    output:
    tuple val(sample_id),
          val(condition),
          path("*_fastqc.html"),
          path("*_fastqc.zip")

    script:
    """
    fastqc \
        --threads ${task.cpus} \
        ${read1} \
        ${read2}
    """
}
