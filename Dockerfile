FROM nvcr.io/nvidia/pytorch:25.02-py3

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip setuptools wheel

RUN pip install \
    numpy==1.26.4 \
    scikit-learn==1.5.2 \
    scikit-image==0.25.2 \
    nibabel==5.3.2 \
    SimpleITK==2.5.2 \
    skan==0.13.0 \
    lungmask==0.2.20

WORKDIR /workspace
RUN git clone https://github.com/MIC-DKFZ/nnUNet.git \
    && cd nnUNet \
    && git checkout f1851fbaf2c53dcb51b079b60a01de528a7d0c17

WORKDIR /workspace/nnUNet
RUN pip install -e .

WORKDIR /workspace

ENV nnUNet_raw="/workspace/nnUNet_raw" \
    nnUNet_preprocessed="/workspace/nnUNet_preprocessed" \
    nnUNet_results="/workspace/nnUNet_results"

RUN mkdir -p $nnUNet_raw $nnUNet_preprocessed $nnUNet_results

CMD ["/bin/bash"]

