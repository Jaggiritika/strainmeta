process METAPHLAN {

    conda "bioconda::metaphlan=4.2.4"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/metaphlan",
               mode: 'copy'

    cpus 20
    memory '32 GB'

    input:
    tuple val(sample_id),
          val(condition),
          path(forward_read),
          path(reverse_read)

    val(mpa_db)

    output:
    tuple val(sample_id),
          val(condition),
          path("${sample_id}_metaphlan.txt")
       

    script:
    """
    metaphlan \
        ${forward_read},${reverse_read} \
        --input_type fastq \
        --db_dir ${mpa_db} \
        -x mpa_vJan25_CHOCOPhlAnSGB_202503 \
        --tax_lev s \
        --mapout ${sample_id}.map \
        --nproc ${task.cpus} \
        -o ${sample_id}_metaphlan.txt
    """
}