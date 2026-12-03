#!/bin/bash

# EdgeNet Experiment Runner

EXPERIMENT=${1:-iris}

case $EXPERIMENT in
    "iris")
        echo "Running Iris experiment..."
        docker-compose exec edgenet python EdgeNet/experiments/test_iris.py
        ;;
    "mnist")
        echo "Running MNIST experiment..."
        docker-compose exec edgenet python EdgeNet/experiments/test_mnist.py
        ;;
    "feature-extraction")
        echo "Running feature extraction test..."
        docker-compose exec edgenet python test.py
        ;;
    *)
        echo "Usage: $0 [iris|mnist|feature-extraction]"
        echo "Default: iris"
        ;;
esac