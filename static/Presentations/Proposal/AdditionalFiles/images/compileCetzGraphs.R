system(
  'dir="/home/fsetti/Dropbox/Work/Github repos/Fabio-Setti/static/Presentations/Proposal/AdditionalFiles/images"
for file in "$dir"/*.typ; do
  [ -e "$file" ] || continue
  name=$(basename "$file" .typ)
  output="$dir/compiledGraphs/$name.png"
  
  rm -f "$output"
  typst compile --format png --ppi 300 "$file" "$output"
done '
)
