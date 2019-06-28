#! /bin/bash

dropQuotes() { { local str ; read str ; }
  temp="${str%\"}"
  temp="${temp#\"}"
  echo "$temp"
}

read input
echo $input | dropQuotes
