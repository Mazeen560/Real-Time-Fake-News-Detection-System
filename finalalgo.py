import os
import pandas as pd
import mysql.connector
import csv

from GoogleNews import GoogleNews

import nltk, string
nltk.download('punkt')

from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity
import requests


from sklearn.model_selection import train_test_split

from sklearn.naive_bayes import GaussianNB
from sklearn.svm import SVC
from sklearn.ensemble import RandomForestClassifier
from sklearn.neighbors import KNeighborsClassifier

from sklearn.metrics import accuracy_score
from sklearn.metrics import classification_report, confusion_matrix
import matplotlib.pyplot as plt

stemmer = nltk.stem.porter.PorterStemmer()
remove_punctuation_map = dict((ord(char), None) for char in string.punctuation)

def stem_tokens(tokens):
    return [stemmer.stem(item) for item in tokens]

'''remove punctuation, lowercase, stem'''
def normalize(text):
    return stem_tokens(nltk.word_tokenize(text.lower().translate(remove_punctuation_map)))

vectorizer = TfidfVectorizer(tokenizer=normalize, stop_words='english')

def cosine_sim(text1, text2):
    tfidf = vectorizer.fit_transform([text1, text2])
    return ((tfidf * tfidf.T).A)[0,1]

def unique_cols(df):
    a = df.to_numpy() 
    return (a[0] == a).all(0)


if os.path.exists("realtimenews.csv"):
    os.remove("realtimenews.csv")
    df = pd.DataFrame(list())
    df.to_csv('realtimenews.csv')
else:
    df = pd.DataFrame(list())
    df.to_csv('realtimenews.csv')
    
if os.path.exists("finaldata.csv"):
    os.remove("finaldata.csv")
    df = pd.DataFrame(list())
    df.to_csv('finaldata.csv')
else:
    df = pd.DataFrame(list())
    df.to_csv('finaldata.csv')


mydb = mysql.connector.connect(host="localhost",user="root",password="",database="fakenews")
mycursor = mydb.cursor()
sql = "SELECT * FROM tblinput WHERE id ='1'"
mycursor.execute(sql)
myresult = mycursor.fetchone()
print(myresult[3])
x=[]
x.append(myresult[3])
x=str(x)



xtestd=pd.Series(x)

googlenews=GoogleNews(start=myresult[1],end=myresult[2])
googlenews.search(x)
result=googlenews.results()

df=pd.DataFrame(result)
df=df.drop(['date'], axis = 1, errors='ignore')
df=df.drop(['datetime'], axis = 1, errors='ignore')
df.to_csv("realtimenews.csv",index=False)
googlenews.clear()

mycursor.execute("DELETE FROM tblrealtimenews")
mydb.commit()
with open('realtimenews.csv', encoding = 'cp850') as csv_file:
    csv_data = csv.reader(csv_file, delimiter=',')
    next(csv_data)
    for row in csv_data:
        mycursor.execute('INSERT INTO tblrealtimenews(title,media,descr,urllink) VALUES(%s,%s,%s,%s)',(row[0],row[1],row[2],row[3]))
mydb.commit()








data = pd.read_csv("realtimenews.csv")
data = data.rename(columns={"img":"label"})
data['label'] = data['label'].fillna(value=0)
X=data["title"]
lbl=[]
for i in range(len(X)):
    tkn=cosine_sim(x,X[i])
    #print(tkn)
    tkn=round(tkn, 2)
    if(tkn>0.35):
        lbl.append('REAL')
    else:
        lbl.append('FAKE')
data['label']=lbl
print(data)
data.to_csv('finaldata.csv')






mycursor.execute("DELETE FROM tblfinaldata")
mydb.commit()
with open('finaldata.csv', encoding = 'cp850') as csv_file:
    csv_data = csv.reader(csv_file, delimiter=',')
    next(csv_data)
    for row in csv_data:
        mycursor.execute('INSERT INTO tblfinaldata(title,media,descr,urllink,labl) VALUES(%s,%s,%s,%s,%s)',(row[1],row[2],row[3],row[4],row[5]))
mydb.commit()


fdata = pd.read_csv("finaldata.csv")
X=fdata['title']
y=fdata['label']
print(type(y))

first_element = y.iloc[0]


dy = unique_cols(y)
if(dy==True) and first_element=="FAKE":
    print("FAKE NEWS")
    mycursor.execute("UPDATE tblfinalresult SET output = %s WHERE id = '1'", [("FAKE")])
    mydb.commit()
elif(dy==True) and first_element=="REAL":
    print("REAL NEWS")
    mycursor.execute("UPDATE tblfinalresult SET output = %s WHERE id = '1'", [("REAL")])
    mydb.commit()
else:
    x_train,x_test,y_train,y_test=train_test_split(X, y, test_size=0.30,random_state=2)
    tfidf_vectorizer=TfidfVectorizer(stop_words='english', max_df=0.7)
    tfidf_train=tfidf_vectorizer.fit_transform(x_train).toarray() 
    tfidf_test=tfidf_vectorizer.transform(x_test).toarray()
    #Algorithm comparison
    algorithms = {"NaiveBayes Classifier": GaussianNB(),"SVM Classifier:":SVC(kernel='linear'),"RandomForestClassifier":RandomForestClassifier(n_estimators=100, random_state=2),"KNeighborsClassifier":KNeighborsClassifier(n_neighbors=2)}

    results = {}
    for algo in algorithms:
        clf = algorithms[algo]
        clf.fit(tfidf_train, y_train)
        score = clf.score(tfidf_test, y_test)
        print("%s : %f %%" % (algo, score*100))
        results[algo] = score

    best_algo = max(results, key=results.get)
    print('\nBest Algorithm is %s with a %f %%' % (best_algo, results[best_algo]*100))

    tfidf_test1=tfidf_vectorizer.transform(xtestd).toarray()
    classifier = algorithms[best_algo]
    classifier.fit(tfidf_train, y_train)
    y_pred = classifier.predict(tfidf_test1)
    print(y_pred)
    mycursor.execute("UPDATE tblfinalresult SET output = %s WHERE id = '1'", [(str(y_pred))])
    mydb.commit()


