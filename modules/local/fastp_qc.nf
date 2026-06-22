process FASTP_QC {

    input:
    tuple val(sample_id),
          val(condition),
          path(json)

    output:
    path("${sample_id}_fastp_qc.tsv")

    script:
    """
    python ${projectDir}/bin/fastp_qc.py \
        ${json} \
        ${sample_id}_fastp_qc.tsv
    """
}