process QC_SUMMARY {

    publishDir "${params.outdir}/qc",
               mode: 'copy'

    input:
    path fastp_jsons
    path host_stats
    path kraken_reports
    path metaphlan_profiles

    output:
    path "strainmeta_qc_summary.tsv"

    script:
    """
    python ${projectDir}/scripts/qc_summary.py
    """
}