import argparse
import hashlib
import xml.etree.ElementTree as ET
import zipfile
import os
import re

parser = argparse.ArgumentParser(description="List plate names and thumbnail sizes in a generated 3MF.")
parser.add_argument("archive_path", help="Path to a 3MF file, for example export/3mf/round_tray-v8-rails_lite_multibin-h3_small.3mf")
archive_path = parser.parse_args().archive_path

if not os.path.exists(archive_path):
    print(f"Error: {archive_path} not found")
    exit(1)

with zipfile.ZipFile(archive_path, 'r') as zip_ref:
    # 1. Get plater_name mappings from model_settings.config
    try:
        with zip_ref.open('Metadata/model_settings.config') as f:
            xml_content = f.read()
        root = ET.fromstring(xml_content)
        
        plate_names = {}
        for plate in root.findall('plate'):
            pid = None
            pname = None
            for meta in plate.findall('metadata'):
                key = meta.attrib.get('key')
                if key == 'plater_id':
                    pid = meta.attrib.get('value')
                elif key == 'plater_name':
                    pname = meta.attrib.get('value')
            if pid:
                plate_names[pid] = pname
    except KeyError:
        print("Warning: Metadata/model_settings.config not found in zip.")
        plate_names = {}

    # 2. Get file list to check existence
    namelist = zip_ref.namelist()

    print(f"{'ID':<3} | {'Plater Name':<30} | {'Bytes':<10} | {'SHA256 (prefix)'}")
    print("-" * 70)

    results = []
    plate_count = max([int(pid) for pid in plate_names if pid.isdigit()], default=0)
    if plate_count == 0:
        plate_count = sum(1 for n in namelist if re.fullmatch(r"Metadata/plate_\d+\.png", n))
    for i in range(1, plate_count + 1):
        s_i = str(i)
        pname = plate_names.get(s_i, "N/A")
        png_path = f"Metadata/plate_{s_i}.png"
        
        bytes_size = 0
        sha_val = "N/A"
        
        if png_path in namelist:
            data = zip_ref.read(png_path)
            bytes_size = len(data)
            sha_val = hashlib.sha256(data).hexdigest()[:10]
        
        print(f"{s_i:<3} | {pname:<30} | {bytes_size:<10} | {sha_val}")
        results.append((i, pname, bytes_size))

# Trend check
# Assuming similar plates have similar sizes, or check if 'Tray' and 'Bins' have distinct size ranges
# and if they are scattered.
print("\nTrend Analysis:")
# Just print the observations about sizes vs names
