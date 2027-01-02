
cat boats.html | tr ' ' '\n'  | grep data-link | awk -F'"' '{print $2}' 
