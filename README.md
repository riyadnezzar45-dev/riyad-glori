# GLORY 2 — Railway deployment

## Project layout
Keep `Dockerfile`, `requirements.txt`, `app.py`, all `*_pb2.py` modules, and the other project files together in the repository root. Do not upload only `app.py` or put the project files one directory deeper.

## Railway
This project is configured to use the root `Dockerfile` (`railway.json`). The Docker build copies the complete project first, installs `requirements.txt`, and checks all generated Protobuf imports before starting the app.

Start command: `python app.py`

## Important GitHub update
After extracting this ZIP, replace the repository contents with these files and commit/push the complete updated project. In GitHub, confirm that `requirements.txt`, `Dockerfile`, `app.py`, and `thunderFF_pb2.py` are visible at the repository root. Then trigger a new Railway deployment from that newest commit. A ZIP on your phone does not update the GitHub branch automatically.

If Railway still reports that `requirements.txt` is missing, check the deployment's commit ID and Root Directory: it is building an older commit or a different directory, not this project layout.


## Railway build-context fix

The repository root (the same directory that contains `app.py`) must also contain
`requirements.txt`, `Dockerfile`, `railway.json`, and the generated `*_pb2.py`
modules. In Railway, set **Root Directory** to `/` (or leave it blank) and deploy
the latest commit that includes these root-level files. Do not point Root Directory
at `templates`, `assets`, or a nested folder.

The Dockerfile copies `requirements.txt` explicitly before copying the project.
If Railway still reports `/app/requirements.txt` missing, its selected GitHub
commit or build context does not contain the root-level file; re-upload/commit the
complete ZIP contents to the repository root and redeploy.


## Railway troubleshooting for COPY/checksum errors

This Dockerfile no longer has a separate `COPY requirements.txt` layer. It copies
the repository as one build context and supplies the project's pinned dependency
list only if `requirements.txt` is absent from that context.

In Railway, set the service **Root Directory** to the repository root (blank or `/`).
The root must contain `app.py`, `Dockerfile`, `railway.json`, and the Python modules.
If the build still cannot find `app.py` or project modules, Railway is building the
wrong directory/commit; correct Root Directory and deploy the commit containing
these files.
