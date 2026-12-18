# encoding: utf-8
#
# Información ampliada de cada tratamiento (la usa build.rb).
# Son datos GENERALES y ORIENTATIVOS de la literatura de medicina estética:
# la Dra. Laura debe revisarlos y ajustarlos a su práctica (productos, tiempos, zonas que sí ofrece).
# Ver pendientes.md. No hay precios: se dan por WhatsApp según la valoración.
#
# Por servicio:
#   facts   datos rápidos de la cita (tabla)
#   zones   zonas que se pueden tratar
#   notfor  cuándo no se recomienda o hay que avisar
#   effects efectos posibles
#   faq2    preguntas frecuentes extra (se suman a las de contenido.rb)
#   related servicios relacionados (rutas)
#   body    lugar del cuerpo (datos estructurados)

EXTRA = {
  "full-face" => {
    facts: [["Duración de la cita", "Entre 1 y 2 horas, en una o varias sesiones"], ["Anestesia", "Crema anestésica; muchos productos ya traen anestesia"], ["Cuándo ves el resultado", "Una parte de inmediato; el resultado completo entre 2 y 4 semanas"], ["Cuánto dura", "Depende de cada producto: la toxina, unos meses; el ácido hialurónico y los bioestimuladores, más tiempo"], ["Vuelta a tu rutina", "Al día siguiente, con los cuidados indicados"]],
    zones: ["Frente y entrecejo", "Mirada y ojeras", "Pómulos", "Surcos alrededor de la boca", "Labios", "Mentón", "Mandíbula"],
    notfor: ["Embarazo o lactancia", "Infección, herpes o heridas en las zonas a tratar", "Enfermedades autoinmunes activas o tratamientos que afecten la cicatrización (avísalo en la valoración)", "Si tomas anticoagulantes o aspirina, cuéntalo: no suspendas ningún medicamento sin indicación de tu médico"],
    effects: ["Inflamación y sensibilidad los primeros días", "Pequeños morados en los puntos de aplicación", "Asimetría leve mientras baja la inflamación, que se revisa en el control"],
    faq2: [["¿Cuánto cuesta un full face?", "Depende de las zonas y de los productos que necesite tu rostro, por eso el valor se da después de la valoración. Escríbenos por WhatsApp y te orientamos."], ["¿Puedo hacerlo antes de un evento?", "Lo ideal es hacerlo con al menos 3 o 4 semanas de anticipación, para que baje la inflamación y haya tiempo de un control."]],
    related: ["armonizacion-facial/toxina-botulinica/", "armonizacion-facial/acido-hialuronico/", "armonizacion-facial/radiesse/"],
    body: "Rostro",
  },
  "toxina-botulinica" => {
    facts: [["Duración de la cita", "Entre 20 y 30 minutos"], ["Anestesia", "Por lo general no se necesita: la aguja es muy fina"], ["Cuándo ves el resultado", "Empieza a notarse a los 3 a 5 días; el efecto completo, entre los 7 y 15 días"], ["Cuánto dura", "Por lo general entre 3 y 6 meses"], ["Vuelta a tu rutina", "El mismo día, con los cuidados de las primeras horas"]],
    zones: ["Frente", "Entrecejo", "Patas de gallo", "Líneas de la nariz (líneas de conejo)", "Mentón con hoyuelos", "Masetero y bruxismo (según valoración)", "Sonrisa gingival (según valoración)"],
    notfor: ["Embarazo o lactancia", "Enfermedades neuromusculares, como la miastenia gravis", "Infección o lesión en la zona a tratar", "Alergia conocida a alguno de los componentes"],
    effects: ["Enrojecimiento o pequeños puntos que desaparecen en minutos u horas", "Morados pequeños en algún punto", "Dolor de cabeza leve el primer día", "Poco frecuente: caída leve y temporal del párpado o la ceja"],
    faq2: [["¿Desde qué edad se puede aplicar?", "No hay una edad fija: depende de cómo se marcan tus líneas de expresión. En la valoración se define si es el momento o si conviene esperar."], ["¿Sirve para el bruxismo?", "La toxina en el músculo masetero puede ayudar a disminuir la fuerza al apretar los dientes y afinar el contorno de la mandíbula. Se define en la valoración."], ["¿Qué pasa cuando se pasa el efecto?", "El músculo recupera poco a poco su movimiento y el rostro vuelve a como estaba antes; no queda peor."]],
    related: ["armonizacion-facial/full-face/", "armonizacion-facial/acido-hialuronico/", "guias/botox-o-acido-hialuronico/"],
    body: "Frente, entrecejo y contorno de ojos",
  },
  "relleno-de-labios" => {
    facts: [["Duración de la cita", "Entre 45 y 60 minutos"], ["Anestesia", "Crema anestésica; el producto suele traer anestesia"], ["Cuándo ves el resultado", "De inmediato, con inflamación; la forma final, entre 2 y 4 semanas"], ["Cuánto dura", "Por lo general entre 6 y 12 meses"], ["Vuelta a tu rutina", "Al día siguiente; la inflamación baja en 2 a 5 días"]],
    zones: ["Volumen del labio", "Contorno o perfilado", "Arco de Cupido", "Comisuras", "Hidratación y líneas finas", "Corrección de asimetrías"],
    notfor: ["Embarazo o lactancia", "Herpes labial activo (si sueles tener herpes, cuéntalo: puede necesitar prevención)", "Infección o heridas en la boca", "Trastornos de la coagulación o anticoagulantes (avísalo en la valoración)", "Alergia conocida a alguno de los componentes"],
    effects: ["Inflamación los primeros días, más notoria al despertar", "Morados pequeños", "Sensibilidad o pequeñas zonas que se palpan mientras el producto se asienta", "Poco frecuente pero importante: la obstrucción de un vaso. Por eso debe hacerlo un profesional formado, que conozca la anatomía y tenga cómo actuar"],
    faq2: [["¿Qué es el estilo doll lips o ruso?", "Son técnicas que buscan labios con más altura y proyección. Se valoran según tu rostro: la Dra. te dice si encajan con tus proporciones."], ["¿Puedo hacerme el relleno si ya tengo producto de otro lugar?", "Sí, pero primero se revisa en la valoración qué tienes, cuándo se aplicó y cómo está."], ["¿Cuánto producto se necesita?", "Depende de tus labios y del cambio que busques. Muchas veces se empieza con poco y se ajusta en el control."]],
    related: ["armonizacion-facial/acido-hialuronico/", "resultados/", "guias/cuidados-despues-del-relleno-de-labios/"],
    body: "Labios",
  },
  "rinomodelacion" => {
    facts: [["Duración de la cita", "Entre 30 y 45 minutos"], ["Anestesia", "Crema anestésica; el producto suele traer anestesia"], ["Cuándo ves el resultado", "De inmediato; el resultado final, a las 2 semanas"], ["Cuánto dura", "Por lo general entre 12 y 18 meses"], ["Vuelta a tu rutina", "Al día siguiente, con los cuidados indicados"]],
    zones: ["Dorso de la nariz (giba)", "Punta", "Ángulo entre la nariz y el labio", "Raíz de la nariz"],
    notfor: ["Embarazo o lactancia", "Cirugía previa de nariz (cuéntalo: necesita una valoración especial)", "Infección o heridas en la zona", "Alergia conocida a alguno de los componentes"],
    effects: ["Inflamación leve los primeros días", "Morados pequeños", "Sensibilidad al tocar la nariz", "Poco frecuente pero importante: la obstrucción de un vaso. La nariz es una zona delicada; por eso debe hacerlo un profesional formado, con técnica cuidadosa y protocolo para actuar"],
    faq2: [["¿Se puede combinar con labios o mentón?", "Sí. Es frecuente combinar rinomodelación, labios y mentón para equilibrar todo el perfil. En los resultados de la Dra. verás varios casos combinados."], ["¿Duele?", "Se usa crema anestésica y se siente una molestia leve. La mayoría de pacientes lo tolera bien."]],
    related: ["armonizacion-facial/proyeccion-de-menton/", "armonizacion-facial/relleno-de-labios/", "resultados/"],
    body: "Nariz",
  },
  "proyeccion-de-menton" => {
    facts: [["Duración de la cita", "Entre 30 y 45 minutos"], ["Anestesia", "Crema anestésica; el producto suele traer anestesia"], ["Cuándo ves el resultado", "De inmediato; el resultado final, entre 2 y 4 semanas"], ["Cuánto dura", "Por lo general entre 12 y 18 meses"], ["Vuelta a tu rutina", "Al día siguiente, con los cuidados indicados"]],
    zones: ["Proyección del mentón", "Altura del mentón", "Contorno y forma del mentón", "Transición hacia la mandíbula"],
    notfor: ["Embarazo o lactancia", "Infección, acné inflamado o heridas en la zona", "Enfermedades autoinmunes activas (avísalo en la valoración)", "Alergia conocida a alguno de los componentes"],
    effects: ["Inflamación y sensibilidad los primeros días", "Morados pequeños", "Sensación de firmeza en la zona mientras el producto se asienta"],
    faq2: [["¿Se puede combinar con rinomodelación?", "Sí. Nariz y mentón se ven juntos en el perfil, por eso muchas veces se tratan en la misma cita para un resultado más equilibrado."], ["¿Cuánto producto se necesita?", "Depende de tu rostro y del cambio que busques. En varios casos se usa alrededor de 1 ml; la cantidad exacta se define en la valoración."]],
    related: ["armonizacion-facial/rinomodelacion/", "armonizacion-facial/acido-hialuronico/", "resultados/"],
    body: "Mentón",
  },
  "acido-hialuronico" => {
    facts: [["Duración de la cita", "Entre 45 y 60 minutos"], ["Anestesia", "Crema anestésica; el producto suele traer anestesia"], ["Cuándo ves el resultado", "De inmediato; el resultado final, entre 2 y 4 semanas"], ["Cuánto dura", "Por lo general entre 9 y 18 meses, según la zona y el producto"], ["Vuelta a tu rutina", "Al día siguiente, con los cuidados indicados"]],
    zones: ["Ojeras", "Pómulos", "Surcos nasogenianos", "Líneas de marioneta", "Mentón", "Mandíbula", "Sienes"],
    notfor: ["Embarazo o lactancia", "Infección, acné inflamado o heridas en la zona", "Enfermedades autoinmunes activas (avísalo en la valoración)", "Alergia conocida a alguno de los componentes"],
    effects: ["Inflamación y sensibilidad los primeros días", "Morados pequeños", "Pequeñas irregularidades que se revisan en el control", "Poco frecuente pero importante: la obstrucción de un vaso. Por eso se trabaja con técnica cuidadosa, cánula cuando corresponde y protocolo para actuar"],
    faq2: [["¿El ácido hialurónico engorda la cara?", "No, cuando se aplica en la cantidad y en el lugar adecuados. El objetivo es devolver soporte y proporción, no inflar."], ["¿Qué zona se trata primero?", "Depende de tu rostro. Muchas veces se empieza por dar soporte (pómulo, mentón) y después se tratan zonas como ojeras o surcos."]],
    related: ["armonizacion-facial/relleno-de-labios/", "armonizacion-facial/radiesse/", "guias/cuanto-dura-el-acido-hialuronico/"],
    body: "Ojeras, pómulos, mentón y mandíbula",
  },
  "radiesse" => {
    facts: [["Duración de la cita", "Entre 45 y 60 minutos"], ["Anestesia", "Crema anestésica; el producto puede mezclarse con anestesia"], ["Cuándo ves el resultado", "Soporte inicial de inmediato; la firmeza mejora en los 2 a 3 meses siguientes"], ["Cuánto dura", "Por lo general alrededor de 12 meses o más"], ["Vuelta a tu rutina", "Al día siguiente, con los cuidados indicados"]],
    zones: ["Contorno de la mandíbula", "Pómulos", "Flacidez de mejillas", "Cuello y escote (diluido, según valoración)"],
    notfor: ["Embarazo o lactancia", "Infección o inflamación en la zona", "Enfermedades autoinmunes activas o tendencia a cicatrices gruesas (avísalo)", "No se usa en labios ni en ojeras"],
    effects: ["Inflamación y sensibilidad los primeros días", "Morados pequeños", "Pequeños nódulos que se palpan, que se evitan con buena técnica y los masajes que se indiquen"],
    faq2: [["¿Se puede combinar con ácido hialurónico?", "Sí. Es común combinarlos: el ácido hialurónico da volumen en zonas puntuales y Radiesse mejora la firmeza general."], ["¿Cuántas sesiones se necesitan?", "Muchas veces una sesión es suficiente; en flacidez más marcada se pueden programar dos, con unas semanas de diferencia."]],
    related: ["armonizacion-facial/hilos-tensores/", "armonizacion-facial/acido-hialuronico/", "armonizacion-facial/full-face/"],
    body: "Mandíbula, pómulos y mejillas",
  },
  "hilos-tensores" => {
    facts: [["Duración de la cita", "Entre 45 y 90 minutos"], ["Anestesia", "Anestesia local en los puntos de entrada"], ["Cuándo ves el resultado", "Un levantamiento inicial de inmediato y una mejoría en los 1 a 3 meses siguientes"], ["Cuánto dura", "Por lo general entre 6 y 12 meses o más, según el tipo de hilo"], ["Vuelta a tu rutina", "Entre 1 y 3 días; evitar gestos amplios unas semanas"]],
    zones: ["Pómulos", "Línea de la mandíbula", "Cejas", "Cuello"],
    notfor: ["Embarazo o lactancia", "Infección o heridas en la zona", "Enfermedades autoinmunes activas o trastornos de la coagulación", "Flacidez muy marcada: en ese caso puede ser mejor valorar una cirugía, y se te dice con honestidad"],
    effects: ["Inflamación y morados los primeros días", "Tirantez o molestia al abrir mucho la boca", "Pequeños pliegues o hundimientos en los puntos de entrada que suelen asentarse solos"],
    faq2: [["¿Los hilos reemplazan un lifting quirúrgico?", "No. Dan un efecto de levantamiento moderado y estimulan colágeno, pero no reemplazan una cirugía en flacidez marcada."], ["¿De qué están hechos?", "Son hilos reabsorbibles, por lo general de polidioxanona (PDO), un material que se usa en suturas y que el cuerpo absorbe con el tiempo."]],
    related: ["armonizacion-facial/radiesse/", "armonizacion-facial/full-face/", "armonizacion-facial/acido-hialuronico/"],
    body: "Pómulos, mandíbula y cejas",
  },
  "limpieza-facial" => {
    facts: [["Duración de la cita", "Entre 60 y 90 minutos"], ["Anestesia", "No se necesita"], ["Cuándo ves el resultado", "De inmediato: piel más limpia y luminosa"], ["Cada cuánto", "Por lo general cada 1 o 2 meses, según tu piel"], ["Vuelta a tu rutina", "El mismo día"]],
    zones: ["Rostro", "Cuello", "Espalda (según disponibilidad)"],
    notfor: ["Acné muy inflamado o con quistes (primero se valora)", "Herpes activo, heridas o quemadura de sol", "Si usas isotretinoína (Roacután) o retinoides fuertes, cuéntalo antes"],
    effects: ["Enrojecimiento leve unas horas, sobre todo después de la extracción", "Sensibilidad pasajera"],
    faq2: [["¿Sirve si tengo acné?", "Puede ayudar en acné leve, pero si está muy inflamado conviene una valoración primero para no irritar más la piel."], ["¿Puedo maquillarme después?", "Lo ideal es esperar hasta el día siguiente para que los poros se recuperen."]],
    related: ["faciales/peeling/", "faciales/", "depilacion-laser/"],
    body: "Rostro",
  },
  "peeling" => {
    facts: [["Duración de la cita", "Entre 30 y 60 minutos"], ["Anestesia", "No se necesita; se siente ardor o picazón leve"], ["Cuándo ves el resultado", "Piel más luminosa desde la primera semana; manchas y textura mejoran con varias sesiones"], ["Cada cuánto", "Por lo general en series, cada 2 a 4 semanas"], ["Vuelta a tu rutina", "De inmediato en los superficiales; con descamación de 3 a 7 días en los medios"]],
    zones: ["Rostro", "Cuello", "Escote", "Manos"],
    notfor: ["Embarazo o lactancia (algunos ácidos no se usan)", "Uso de isotretinoína (Roacután) en los últimos meses", "Herpes activo, heridas o piel quemada por el sol", "Rosácea o dermatitis activa (según valoración)"],
    effects: ["Enrojecimiento y ardor leve", "Descamación de unos días", "Manchas si hay exposición al sol sin protección: por eso el protector solar es indispensable"],
    faq2: [["¿Sirve para el melasma?", "Puede ayudar a aclararlo, pero el melasma es crónico y necesita un plan con cuidado en casa y protección solar. Se valora cada caso."], ["¿Qué diferencia hay con la limpieza facial?", "La limpieza retira impurezas y puntos negros; el peeling renueva las capas superficiales de la piel para mejorar manchas y textura."]],
    related: ["faciales/limpieza-facial/", "faciales/", "armonizacion-facial/radiesse/"],
    body: "Rostro, cuello y escote",
  },
  "depilacion-laser" => {
    facts: [["Duración de la sesión", "Entre 15 y 60 minutos, según la zona"], ["Anestesia", "No se necesita; se siente calor o un pinchazo rápido"], ["Cuándo ves el resultado", "Menos vello desde las primeras sesiones"], ["Cuántas sesiones", "Por lo general entre 6 y 8, o más según tu piel y tu vello"], ["Cada cuánto", "Cada 4 a 8 semanas, según la zona"]],
    notfor: ["Piel bronceada en las últimas semanas", "Embarazo", "Medicamentos que hacen la piel sensible al sol (cuéntalo)", "Heridas, infección o tatuajes en la zona", "Vello blanco, canoso o muy rubio: el láser casi no actúa sobre él"],
    effects: ["Enrojecimiento y pequeños granitos alrededor del vello unas horas", "Sensación de calor en la zona", "Poco frecuente: manchas o quemaduras si la piel está bronceada o no se ajusta el equipo"],
    faq2: [["¿Es definitiva?", "Reduce el vello de forma importante y duradera. Algunas personas necesitan una sesión de mantenimiento de vez en cuando, sobre todo por cambios hormonales."], ["¿Me puedo rasurar entre sesiones?", "Sí, la rasuradora es lo único permitido. No uses cera ni pinzas porque retiran el vello que el láser necesita."]],
    related: ["faciales/limpieza-facial/", "faciales/peeling/", "contacto/"],
    body: "Rostro y cuerpo",
  },
}

