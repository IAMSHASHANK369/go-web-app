FROM golang:1.22.5 as base
WORKDIR /app
# dependices of go are presnt in go. mod similar requirments.txt so following step written
COPY go.mod .   
# similar to python: pip install -r requirments.txt
RUN go mod download  
COPY . .
RUN go build -o main .

# final stage distroless image
FROM gcr.io/distroless/base
COPY --from=base /app/main .
COPY --from=base /app/static ./static
EXPOSE 8080
CMD ["./main"]