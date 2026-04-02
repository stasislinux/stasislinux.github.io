#!/bin/bash
readme=$(<../stasis/README.txt)
sed -i '/<div class="readme-frame"><pre>/,/<\/pre><\/div>/{
  /<div class="readme-frame"><pre>/!{/<\/pre><\/div>/!d}
  /<div class="readme-frame"><pre>/{
    r /dev/stdin
  }
}' index.html <<< "$readme"
