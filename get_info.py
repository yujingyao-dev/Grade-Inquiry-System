import json

def get_info():
    with open('config.json', 'r', encoding='utf-8') as f:
        config = json.load(f)
    return config['db_config']
