Listens on 8080. Prints the Remote Addr in plain text. Use X-Forwarded-For if found.


```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: whatismyip
spec:
  replicas: 1
  selector:
    matchLabels:
      app: whatismyip
  template:
    metadata:
      labels:
        app: whatismyip
    spec:
      containers:
        - name: whatismyip
          image: ghcr.io/tgckpg/whatismyip:1.0.0
          ports:
            - containerPort: 8080
          resources:
            requests:
              cpu: 1m
              memory: 4Mi
            limits:
              cpu: 50m
              memory: 16Mi
---
apiVersion: v1
kind: Service
metadata:
  name: whatismyip
spec:
  selector:
    app: whatismyip
  ports:
    - name: http
      port: 80
      targetPort: 8080
```

MIT License

(Just do whatever you want. I don't think I can even license 10 lines of code)
