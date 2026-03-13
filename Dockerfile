FROM gcc:latest AS builder
WORKDIR /app
COPY . .

RUN g++ main.cpp codec.cpp new.cc old.cc shari.cc terminal.cc -o smeshariki -O2 -static 

FROM scratch
COPY --from=builder /app/smeshariki .
COPY --from=builder /app/images ./images

ENTRYPOINT ["./smeshariki"]