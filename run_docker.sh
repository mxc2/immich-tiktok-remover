#!/bin/bash

# python_params.py treats these as presence-only flags: each activates just
# by being on the command line, so only pass it when its env var is True
flag_if_true() {
    if [ "${1,,}" = "true" ]; then
        echo "$2"
    fi
}

while true
do 
    python3 immich_tiktok_remover.py \
        $(flag_if_true "${OUTPUT_ALL}" --output-all) \
        $(flag_if_true "${ARCHIVE}" --archive) \
        $(flag_if_true "${SEARCH_ARCHIVED}" --search-archived) \
        --file-types ${FILE_TYPES} \
        --file-name-length ${FILE_NAME_LENGTH} \
        $(flag_if_true "${FILE_NAME_IS_NOT_ALUMN}" --file-name-is-not-alumn) \
        --file-created-after ${FILE_CREATED_AFTER} \
        --text-to-check ${TEXT_TO_CHECK} \
        $(flag_if_true "${AVOID_IMAGE_RECOGNITION}" --avoid-image-recognition)
    sleep $RESTART_TIMEOUT
done
