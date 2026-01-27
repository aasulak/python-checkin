#!/bin/bash
# wrapper script

# make sure logs folder exists
if [ ! -d "logs" ]; then
  mkdir logs
fi

# write to warnings file
echo "$(date) - script run by $(whoami)" >> ./logs/warnings

# run system_check.sh and measure time
echo "Running system_check.sh..."
start=$(date +%s)

bash ./system_check.sh

end=$(date +%s)
runtime=$((end - start))
echo "Finished in $runtime seconds."

