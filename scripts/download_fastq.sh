#!/bin/bash
# set error handling
set -euo pipefail

# change to the directory that this script is saved in
cd "$(dirname "${BASH_SOURCE[0]}")"

# make a directory to hold fastq files
mkdir -p ../data/raw/fastq/SRP255885

#Define variables
study_id="SRP255885"
fastq_r1="subset-SRR11518889_1.fastq.gz"
fastq_r2="subset-SRR11518889_2.fastq.gz"
fastq_url="https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset/"
data_dir="../data/raw/fastq/${study_id}"



#Print an indicator
echo "Downloading $fastq_r1 fastq files from $study_id"
#download the R1 fastq files from SRP255885
curl -O ${fastq_url}${fastq_r1}
#count how many lines are in the file
echo "Counting lines in the downloaded R1 fastq file"
gunzip -c ${fastq_r1} | wc -l
#move to where we keep the fastq files
mv ${fastq_r1} ${data_dir}

#Print an indicator
echo "Downloading $fastq_r2 fastq files from $study_id"
#download the R2 fastq files from SRP255885
curl -O ${fastq_url}${fastq_r2}
#count how many lines are in the file
echo "Counting lines in the downloaded R2 fastq file"
gunzip -c ${fastq_r2} | wc -l

#move to where we keep the fastq files
mv ${fastq_r2} ${data_dir}
