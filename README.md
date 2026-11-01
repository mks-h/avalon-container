# Avalon

The [Avalon][0] project, installed in a container.

[0]: https://github.com/freriadoc/Avalon

## Building

```
export HF_TOKEN=your_hugging_face_token
podman build . -t avalon --build-arg HF_TOKEN \
    -v `pwd`/models/:/root/Avalon-models:Z
```

## Running

```
podman run --device=amd.com/gpu=all -p 8080:8080 \
    -v `pwd`/models/:/root/Avalon-models:Z avalon
```
