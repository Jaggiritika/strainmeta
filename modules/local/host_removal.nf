process HOST_REMOVAL {

    conda "bioconda::bowtie2=2.5.4"

    tag "${sample_id}_${condition}"

    publishDir "${params.outdir}/host_removal",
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
          path("${sample_id}_R1_host_removed.fastq.gz"),
          path("${sample_id}_R2_host_removed.fastq.gz")
          

    script:
    """
    bowtie2 \
        -x ${params.host_index} \
        -1 ${read1} \
        -2 ${read2} \
        --threads ${task.cpus} \
        --very-sensitive \
        --un-conc-gz ${sample_id}_host_removed.fastq.gz \
        -S ${sample_id}.sam
       
    mv ${sample_id}_host_removed.fastq.1.gz \
       ${sample_id}_R1_host_removed.fastq.gz

    mv ${sample_id}_host_removed.fastq.2.gz \
       ${sample_id}_R2_host_removed.fastq.gz
    """
}
