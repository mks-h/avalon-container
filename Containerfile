FROM fedora
COPY amdrocm-stable.repo /etc/yum.repos.d/amdrocm-stable.repo
RUN dnf install --assumeyes git cmake amdrocm-core-sdk10.1
COPY --chmod=755 install.sh .
VOLUME "/root/Avalon-models/"
ARG HF_TOKEN
RUN HF_TOKEN=${HF_TOKEN} \
	AMDGPU_TARGETS=gfx1201 \
	./install.sh

EXPOSE 8080
ENV HOST=0.0.0.0
CMD /root/.local/bin/avalon-server
