import csv
x=[]
y=[]
gen=["Male","Female"]
with open(r'D:\vjec\vj1\localshop\localshop\localshopApp\dataset.csv', mode ='r')as file:
    csvFile = csv.reader(file)
    for lines in csvFile:
            r=lines[0].split('\t')

            try:
                rr=[gen.index(r[7]),int(r[17]),int(r[18]),int(r[19])]
                x.append(rr)
                y.append(int(r[1]))
            except:
                print(r[7],r[17],r[18],r[19])

from sklearn.neighbors import KNeighborsClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report,\
    confusion_matrix
X_train, X_test, y_train, y_test = train_test_split(x,y,test_size=0.20)

knn = KNeighborsClassifier(n_neighbors=3)
knn.fit(x, y)
pred = knn.predict(X_test)

# Predictions and Evaluations
# Let's evaluate our KNN model !
print(confusion_matrix(y_test, pred))
print(classification_report(y_test, pred))


import xgboost as xgb
from sklearn.datasets import load_iris
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score



# Split dataset into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(x, y, test_size=0.2, random_state=42)

# Convert data into DMatrix format
dtrain = xgb.DMatrix(X_train, label=y_train)
dtest = xgb.DMatrix(X_test, label=y_test)

# Define parameters for XGBoost
params = {
    'max_depth': 3,
    'eta': 0.1,
    'objective': 'multi:softmax',
    'num_class': 2
}

# Train the model
num_rounds = 100
model = xgb.train(params, dtrain, num_rounds)

# Predict on test data
predictions = model.predict(dtest)

# Calculate accuracy
accuracy = accuracy_score(y_test, predictions)
print("Accuracy:", accuracy)







def predict(r):
    dtest = xgb.DMatrix(r)
    res=model.predict(dtest)
    print("=============================")
    print("=============================")
    print("=============================")
    print(res[0])
    print(res[0])
    print(res[0])
    print(res[0])
    # res=knn.predict(r)
    return res[0]