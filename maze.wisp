var s=chars(read_input()?)
let w=index_of(s,"\n")?+1
fn h(n,m,p){var t=0
for k,c in s{if any([k-1,k+1,k-w,k+w],fn(j){(get(s,j)catch e{0})==m}){if c=="E"{return n+1}
if c=="."{s=put(s,k,p)
t=1}}}
if t<1{"stuck"}else{h(n+1,p,m)}}
print(h(0,"S",1))