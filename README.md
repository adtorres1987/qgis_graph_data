# OSM Amenity Data Visualization

A PyQt5 application that reads OpenStreetMap PBF data and visualizes amenity statistics using interactive charts with percentage normalization for optimal display.

## Requirements

- Python 3.8 or higher
- PyQt5
- osmium (pyosmium)

## Installation

1. **Navigate to the project directory:**
   ```bash
   cd /Users/[YOUR_USER]/Documents/qgis_projects
   ```

2. **Create a virtual environment:**
   ```bash
   python3 -m venv venv
   ```

3. **Activate the virtual environment:**
   ```bash
   source venv/bin/activate
   ```

4. **Install dependencies:**
   ```bash
   pip install --upgrade pip
   pip install PyQt5 osmium
   ```

## Usage

1. **Ensure you have the OSM PBF file:**
   - The application expects `new-york.osm.pbf` in the project directory, download it from https://download.geofabrik.de/north-america/us/new-york-latest.osm.pbf
   - You can replace this with any other OSM PBF file by updating the path in `main.py` (line 50)

2. **Run the application:**
   ```bash
   ./venv/bin/python main.py
   ```

   Or if your virtual environment is activated:
   ```bash
   python main.py
   ```

### Change the number of top categories displayed:
Edit line 65 in `main.py` to show more or fewer categories:
```python
top_items = amenity_counts.most_common(5)  # Change 5 to your desired number (e.g., 10, 15)
```

### Exclude NA values from visualization:
Currently NA is included. To exclude it, uncomment lines 61-62 in `main.py`:
```python
if "NA" in amenity_counts:
    del amenity_counts["NA"]
```