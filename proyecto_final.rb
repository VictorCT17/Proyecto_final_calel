# ============================================
# SISTEMA DE GESTIÓN DE ALUMNOS
# Autor: [CALEL]
# Curso: Programación I
# Fecha: Octubre 2025
# ============================================

require 'csv'

# ===============================
# Cargar datos desde archivo
# ===============================
def cargar_datos
  alumnos = []
  if File.exist?("alumnos.csv")
    CSV.foreach("alumnos.csv", headers: true) do |fila|
      id = fila["id"].to_i
      nombre = fila["nombre"]
      notas = fila["notas"].split(";").map(&:to_f)
      alumnos << { id: id, nombre: nombre, notas: notas }
    end
  end
  alumnos
end

# ===============================
# Guardar datos en archivo
# ===============================
def guardar_datos(alumnos)
  CSV.open("alumnos.csv", "w") do |csv|
    csv << ["id", "nombre", "notas"]
    alumnos.each do |a|
      csv << [a[:id], a[:nombre], a[:notas].join(";")]
    end
  end
end

# ===============================
# Registrar estudiante
# ===============================
def registrar_estudiante(alumnos)
  puts "\n--- REGISTRO DE ESTUDIANTE ---"

  print "Ingrese el ID del estudiante (número entero): "
  id = gets.chomp

  if id !~ /^\d+$/
    puts "⚠️  Error: El ID debe ser un número entero."
    return
  end
  id = id.to_i

  if alumnos.any? { |a| a[:id] == id }
    puts "⚠️  Error: Ya existe un estudiante con este ID."
    return
  end

  print "Ingrese el nombre completo del estudiante: "
  nombre = gets.chomp.strip
  if nombre.empty?
    puts "⚠️  Error: El nombre no puede estar vacío."
    return
  end

  alumnos << { id: id, nombre: nombre, notas: [] }
  puts "✅ Estudiante '#{nombre}' registrado correctamente."
end

# ===============================
# Ingresar notas
# ===============================
def ingresar_notas(alumnos)
  puts "\n--- INGRESAR NOTAS ---"
  print "Ingrese el ID del estudiante: "
  id = gets.chomp.to_i

  estudiante = alumnos.find { |a| a[:id] == id }

  if estudiante.nil?
    puts "⚠️  Error: No se encontró ningún estudiante con ese ID."
    return
  end

  notas = []
  (1..3).each do |i|
    print "Ingrese la nota #{i} (0.00 a 100.00): "
    nota = gets.chomp
    if nota !~ /^\d+(\.\d+)?$/
      puts "⚠️  Error: La nota debe ser un número."
      return
    end
    nota = nota.to_f
    if nota < 0 || nota > 100
      puts "⚠️  Error: La nota debe estar entre 0.00 y 100.00."
      return
    end
    notas << nota
  end

  estudiante[:notas] = notas
  puts "✅ Notas registradas correctamente para #{estudiante[:nombre]}."
end

# ===============================
# Consultar promedio
# ===============================
def consultar_promedio(alumnos)
  puts "\n--- CONSULTAR PROMEDIO ---"
  print "Ingrese el ID del estudiante: "
  id = gets.chomp.to_i

  estudiante = alumnos.find { |a| a[:id] == id }

  if estudiante.nil?
    puts "⚠️  Error: No existe ningún estudiante con ese ID."
    return
  end

  if estudiante[:notas].empty?
    puts "⚠️  Este estudiante aún no tiene notas registradas."
    return
  end

  promedio = estudiante[:notas].sum / estudiante[:notas].size
  puts "\n📘 Estudiante: #{estudiante[:nombre]}"
  puts "Notas: #{estudiante[:notas].join(', ')}"
  puts "Promedio: #{'%.2f' % promedio}"
end

# ===============================
# Listar todos los estudiantes
# ===============================
def listar_estudiantes(alumnos)
  puts "\n--- LISTADO DE ESTUDIANTES ---"

  if alumnos.empty?
    puts "No hay estudiantes registrados."
    return
  end

  puts "ID\tNombre\t\tPromedio"
  puts "-" * 40

  alumnos.each do |a|
    if a[:notas].empty?
      promedio = "N/A"
    else
      promedio = format("%.2f", a[:notas].sum / a[:notas].size)
    end
    puts "#{a[:id]}\t#{a[:nombre]}\t#{promedio}"
  end
end

# ===============================
# Programa principal
# ===============================
alumnos = cargar_datos

loop do
  puts "\n===== SISTEMA DE GESTIÓN DE ALUMNOS ====="
  puts "1. Registrar estudiante"
  puts "2. Ingresar notas"
  puts "3. Consultar promedio por estudiante"
  puts "4. Listar todos los estudiantes"
  puts "5. Guardar y salir"
  print "Seleccione una opción: "
  opcion = gets.chomp.to_i

  case opcion
  when 1
    registrar_estudiante(alumnos)
  when 2
    ingresar_notas(alumnos)
  when 3
    consultar_promedio(alumnos)
  when 4
    listar_estudiantes(alumnos)
  when 5
    guardar_datos(alumnos)
    puts "✅ Datos guardados correctamente. ¡Hasta pronto!"
    break
  else
    puts "⚠️  Opción inválida. Intente nuevamente."
  end
end
