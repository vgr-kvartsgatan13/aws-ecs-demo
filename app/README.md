# Spring Boot + Angular (Java 17)

Ett enkelt demo där Angular byggs via Maven och de byggda filerna serveras av Spring Boot.

## Körning (lokalt)

1. Bygg och paketera:
   ```bash
   mvn -v  # ska visa Java 17
   mvn clean package
   ```

   Maven:
   - Installerar Node & NPM lokalt
   - Kör `npm ci` i `frontend/`
   - Kör `ng build`
   - Kopierar `frontend/dist/frontend/**` till `target/classes/static/`

2. Starta backend (som också serverar frontend):
   ```bash
   mvn spring-boot:run
   ```

3. Öppna i webbläsaren: http://localhost:8080

## Utvecklingsläge (separat Angular dev-server, valfritt)
I en separat terminal:
```bash
cd frontend
npm ci
npm start  # http://localhost:4200 (proxyar /api till 8080)
```

## Struktur
- `src/main/java/...` Spring Boot app + controller (`/api/greeting-base`)
- `frontend/` Angular 17 app som compilas till `dist/frontend`
