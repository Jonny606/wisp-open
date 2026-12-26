let L=read_lines()?
for i in range(1,parse_int(L[0])?+1){var s=""
for x in L{if i%parse_int(x[0])?<1{s=s+slice(x,2)}}
print(if s>""{s}else{i})}