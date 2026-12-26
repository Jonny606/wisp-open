let n=parse_int(read_line()?)?
var g=read_lines()?
let e=repeat(".",len(g[0])+2)
for _ in range(n){let p=[e]+map(g,fn(r){".{r}."})+[e]
g=map(range(len(g)),fn(r){join(map(range(len(e)-2),fn(c){let q=slice(p[r],c,c+3)+slice(p[r+1],c,c+3)+slice(p[r+2],c,c+3)
match len(split(q,"#")){4=>"#"
5=>q[4]
_=>"."}}),"")})
}
print(join(g,"\n"))