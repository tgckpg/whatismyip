FROM golang:1.26-alpine AS build

WORKDIR /app

COPY [ "go.mod", "./" ]
COPY main.go ./

RUN GOOS=${TARGETOS} GOARCH=${TARGETARCH} CGO_ENABLED=0 go build -ldflags="-w -s" -o /a

FROM scratch

COPY --from=build /a ./
WORKDIR /
CMD [ "/a" ]
