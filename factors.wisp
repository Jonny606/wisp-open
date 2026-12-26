for x in read_lines()?{var n=parse_int(x)?
var s=""
for p in range(2,n+1){var k=0
while n%p<1{n=n/p
k=k+1}
if k>0{s=s+" * {p}"}
if k>1{s=s+"^{k}"}
}
print(x,"=",slice(s,3))}