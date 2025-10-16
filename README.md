## Set up
### Prerequisite
1. Install Docker (and Docker compose)
2. Install Make

### Starting
- From command line, execute the command `make start`. This starts the notebook container in docker compose
- Look at the logs (stdout) for lines resembling below
```
notebook-1  |     To access the server, open this file in a browser:
notebook-1  |         file:///home/jovyan/.local/share/jupyter/runtime/jpserver-7-open.html
notebook-1  |     Or copy and paste one of these URLs:
notebook-1  |         http://61d804a9d839:8888/lab?token=a3159b46c95d4e1ab2657111097e38c8b7aba0cae36ec503
notebook-1  |         http://127.0.0.1:8888/lab?token=a3159b46c95d4e1ab2657111097e38c8b7aba0cae36ec503

```

- Copy the url `http://127.0.0.1:8888/lab?token=a3159b46c95d4e1ab2657111097e38c8b7aba0cae36ec503` and paste in your browser. This should launch the notebook. Note that the token is different each time the notebook service is restarteed