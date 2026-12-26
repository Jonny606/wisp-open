var m={}
for c in lower(read_input()?){if c>="a" and c<="z"{m=update(m,c,0,fn(n){n+1})}}
for c in sort_by(sort(keys(m)),fn(c){-m[c]}){print(c,m[c])}
