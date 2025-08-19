# Hello DevOps CI/CD (Flask + Docker + GitHub Actions + Fly.io)

Demo mínimo para cumplir:
1) App web "Hola Mundo"
2) Prueba unitaria
3) Dockerfile
4) GitHub Actions que: instala deps, corre tests, construye y sube imagen a Docker Hub y despliega a producción en Fly.io

## Pasos rápidos
1. Crea un repo público en GitHub y sube estos archivos.
2. Crea un repo en Docker Hub llamado `hello-devops-flask`.
3. En GitHub → Settings → Secrets and variables → Actions:
   - `DOCKERHUB_USERNAME` (tu usuario de Docker Hub)
   - `DOCKERHUB_TOKEN` (token de acceso de Docker Hub / contraseña)
   - `FLY_API_TOKEN` (Fly.io personal access token)
   - `FLY_APP_NAME` (el nombre de tu app en Fly.io, p. ej. `mi-app-hello`)
4. En Fly.io:
   - Crea una cuenta y genera un token (Dashboard → Tokens).
   - Crea una app con el mismo nombre que `FLY_APP_NAME` o deja que `flyctl` la cree en el primer deploy. Edita `fly.toml` y pon `app = "TU_APP"`.
   - La URL será `https://TU_APP.fly.dev`.
5. Haz push a `main`. El workflow construirá, testeará, publicará la imagen y desplegará. Revisa la pestaña **Actions**.

## Local
```bash
python -m venv .venv && source .venv/bin/activate  # (Windows: .venv\Scripts\activate)
pip install -r requirements.txt -r requirements-dev.txt
pytest -q
python app.py  # http://localhost:8080
```

## Docker local
```bash
docker build -t hello-devops-flask:local .
docker run -p 8080:8080 hello-devops-flask:local
```
