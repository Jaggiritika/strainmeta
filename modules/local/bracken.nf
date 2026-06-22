process BRACKEN {

    conda "bioconda::bracken=3.1"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/bracken",
               mode: 'copy'

    cpus 8

    input:
    tuple val(sample_id),
          val(condition),
          path(report_file)

    val(k2_db)

    output:
    tuple val(sample_id),
          val(condition),
          path("${sample_id}_bracken_report.txt"),
          path("${sample_id}_bracken_output.txt")

    script:
    """
    bracken \
        -d ${k2_db} \
        -i ${report_file} \
        -o ${sample_id}_bracken_output.txt \
        -w ${sample_id}_bracken_report.txt \
        -l S
    """
}