# Comparativas para las páginas de categoría (orientativo)
COMPARE = {
  "armonizacion-facial" => {
    title: "¿Qué tratamiento es para mí?",
    intro: "Cada técnica hace algo distinto. Esta tabla te sirve para orientarte; el plan final se define en la valoración.",
    cols: ["Tratamiento", "Qué hace", "Ideal para", "Dura aprox."],
    rows: [
      ["toxina-botulinica", "Relaja los músculos que forman las arrugas de expresión", "Frente, entrecejo, patas de gallo", "3 a 6 meses"],
      ["relleno-de-labios", "Da volumen, contorno e hidratación", "Labios finos o asimétricos", "6 a 12 meses"],
      ["rinomodelacion", "Mejora el perfil de la nariz sin cirugía", "Giba leve o punta caída", "12 a 18 meses"],
      ["proyeccion-de-menton", "Proyecta y define el mentón", "Mentón retraído, perfil poco definido", "12 a 18 meses"],
      ["acido-hialuronico", "Repone volumen y define el contorno", "Ojeras, pómulos, surcos, mandíbula", "9 a 18 meses"],
      ["radiesse", "Estimula tu propio colágeno", "Flacidez y firmeza", "12 meses o más"],
      ["hilos-tensores", "Reposiciona y da soporte a los tejidos", "Caída leve del pómulo o la mandíbula", "6 a 12 meses o más"],
      ["full-face", "Combina técnicas según tu rostro", "Un cambio armónico de todo el rostro", "Según cada producto"],
    ],
  },
  "faciales" => {
    title: "¿Limpieza o peeling?",
    intro: "Los dos cuidan la piel, pero tienen objetivos distintos. Muchas veces se combinan en un plan.",
    cols: ["Tratamiento", "Qué hace", "Ideal para", "Frecuencia"],
    rows: [
      ["limpieza-facial", "Retira impurezas, grasa y puntos negros", "Poros, brillo, piel opaca", "Cada 1 o 2 meses"],
      ["peeling", "Renueva las capas superficiales de la piel", "Manchas, marcas y textura", "Series cada 2 a 4 semanas"],
    ],
  },
}

