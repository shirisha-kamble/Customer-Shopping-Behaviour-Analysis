import pandas as pd
df= pd.read_excel("customer_shopping_data.xlsx")
print(df.head())
print(df.info())
print(df.describe(include='all'))
print(df.isnull().sum())
df.columns=df.columns.str.lower()
df.columns=df.columns.str.replace(' ','_')

# create a column age_group
labels = ['Young adult', 'Adult','Middle-aged','Senior']
df['age_group']=pd.qcut(df['age'], q=4, labels=labels)
print(df[['age','age_group']].head(10))






from sqlalchemy import create_engine,URL

connection_url=URL.create("mysql+pymysql",
                          username="root",
                          password="YOUR_PASSWORD",
                          host="localhost",
                          port=3306,
                          
 database="customer_shopping_analysis"
 )

engine = create_engine(connection_url)

# Upload the proceed Dataframe to MySQL
df.to_sql(
    name="customer_shopping",
    con=engine,
    if_exists="replace",
    index=False
    )

print("Data Succsessfully uploaded to MySQL!")