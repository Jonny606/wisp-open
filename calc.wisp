fn v(x){if contains(x,")"){let y=split(last(split(x,"("))?,")")[0]
v(replace(x,"({y})","{v(y)}"))}else{
sum(map(split(x,"+"),fn(p){fold(split(p,"*"),1,fn(a,b){a*parse_int(b)?})}))}}
for x in read_lines()?{print(v(replace(x,"-","+-1*")))}