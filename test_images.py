#!/usr/bin/env python3
"""Test which image URLs are accessible"""
import xml.etree.ElementTree as ET
import urllib.request
import urllib.error

tree = ET.parse('tourism_data.xml')
root = tree.getroot()

failed_images = []
success_images = []

# Test all image URLs
for item in root.iter():
    if item.tag in ['place', 'restaurant', 'activity']:
        name_elem = item.find('name')
        image_elem = item.find('image')
        
        if name_elem is not None and image_elem is not None:
            name = name_elem.text
            url = image_elem.text
            
            if url:
                try:
                    req = urllib.request.Request(url, method='HEAD', 
                        headers={'User-Agent': 'Mozilla/5.0'})
                    response = urllib.request.urlopen(req, timeout=5)
                    if response.status == 200:
                        success_images.append(name)
                    else:
                        failed_images.append((name, f"Status {response.status}"))
                except urllib.error.HTTPError as e:
                    failed_images.append((name, f"HTTP {e.code}"))
                except Exception as e:
                    failed_images.append((name, str(e)[:50]))

print(f'\n✓ Successfully loaded: {len(success_images)}/42')
print(f'✗ Failed to load: {len(failed_images)}/42')

if failed_images:
    print('\nImages that failed to load:')
    for name, error in failed_images:
        print(f'  • {name}: {error}')
