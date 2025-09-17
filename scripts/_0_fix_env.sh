# 0) Bật hook cho bash hiện tại (rất quan trọng)
eval "$(micromamba shell hook --shell bash)"

# 1) Kích hoạt env
micromamba activate fs2

# 2) Cài lại bộ ổn định cho audio stack
micromamba install -c conda-forge "numpy=1.26.*" "scipy=1.10.*" pyworld -y

# 3) Kiểm tra
python - <<'PY'
import numpy, scipy, pyworld, scipy.special
print("NumPy :", numpy.__version__)
print("SciPy :", scipy.__version__)
print("pyworld OK, scipy.special OK")
print("numpy file:", getattr(numpy, "__file__", "UNKNOWN"))
PY
