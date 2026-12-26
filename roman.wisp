let M={M:1000,CM:900,D:500,CD:400,C:100,XC:90,L:50,XL:40,X:10,IX:9,V:5,IV:4,I:1}
var n=0
for s in read_lines()?{var p=0
for c in s{let v=M[c]
n=n+v-if p<v{2*p}else{0}
p=v}}
for k,v in M{write(repeat(k,n/v))
n=n%v}