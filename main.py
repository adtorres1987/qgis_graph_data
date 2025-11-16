import sys
import os
from PyQt5.QtCore import QUrl, QTimer
from PyQt5.QtWidgets import QApplication
from PyQt5.QtQml import QQmlApplicationEngine
from collections import Counter
import osmium


class AmenityHandler(osmium.SimpleHandler):
    """Handler to extract amenity tags from OSM data"""
    def __init__(self):
        osmium.SimpleHandler.__init__(self)
        self.amenities = []

    def node(self, n):
        if 'amenity' in n.tags:
            self.amenities.append(n.tags['amenity'])
        else:
            # Count nodes without amenity tag as NA
            self.amenities.append('NA')

    def way(self, w):
        if 'amenity' in w.tags:
            self.amenities.append(w.tags['amenity'])

    def area(self, a):
        if 'amenity' in a.tags:
            self.amenities.append(a.tags['amenity'])


def main():
    app = QApplication(sys.argv)

    engine = QQmlApplicationEngine()
    # engine.load(QUrl.fromLocalFile("graph.qml"))

    qml_path = os.path.join(os.path.dirname(__file__), "graph.qml")
    engine.load(QUrl.fromLocalFile(qml_path))

    if not engine.rootObjects():
        print("Error loading QML")
        sys.exit(-1)

    # Get the QML root object
    root = engine.rootObjects()[0]

    # Read OSM PBF file and extract amenity data
    print("Reading OSM PBF file...")
    osm_file = os.path.join(os.path.dirname(__file__), "new-york.osm.pbf")

    handler = AmenityHandler()
    handler.apply_file(osm_file)

    print(f"Total features processed: {len(handler.amenities)}")

    # Count amenity occurrences
    amenity_counts = Counter(handler.amenities)

    # Remove NA to focus on actual amenities
    # if "NA" in amenity_counts:
    #     del amenity_counts["NA"]

    # # Get top 10 categories and calculate total for percentage
    top_items = amenity_counts.most_common(5)
    total_count = sum(count for _, count in top_items)

    # Convert to format expected by QML - normalize values to percentages
    # graph_data = [{'value': 55.53, 'label': 'parking_space', 'count': 213392}, {'value': 27.06, 'label': 'parking', 'count': 103984}, {'value': 6.3, 'label': 'bench', 'count': 24206}, {'value': 4.62, 'label': 'restaurant', 'count': 17738}, {'value': 3.68, 'label': 'place_of_worship', 'count': 14141}, {'value': 2.81, 'label': 'bicycle_parking', 'count': 10790}]
    graph_data = []

    for amenity, count in top_items:
        percentage = (count / total_count) * 100 if total_count > 0 else 0
        graph_data.append({
            "value": round(percentage, 2),  # Percentage value (0-100)
            "label": amenity if amenity else "NA",
            "count": count  # Keep original count for reference
        })

    print(f"Unique amenity types found: {len(graph_data)}")
    
    print("Sending initial data to QML")
    print("Data:", graph_data)
    root.setProperty("modelData", graph_data)
    root.setProperty("lineData", graph_data)

    sys.exit(app.exec_())

if __name__ == "__main__":
    main()
