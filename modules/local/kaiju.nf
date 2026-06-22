process KAIJU {

    conda "bioconda::kaiju=1.10.1"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/kaiju",
               mode: 'copy'

    cpus 20
    memory '32 GB'

    input:
    tuple val(sample_id),
          val(condition),
          path(read1),
          path(read2)

    path kaiju_db

    output:
    tuple val(sample_id),
          val(condition),
          path("${sample_id}_kaiju.out"),
          path("${sample_id}_kaiju_names.out"),
          path("${sample_id}_kaiju_species.table")

    script:
    """
    kaiju \
        -t ${kaiju_db}/nodes.dmp \
        -f ${kaiju_db}/refseq_nr/kaiju_db_refseq_nr.fmi \
        -i ${read1} \
        -j ${read2} \
        -o ${sample_id}_kaiju.out \
        -z ${task.cpus} \
        -v

    kaiju-addTaxonNames \
        -t ${kaiju_db}/nodes.dmp \
        -n ${kaiju_db}/names.dmp \
        -i ${sample_id}_kaiju.out \
        -o ${sample_id}_kaiju_names.out

    kaiju2table \
        -t ${kaiju_db}/nodes.dmp \
        -n ${kaiju_db}/names.dmp \
        -r species \
        -o ${sample_id}_kaiju_species.table \
        ${sample_id}_kaiju.out
    """
}