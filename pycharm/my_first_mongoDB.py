import pymongo
myclient = pymongo.MongoClient("mongodb://localhost:27017/")
mydb = myclient["mydatabase"]
mycol = mydb["customers"]
mydict = { "name": "john", "address": "51 estuary close" }
x = mycol.insert_one(mydict)

***********

mongoimport --db=pl --collection=results --type=csv --file=/xampp/htdocs/results.csv --ignoreBlanks