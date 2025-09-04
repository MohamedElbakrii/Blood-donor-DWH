import pandas as pd
# Reading data file
df = pd.read_csv(r"E:\ITI Data Eng\Datawarehouse\bakrii\blood_donor_dataset (1).csv")
print(df.head(5)) # check file 
if 'password' in df.columns:
    df = df.drop(columns=['password'])
    print("Dropped column: password")

print(df.duplicated().sum())
print(df.isnull().sum())
#City names → Capitalize first letter (e.g., cairo → Cairo)
if 'city' in df.columns:
    df['city'] = df['city'].astype(str).str.title()

# Blood group → Uppercase (e.g., ab+ → AB+)
if 'blood_group' in df.columns:
    df['blood_group'] = df['blood_group'].astype(str).str.upper()

# Availability → Map different values to Available/Not Available
if 'availability' in df.columns:
    df['availability'] = df['availability'].astype(str).str.lower().map({
        'yes': 'Available',
        'available': 'Available',
        'true': 'Available',
        '1': 'Available',
        'no': 'Not Available',
        'false': 'Not Available',
        '0': 'Not Available'
    }).fillna('Unknown')
df.to_csv(r"E:\ITI Data Eng\Datawarehouse\bakrii\donors_clean.csv", index=False)
print("\n xCleaned dataset saved as donors_clean.csv")