var s=read_line()?
for _ in range(parse_int(read_line()?)?){print(s)
var o=""
var k=-1
for i,c in slice(s,1)+" "{if c!=s[i]{o=o+"{i-k}"+s[i]
k=i}}
s=o}