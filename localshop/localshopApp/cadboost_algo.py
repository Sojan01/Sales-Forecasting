import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.metrics import mean_squared_error
from statsmodels.tsa.ar_model import AutoReg

# Simulate a time series dataset
np.random.seed(42)
n = 500  # Number of time steps
t = np.arange(n)

# Generate a basic time series with some noise
data = 10 + np.sin(t / 10) + np.random.normal(scale=1, size=n)

# Simulate an external factor (e.g., promotions or holidays)
external_factor = 0.5 * np.sin(t / 50)

# Create a DataFrame
df = pd.DataFrame({'time': t, 'sales': data, 'external_factor': external_factor})

# Add external factors (causal inference)
df['sales_with_external'] = df['sales'] + df['external_factor']

# Train/Test Split (80-20)
train_size = int(0.8 * n)
train, test = df['sales_with_external'][:train_size], df['sales_with_external'][train_size:]

# Auto-Regressive Model (AR)
def autoreg_model(train_data, lags=10):
    model = AutoReg(train_data, lags=lags)
    model_fitted = model.fit()
    return model_fitted

# Fit the model on the training data
model_fitted = autoreg_model(train)

# Forecasting
forecast = model_fitted.predict(start=len(train), end=len(train) + len(test) - 1)

# Block Sampling (smooth out the noisy data in the forecast)
def block_sampling(data, block_size=5):
    smoothed_data = np.convolve(data, np.ones(block_size)/block_size, mode='valid')
    return smoothed_data

# Apply block sampling to the forecasted values
forecast_smoothed = block_sampling(forecast, block_size=5)

# Threshold adjustment: e.g., if the forecast exceeds a certain threshold, apply an adjustment
threshold = 15
forecast_adjusted = np.where(forecast_smoothed > threshold, forecast_smoothed * 0.9, forecast_smoothed)

# Plot the results
plt.figure(figsize=(10, 6))
plt.plot(df['time'], df['sales_with_external'], label='Actual Sales with External Factors', color='blue')
plt.plot(df['time'][train_size+4:], forecast_adjusted, label='Forecasted Sales', color='red', linestyle='--')
plt.legend()
plt.xlabel('Time')
plt.ylabel('Sales')
plt.title('Sales Forecasting using, CadBoost')
plt.show()

# Calculate Mean Squared Error (MSE) between actual and forecasted values
mse = mean_squared_error(test[:len(forecast_adjusted)], forecast_adjusted)
print(f"Mean Squared Error (MSE): {mse}")
