import re
from pathlib import Path
from collections import defaultdict, deque

# Mapeo de dependencias
dependencies = {
    'TBL_TIPO_ASISTENCIA': [],
    'TBL_BLOQUE_HORARIO': [],
    'TBL_DIA_SEMANA': [],
    'TBL_DIVISION': [],
    'TBL_GRADO': [],
    'TBL_MATERIA': [],
    'TBL_NUMERO_SECCION': [],
    'TBL_ESTUDIANTE': [],
    'TBL_PROFESOR': [],
    'TBL_PROFESOR_MATERIA': ['TBL_PROFESOR', 'TBL_MATERIA'],
    'TBL_SECCION': ['TBL_GRADO', 'TBL_NUMERO_SECCION'],
    'TBL_SECCION_LECTIVA': ['TBL_SECCION'],
    'TBL_HORARIO': ['TBL_SECCION_LECTIVA'],
    'TBL_SECCION_LECTIVA_DIVISION': ['TBL_SECCION_LECTIVA', 'TBL_DIVISION'],
    'TBL_ESTUDIANTE_SECCION': ['TBL_ESTUDIANTE', 'TBL_SECCION_LECTIVA_DIVISION'],
    'TBL_LECCION': ['TBL_HORARIO', 'TBL_PROFESOR_MATERIA', 'TBL_BLOQUE_HORARIO', 'TBL_DIA_SEMANA'],
    'TBL_LECCION_DIVISION': ['TBL_LECCION', 'TBL_DIVISION'],
    'TBL_REPORTE': ['TBL_LECCION'],
    'TBL_ASISTENCIA': ['TBL_TIPO_ASISTENCIA', 'TBL_ESTUDIANTE_SECCION', 'TBL_REPORTE'],
}

def topological_sort(deps):
    graph = defaultdict(list)
    in_degree = defaultdict(int)
    all_nodes = set(deps.keys())
    
    for node in all_nodes:
        in_degree[node] = len(deps[node])
    
    for node, dep_list in deps.items():
        for dep in dep_list:
            graph[dep].append(node)
    
    queue = deque([node for node in all_nodes if in_degree[node] == 0])
    sorted_order = []
    
    while queue:
        node = queue.popleft()
        sorted_order.append(node)
        
        for neighbor in graph[node]:
            in_degree[neighbor] -= 1
            if in_degree[neighbor] == 0:
                queue.append(neighbor)
    
    return sorted_order

# Leer archivo actual
with open(r'sql_organizado\inserts.sql', 'r', encoding='utf-8') as f:
    content = f.read()

# Extraer inserts por tabla
inserts_by_table = defaultdict(list)
for line in content.split('\n'):
    match = re.match(r'Insert into USR_GESTOREST\.(\w+)\s*\(', line)
    if match:
        table = match.group(1)
        inserts_by_table[table].append(line)

# Obtener orden topológico
order = topological_sort(dependencies)

# Crear carpeta si no existe
insert_dir = Path(r'sql_organizado\inserts')
insert_dir.mkdir(exist_ok=True)

# Crear archivo para cada tabla
created_files = []
for table in order:
    if table in inserts_by_table:
        # Nombrar archivo basado en tabla
        filename = insert_dir / f"inserts_{table.lower()}.sql"
        
        with open(filename, 'w', encoding='utf-8') as f:
            f.write(f"-- Inserts para {table}\n")
            f.write(f"-- Dependencias: {', '.join(dependencies[table]) if dependencies[table] else 'Ninguna'}\n")
            f.write("\n")
            for insert in inserts_by_table[table]:
                f.write(insert + "\n")
            f.write("\nCOMMIT;\n")
        
        created_files.append((filename.name, len(inserts_by_table[table])))
        print(f"✓ {filename.name:45s} ({len(inserts_by_table[table]):2d} registros)")

# Crear archivo maestro que llama a todos
master_file = insert_dir / "install_all_inserts.sql"
with open(master_file, 'w', encoding='utf-8') as f:
    f.write("-- Master de inserts - Ejecuta en orden según dependencias\n")
    f.write("-- Generado automáticamente\n\n")
    
    for table in order:
        if table in inserts_by_table:
            filename = f"inserts_{table.lower()}.sql"
            f.write(f"@inserts/{filename}\n")

print(f"\n✓ Total: {sum(count for _, count in created_files)} registros divididos en {len(created_files)} archivos")
print(f"✓ Archivo maestro: {master_file.name}")
