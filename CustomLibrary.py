from robot.api.deco import keyword, library
import pandas as pd
import re
import requests

@library
class CustomLibrary:
    @keyword
    def transform_csv(self, input_file: str, output_file: str):
        # Read CSV
        df = pd.read_csv(input_file)

        # Convert camelCase -> snake_case and wrap in ${}
        def camel_to_snake(name: str) -> str:
            snake = re.sub(r'(?<!^)(?=[A-Z])', '_', name).lower()
            return f"${{{snake}}}"

        df.columns = [camel_to_snake(col) if col != "#" else "*** Tasks ***" for col in df.columns]

        # Save with ; as delimiter
        df.to_csv(output_file, sep=';', index=False)

    @keyword
    def download_csv(self):
        url = "https://docs.google.com/uc?export=download&id=1tEHImtjYPP2PPeeelD3nIPcaKFmfSJF8"
        response = requests.get(url)
        response.raise_for_status()  # Raise error if request failed
        
        with open("datatable.csv", "wb") as f:
            f.write(response.content)
