import numpy as np

# 配列の計算（C拡張が正常にロードされているかのテスト）
arr = np.array([1, 2, 3, 4, 5])
print(f"numpy バージョン: {np.__version__}")
print(f"計算結果 (2倍): {arr * 2}")
