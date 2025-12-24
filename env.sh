@echo off
echo ==========================================================
echo 创建 GRU-D 兼容环境
echo ==========================================================

call conda deactivate
call conda env remove -n grud -y
call conda create -n grud python=3.9 -y
call conda activate grud

echo 安装 numpy...
call conda install numpy=1.23.5 -y

echo 安装 scipy...
call conda install scipy=1.10.1 -y

echo 安装 pandas...
call conda install pandas=1.5.3 -y

echo 安装 matplotlib...
call conda install matplotlib=3.7.1 -y

echo 安装 scikit-learn...
call conda install scikit-learn=1.2.2 -y

echo 安装 statsmodels...
call conda install -c conda-forge statsmodels=0.14.0 -y

echo 安装 PyTorch (GPU版本)...
call conda install pytorch=2.0.1 torchvision=0.15.2 torchaudio=2.0.2 pytorch-cuda=11.8 -c pytorch -c nvidia -y

REM 如果只需要CPU版本，用下面这行替换上面的
REM call conda install pytorch=2.0.1 torchvision=0.15.2 torchaudio=2.0.2 cpuonly -c pytorch -y

echo 安装 jupyter...
call conda install jupyter -y

echo.
echo 验证安装...
python -c "import numpy, scipy, pandas, sklearn, statsmodels, torch; print('所有包安装成功！'); print('NumPy:', numpy.__version__); print('statsmodels:', statsmodels.__version__); print('PyTorch:', torch.__version__); print('CUDA:', torch.cuda.is_available())"

echo.
echo ==========================================================
echo 环境安装完成！
echo 使用 'conda activate grud' 激活环境
echo ==========================================================
pause