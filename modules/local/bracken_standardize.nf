process BRACKEN_STANDARDIZE {

    publishDir "${params.outdir}/summary/bracken",
               mode: 'copy'

    input:
    tuple val(sample_id),
          val(condition),
          path(bracken_report),
          path(bracken_output)

    output:
    tuple val(sample_id),
          val(condition),
          path("${sample_id}_bracken_species.csv")

    script:
    """
    {
        echo "Species,${sample_id}"
        awk 'BEGIN{FS="\\t"} NR>1 {print \$1","\$7}' \
            ${bracken_output}
    } > ${sample_id}_bracken_species.csv
    """
}