import os
import re

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Replacements
    # .withOpacity(x) -> .withValues(alpha: x)
    content = re.sub(r'\.withOpacity\((.*?)\)', r'.withValues(alpha: \1)', content)
    
    # colorScheme.background -> colorScheme.surface
    content = content.replace('colorScheme.background', 'colorScheme.surface')
    
    # activeColor: -> activeThumbColor:
    content = content.replace('activeColor:', 'activeThumbColor:')

    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)

def main():
    folder = r'f:\projectFlutter\hakeem_elzaman\lib\presentation'
    for root, dirs, files in os.walk(folder):
        for file in files:
            if file.endswith('.dart'):
                process_file(os.path.join(root, file))

if __name__ == '__main__':
    main()
