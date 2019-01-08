docker run --runtime=nvidia -p 8501:8501 \
    --mount type=bind,source=$(readlink -f ../output/saved),target=/models/fashion_model \
    -e MODEL_NAME=fashion_model \
    -t tensorflow/serving:latest-gpu
