cd ..
git clone --depth 1 https://github.com/EasternJournalist/utils3d.git
git clone --depth 1 -b v2.8.3 https://github.com/Dao-AILab/flash-attention.git
git clone --depth 1 https://github.com/NVlabs/nvdiffrast.git
git clone --depth 1 -b renderutils https://github.com/JeffreyXiang/nvdiffrec.git
git clone --depth 1 --recursive https://github.com/JeffreyXiang/CuMesh.git
git clone --depth 1 --recursive https://github.com/JeffreyXiang/FlexGEMM.git

conda install -c conda-forge libstdcxx-ng libjpeg-turbo -y

pip3 install torch torchvision torchaudio \
  --index-url https://download.pytorch.org/whl/cu124

pip install imageio imageio-ffmpeg tqdm easydict opencv-python-headless ninja \
  trimesh transformers tensorboard pandas lpips zstandard kornia timm

#pip install pillow-simd
pip install pillow

pip install gradio==6.0.1

git -C utils3d checkout 9a4eb15e4021b67b12c460c7057d642626897ec8

pip install ./utils3d --no-build-isolation
pip install ./flash-attention --no-build-isolation
pip install ./nvdiffrast --no-build-isolation
pip install ./nvdiffrec --no-build-isolation
pip install ./CuMesh --no-build-isolation
pip install ./FlexGEMM --no-build-isolation

pip install ./trellis2-detect/o-voxel --no-build-isolation
