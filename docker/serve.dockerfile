# inference-only server image. the graspgen image already carries torch 2.1 (cu121), trimesh 4.5.3, omegaconf,
# addict, diffusers and pyzmq; its python 3.10 and diffusers 0.11 run the released checkpoint despite pyproject's
# floors. ptv3vanilla is pure pytorch: nothing to compile.
ARG BASE_IMAGE=graspgen:latest
FROM ${BASE_IMAGE}

RUN pip install msgpack-numpy

WORKDIR /code
ENV PYTHONPATH=/code
ENV PYTHONUNBUFFERED=1
# code, checkpoints and gripper descriptions are bind-mounted (ext/ is cloned from huggingface by build_serve.sh)
ENV GRASPGENX_CHECKPOINT_DIR=/code/ext/graspgenx_checkpoints
ENV GRASPGENX_GRIPPER_CFG_DIR=/code/ext/gripper_descriptions

EXPOSE 5556
ENTRYPOINT []
CMD ["python", "client-server/graspgenx_server.py", \
     "--config", "ext/graspgenx_checkpoints/release", \
     "--assets_dir", "ext/gripper_descriptions/gripper_descriptions/assets", \
     "--default_gripper", "bd_spot", "--port", "5556"]
