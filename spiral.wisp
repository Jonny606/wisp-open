let n=parse_int(read_line()?)?
fn F(w,h,x,y){if y>0{w+F(h-1,w,y,w-x)}else{x}}
for i in range(n*n){write(pad_left("{F(n,n,i%n+1,i/n)}",(n+8)/6)+" \n"[(i%n+1)/n])}