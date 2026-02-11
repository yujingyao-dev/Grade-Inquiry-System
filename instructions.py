import pymysql
from get_info import get_info

def request_for(name_input):
    db = pymysql.connect(**get_info(), cursorclass=pymysql.cursors.DictCursor)
    cursor = db.cursor()

    get_grades = f"SELECT * FROM score WHERE name = '{name_input}'"
    get_avg_grades = 'SELECT AVG(math), AVG(english), AVG(chinese), AVG(physics), AVG(chemistry), AVG(biology) FROM score'
    get_hi_grade = 'SELECT MAX(math), MAX(english), MAX(chinese), MAX(physics), MAX(chemistry), MAX(biology) FROM score'
    get_lo_grade = 'SELECT MIN(math), MIN(english), MIN(chinese), MIN(physics), MIN(chemistry), MIN(biology) FROM score'
        
    cursor.execute(get_grades)
    personal_res = cursor.fetchone()
    if not personal_res:
        return []
    
    cursor.execute(get_avg_grades)
    avg_res = {k:float(v) for k, v in cursor.fetchone().items()}

    cursor.execute(get_hi_grade)
    hi_res = min([float(v) for k, v in cursor.fetchone().items()])

    cursor.execute(get_lo_grade)
    lo_res = min([float(v) for k, v in cursor.fetchone().items()])
    
    return [personal_res, avg_res, lo_res, hi_res]