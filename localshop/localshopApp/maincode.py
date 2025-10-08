import numpy as np
import pandas as pd
from sklearn.linear_model import LinearRegression


import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.metrics import mean_squared_error
from statsmodels.tsa.ar_model import AutoReg


import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.preprocessing import MinMaxScaler
from keras.models import Sequential
from keras.layers import GRU, Dense

# Generate synthetic time series data (you can replace this with your real data)
def generate_synthetic_data(num_points):
    x = np.linspace(0, 10, num_points)
    y = np.sin(x) + np.random.normal(0, 0.1, num_points)
    return y

# Auto-Regressive Model (AR)
def autoreg_model(train_data, lags=3):
    model = AutoReg(train_data, lags=lags)
    model_fitted = model.fit()
    return model_fitted

def forecast_date(x, y):
    if len(y) < 4:  # Ensure there is enough data to train the model
        return y

    data = np.array(y).reshape(-1, 1)
    scaler = MinMaxScaler()
    data = scaler.fit_transform(data)

    def create_sequences(data, look_back=3):
        X, y = [], []
        for i in range(len(data) - look_back):
            X.append(data[i:i + look_back])
            y.append(data[i + look_back])
        return np.array(X), np.array(y)

    look_back = 3
    train_X, train_y = create_sequences(data, look_back)

    if len(train_X) == 0:
        return y

    # model=autoreg_model(train_X)
    # ress=model.predict(train_X)
    # print(ress,"======================")
    # print(ress,"======================"
    #            "")
    model = Sequential()
    model.add(GRU(units=50, input_shape=(look_back, 1)))
    model.add(Dense(1))
    model.compile(optimizer='adam', loss='mean_squared_error')

    model.fit(train_X, train_y, epochs=100, batch_size=64, verbose=0)

    predictions = model.predict(train_X)
    predictions = scaler.inverse_transform(predictions).flatten()

    return predictions.tolist()