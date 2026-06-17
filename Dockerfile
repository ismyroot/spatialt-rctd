# spatialT-rctd — 空间转录组 RCTD 去卷积镜像
#
# 承载：spatialT_RCTDcelltype（spacexr / RCTD）
#
# 基础层：spatialt-base（须先构建并推送 spatialt-base:V1）
#
# spacexr 不在 CRAN/Bioconductor，从 GitHub 安装；建议后续按 release tag 锁定 ref。
#
# 构建示例：
#   cd /home/ubuntu/zhaoyiran/TOOL-Dockerfile/SpatialT/spatialT-rctd
#   docker build -t quay.io/1733295510/spatialt-rctd:V1 .
#   docker push quay.io/1733295510/spatialt-rctd:V1
#
# 同步到火山云 Galaxy 集群：
#   docker tag quay.io/1733295510/spatialt-rctd:V1 \
#     genaibase-cn-beijing.cr.volces.com/genaibase/spatialt-rctd:v1
#   docker push genaibase-cn-beijing.cr.volces.com/genaibase/spatialt-rctd:v1

ARG BASE_IMAGE=quay.io/1733295510/spatialt-base:V1
FROM ${BASE_IMAGE}

LABEL maintainer="1733295510 <1733295510@qq.com>"
LABEL org.opencontainers.image.title="spatialt-rctd"
LABEL org.opencontainers.image.description="Spatial RCTD deconvolution: spatialt-base + spacexr."

ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

RUN R -e "options(repos = BiocManager::repositories()); \
  remotes::install_github('dmcable/spacexr', upgrade = 'never', dependencies = TRUE)"

RUN R -e "\
  suppressPackageStartupMessages({\
    library(spacexr);\
    library(Seurat);\
    library(Matrix);\
  });\
  cat('spatialt-rctd OK: spacexr', as.character(packageVersion('spacexr')), '\n')\
"

WORKDIR /work
