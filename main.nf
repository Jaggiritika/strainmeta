nextflow.enable.dsl=2

include { FASTQC as FASTQC_RAW } from './modules/local/fastqc_raw'
include { FASTQC as FASTQC_TRIMMED } from './modules/local/fastqc_trimmed'
include { FASTP } from './modules/local/fastp'
include { HOST_REMOVAL } from './modules/local/host_removal'
include { KRAKEN2 } from './modules/local/kraken2'
include { BRACKEN } from './modules/local/bracken'
include { METAPHLAN } from './modules/local/metaphlan'
include { KAIJU } from './modules/local/kaiju'
include { BRACKEN_STANDARDIZE } from './modules/local/bracken_standardize'


workflow {

    metadata_ch = Channel
        .fromPath(params.input)
        .splitCsv(header: true)

    paired_reads_ch = metadata_ch.map { row ->

        tuple(
            row.sample,
            row.condition,
            file(row.r1),
            file(row.r2)
        )
    }

FASTQC_RAW(paired_reads_ch)

trimmed_reads_ch = FASTP(paired_reads_ch)

FASTQC_TRIMMED(trimmed_reads_ch)

host_removed_ch = HOST_REMOVAL(trimmed_reads_ch)

// trimmed_reads_ch will be used in further tools

// kraken and bracken chain
kraken2_out = KRAKEN2(
    host_removed_ch,
    Channel.value(params.kraken2_db))

bracken_input_ch = kraken2_out.map {

    sample_id,
    condition,
    classified1,
    classified2,
    unclassified1,
    unclassified2,
    report_file,
    kraken_output ->

    tuple(
        sample_id,
        condition,
        report_file
    )
}

bracken_out = BRACKEN(
    bracken_input_ch,
    Channel.value(params.kraken2_db)
)

bracken_std = BRACKEN_STANDARDIZE(bracken_out)


// metaphlan chain 
metaphlan_out = METAPHLAN(
    host_removed_ch,
    Channel.value(params.metaphlan_db)
)

/* QC_SUMMARY(
    fastp_json_ch,
    host_stats_ch,
    kraken_report_ch,
    metaphlan_profile_ch
)
*/ 

// kaiju
kaiju_input_ch = kraken2_out.map {

    sample_id,
    condition,
    classified1,
    classified2,
    unclassified1,
    unclassified2,
    report_file,
    kraken_out ->

    tuple(
        sample_id,
        condition,
        unclassified1,
        unclassified2
    )
}
kaiju_out = KAIJU(
    kaiju_input_ch,
    file(params.kaiju_db)
)
} 