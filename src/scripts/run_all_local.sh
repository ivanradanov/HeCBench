#!/usr/bin/env sh

export LCWS="/home/$USER/LCWS/"
mkdir -p "$LCWS"

set -e
set -x

CURDATE=$(date +"%Y-%m-%dT%H:%M:%S%z")

#FACTORS="1 2 3 4 5 6 7 8 9 10"
DISTRIBUTE_FACTORS="1 2 4 8"
FOR_FACTORS="1 2 4 8"
DYN_CONV="0 1"

DISTRIBUTE_FACTORS="1"
FOR_FACTORS="1"
DYN_CONV="0"

for d in $DISTRIBUTE_FACTORS; do
for f in $FOR_FACTORS; do
for dc in $DYN_CONV; do
    JOB_NAME="$d-$f-$dc"
    OMP_PROFILE_DIR="$LCWS/results/HeCBench/$CURDATE/omp-profile-$JOB_NAME-dir"
    mkdir -p "$OMP_PROFILE_DIR"
    JOB_LOG_DIR="$LCWS/results/jobs/$CURDATE/"
    mkdir -p "$JOB_LOG_DIR"
    JOB_LOG="$JOB_LOG_DIR/job-$JOB_NAME.out"
    ./local_job.sh "$OMP_PROFILE_DIR" "$d" "$f" "$dc" &> "$JOB_LOG"
done
done
done