PREP = ["Escribe por WhatsApp qué te gustaría mejorar; si tienes fotos de referencia, tráelas", "Cuenta si estás embarazada o lactando, si tienes alergias, enfermedades o si tomas medicamentos (sobre todo anticoagulantes o aspirina)", "Avisa si tienes un evento cerca, para planear los tiempos", "Llega sin maquillaje en la zona a tratar, si puedes"]

FAQ_HOME_EXTRA = [
  ["¿Cuánto cuestan los tratamientos?", "El valor depende de la zona, del producto y de la cantidad que necesites, por eso se define después de la valoración. Escríbenos por WhatsApp y te orientamos."],
  ["¿Qué diferencia hay entre bótox y ácido hialurónico?", "La toxina botulínica relaja los músculos que forman las arrugas de expresión; el ácido hialurónico repone volumen y define el contorno. Muchas veces se combinan."],
  ["¿Cuánto tiempo de recuperación necesito?", "La mayoría de procedimientos permiten volver a tu rutina el mismo día o al siguiente. Puede haber inflamación o morados leves unos días."],
]

# Guías (artículos). Texto general, por validar con la Dra.
GUIDES = [
  { slug: "botox-o-acido-hialuronico",
    title: "Bótox o ácido hialurónico: diferencias y cuál elegir",
    seo_title: "Bótox o ácido hialurónico: diferencias y cuál elegir",
    desc: "Bótox o ácido hialurónico: qué hace cada uno, qué zonas trata, cuánto dura y cuándo se combinan. Guía de la Dra. Laura Alejandra Pérez, Bogotá.",
    lead: "Son los dos tratamientos más conocidos de la armonización facial, pero hacen cosas muy distintas. Te explicamos cuál sirve para qué.",
    sections: [
      ["La diferencia en una frase", ["La toxina botulínica (bótox) relaja los músculos que forman las arrugas de expresión. El ácido hialurónico repone volumen y da soporte. Uno actúa sobre el movimiento; el otro, sobre la estructura."]],
      ["Cuándo se usa la toxina botulínica", ["Sirve para las líneas que aparecen al gesticular: la frente, el entrecejo y las patas de gallo. También se usa en el músculo masetero cuando hay bruxismo, y para suavizar el mentón con hoyuelos.", "Su efecto empieza a los pocos días y por lo general dura entre 3 y 6 meses."]],
      ["Cuándo se usa el ácido hialurónico", ["Sirve cuando el rostro ha perdido volumen o cuando se quiere definir el contorno: ojeras hundidas, pómulos, surcos alrededor de la boca, mentón, mandíbula y labios.", "El resultado se ve de inmediato y, según la zona y el producto, suele durar entre 6 y 18 meses."]],
      ["¿Se pueden combinar?", ["Sí, y es muy común. Por ejemplo, la toxina suaviza las líneas de la frente y el ácido hialurónico devuelve el soporte de los pómulos. Cuando se planean juntos, se habla de un plan de armonización o full face."]],
      ["Cómo saber cuál necesitas", ["Una pista sencilla: si la línea aparece solo cuando haces un gesto, suele ser un caso de toxina. Si está presente aunque tu rostro esté relajado, o si notas hundimiento, puede necesitar ácido hialurónico. En la valoración se mira tu rostro en movimiento y en reposo para decidirlo."]],
    ],
    links: ["armonizacion-facial/toxina-botulinica/", "armonizacion-facial/acido-hialuronico/", "armonizacion-facial/full-face/"],
    photo: "rino-labios-2.jpg", photo_alt: "Labios y rinomodelación con ácido hialurónico: perfil antes y después" },
  { slug: "cuanto-dura-el-acido-hialuronico",
    title: "¿Cuánto dura el ácido hialurónico en cada zona?",
    seo_title: "¿Cuánto dura el ácido hialurónico? Labios, ojeras y pómulos",
    desc: "Cuánto dura el ácido hialurónico en labios, ojeras, pómulos, mentón y mandíbula, y qué hace que dure más o menos. Guía de la Dra. Laura Alejandra Pérez, Bogotá.",
    lead: "El ácido hialurónico no es permanente: el cuerpo lo reabsorbe poco a poco. Cuánto dura depende sobre todo de la zona y del producto.",
    sections: [
      ["Duración aproximada por zona", ["Son rangos orientativos: cada persona es distinta y la Dra. te dirá qué esperar en tu caso."]],
      ["Qué hace que dure más o menos", ["La zona: donde hay más movimiento, como los labios, el producto se reabsorbe antes. El tipo de producto: los más densos, que se usan para dar soporte, suelen durar más. Tu metabolismo, el ejercicio intenso y la exposición al sol también influyen."]],
      ["¿Qué pasa cuando se reabsorbe?", ["La zona vuelve poco a poco a como estaba antes del tratamiento. No queda flácida ni peor. Si quieres mantener el resultado, se programa un retoque con menos producto que la primera vez."]],
      ["¿Se puede retirar si no me gusta?", ["Sí. El ácido hialurónico se puede disolver con una enzima llamada hialuronidasa. Es una de las razones por las que es un producto tan usado en armonización."]],
    ],
    table: [["Labios", "6 a 12 meses"], ["Ojeras", "9 a 12 meses o más"], ["Pómulos", "12 a 18 meses"], ["Mentón y mandíbula", "12 a 18 meses"], ["Surcos alrededor de la boca", "9 a 12 meses"]],
    links: ["armonizacion-facial/acido-hialuronico/", "armonizacion-facial/relleno-de-labios/", "resultados/"],
    photo: "labios-protagonistas.jpg", photo_alt: "Relleno de labios con ácido hialurónico: antes y después" },
  { slug: "cuidados-despues-del-relleno-de-labios",
    title: "Cuidados después del relleno de labios, día a día",
    seo_title: "Cuidados después del relleno de labios, día a día",
    desc: "Qué hacer y qué evitar después de un relleno de labios: inflamación, morados, ejercicio y cuándo ir al control. Guía de la Dra. Laura en Bogotá.",
    lead: "Es normal que los labios se vean más grandes los primeros días. Así es la recuperación y cómo cuidarlos para que el resultado se asiente bien.",
    sections: [
      ["Las primeras 24 horas", ["Puedes aplicar frío envuelto en una tela por ratos cortos. Evita besos fuertes, pitillos, maquillaje en los labios, ejercicio intenso, sauna y bebidas muy calientes. No masajees los labios salvo que la Dra. te lo indique."]],
      ["Del día 2 al 5", ["La inflamación es mayor al despertar y va bajando de forma progresiva. Pueden aparecer morados pequeños que se pueden cubrir con maquillaje desde el segundo día. Hidrata los labios y evita el sol directo."]],
      ["De la semana 2 a la 4", ["El producto se integra y los labios toman su forma final. Es el momento del control: se revisa el resultado y, si hace falta, se ajusta."]],
      ["Cuándo escribir de inmediato", ["Si notas dolor intenso que aumenta, la piel de los labios o de alrededor se pone blanca, morada o con manchas, o aparecen ampollas, escribe de inmediato. Son señales poco frecuentes, pero deben revisarse cuanto antes."]],
    ],
    links: ["armonizacion-facial/relleno-de-labios/", "guias/cuanto-dura-el-acido-hialuronico/", "resultados/"],
    photo: "labios-inflamacion.jpg", photo_alt: "Labios recién aplicados con la inflamación normal de los primeros días" },
]
