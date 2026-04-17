import '../models/article.dart';

final List<Article> demoArticles = [
  Article(
    id: '1',
    title: 'Congreso aprueba reformas al sistema de justicia',
    excerpt:
        'Las reformas incluyen cambios en la selección de magistrados y fortalecimiento de la independencia judicial.',
    body: '''Las reformas aprobadas por el Congreso de la República representan uno de los cambios más significativos al sistema de justicia guatemalteco en las últimas dos décadas.

Entre los puntos más relevantes se encuentran la modificación del proceso de selección de magistrados de la Corte Suprema de Justicia y las Cortes de Apelaciones, buscando mayor transparencia y meritocracia en el proceso.

El diputado ponente de la iniciativa explicó que las reformas también incluyen mecanismos de evaluación del desempeño judicial y la creación de un órgano independiente de supervisión que velará por la integridad del sistema.

Organizaciones de la sociedad civil han expresado su apoyo condicionado, señalando que la implementación será clave para determinar el verdadero impacto de estas reformas en el acceso a la justicia para todos los guatemaltecos.''',
    imageUrl: 'https://picsum.photos/seed/congreso-gt/800/450',
    categoryId: 'politica',
    author: 'María Elena López',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=maria',
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
    readTimeMinutes: 5,
    isBreaking: true,
  ),
  Article(
    id: '2',
    title: 'Guatemala registra récord en exportaciones agrícolas en 2026',
    excerpt:
        'El sector agrícola superó los \$5,000 millones en exportaciones, impulsado por café, cardamomo y banano.',
    body: '''Guatemala ha alcanzado un hito histórico al superar los \$5,000 millones en exportaciones agrícolas durante el primer semestre de 2026, consolidándose como uno de los principales productores agrícolas de Centroamérica.

El café guatemalteco continúa siendo el producto estrella, con un incremento del 15% respecto al año anterior. Los cafés de especialidad de regiones como Antigua Guatemala, Huehuetenango y Cobán han ganado reconocimiento internacional.

El cardamomo mantiene a Guatemala como el mayor exportador mundial del producto, mientras que las exportaciones de banano y palma africana también mostraron crecimiento sostenido.

El Ministerio de Agricultura destacó que la diversificación hacia productos no tradicionales como aguacate Hass, berries y vegetales orientales ha contribuido significativamente a estos resultados.''',
    imageUrl: 'https://picsum.photos/seed/agro-gt/800/450',
    categoryId: 'nacionales',
    author: 'Carlos Mendoza',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=carlos',
    publishedAt: DateTime.now().subtract(const Duration(hours: 4)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '3',
    title: 'Comunicaciones FC avanza a semifinales de Liga Concacaf',
    excerpt:
        'El equipo crema venció 2-1 al Saprissa en el Estadio Doroteo Guamuch Flores ante más de 20,000 aficionados.',
    body: '''En una noche mágica en el Estadio Doroteo Guamuch Flores, Comunicaciones FC logró una victoria histórica 2-1 sobre el Deportivo Saprissa de Costa Rica, asegurando su pase a las semifinales de la Liga Concacaf.

Los goles del equipo crema fueron obra de José Carlos Martínez al minuto 23 con un potente remate desde fuera del área, y de Óscar Santis al 67' con un cabezazo en un tiro de esquina perfectamente ejecutado.

El técnico del equipo destacó la entrega de los jugadores y el apoyo incondicional de la afición que llenó el estadio. "Esta clasificación es para toda Guatemala", declaró en conferencia de prensa.

En las semifinales, Comunicaciones enfrentará al ganador de la serie entre Club América y Alianza FC.''',
    imageUrl: 'https://picsum.photos/seed/comunicaciones/800/450',
    categoryId: 'deportes',
    author: 'Roberto Cifuentes',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=roberto',
    publishedAt: DateTime.now().subtract(const Duration(hours: 6)),
    readTimeMinutes: 3,
  ),
  Article(
    id: '4',
    title: 'Quetzal se fortalece: tipo de cambio llega a Q7.65 por dólar',
    excerpt:
        'El Banguat atribuye la estabilidad a las remesas familiares y el crecimiento de las exportaciones.',
    body: '''El quetzal guatemalteco ha mostrado una notable fortaleza frente al dólar estadounidense, alcanzando un tipo de cambio de Q7.65, el nivel más favorable en los últimos 18 meses.

El Banco de Guatemala (Banguat) atribuye esta tendencia a varios factores: el flujo sostenido de remesas familiares que superaron los \$2,800 millones en lo que va del año, el crecimiento de las exportaciones agrícolas y manufactureras, y la estabilidad macroeconómica general del país.

Analistas del sector financiero señalan que la política monetaria prudente del Banguat ha sido clave para mantener la inflación bajo control, actualmente en 3.8%, dentro del rango meta establecido.

Sin embargo, algunos economistas advierten que un quetzal demasiado fuerte podría afectar la competitividad de las exportaciones guatemaltecas en los mercados internacionales.''',
    imageUrl: 'https://picsum.photos/seed/economia-gt/800/450',
    categoryId: 'economia',
    author: 'Ana Lucía Reyes',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=analucia',
    publishedAt: DateTime.now().subtract(const Duration(hours: 8)),
    readTimeMinutes: 5,
  ),
  Article(
    id: '5',
    title: 'El futuro digital de los medios en Centroamérica',
    excerpt:
        'La transformación digital ya no es opcional para los medios de comunicación de la región.',
    body: '''La industria de medios en Centroamérica enfrenta una encrucijada histórica. La migración de audiencias hacia plataformas digitales, acelerada durante los últimos años, ha obligado a los medios tradicionales a repensar completamente sus modelos de negocio.

En Guatemala, Prensa Libre lidera esta transformación con una estrategia digital integral que incluye el desarrollo de aplicaciones nativas, newsletters personalizados y modelos de suscripción digital inspirados en casos de éxito como The New York Times.

La clave del éxito radica en ofrecer contenido de calidad que justifique la suscripción. Los lectores están dispuestos a pagar por periodismo riguroso, investigativo y relevante para sus vidas.

El reto para los medios centroamericanos es doble: deben competir con plataformas globales por la atención de los usuarios, al tiempo que mantienen su relevancia como fuentes confiables de información local y regional.''',
    imageUrl: 'https://picsum.photos/seed/medios-digital/800/450',
    categoryId: 'opinion',
    author: 'Dr. Fernando Morales',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=fernando',
    publishedAt: DateTime.now().subtract(const Duration(hours: 10)),
    readTimeMinutes: 6,
  ),
  Article(
    id: '6',
    title: 'Cumbre Centroamericana aborda migración y seguridad regional',
    excerpt:
        'Presidentes del SICA se reunieron en San Salvador para discutir estrategias conjuntas.',
    body: '''Los presidentes de los países miembros del Sistema de la Integración Centroamericana (SICA) se reunieron en San Salvador para abordar los temas más urgentes de la región: migración, seguridad y desarrollo económico.

Durante la cumbre, se firmaron acuerdos de cooperación en materia de seguridad fronteriza y programas de desarrollo económico orientados a reducir las causas estructurales de la migración.

El presidente de Guatemala destacó la importancia de crear oportunidades de empleo y educación para los jóvenes centroamericanos como la estrategia más efectiva para reducir los flujos migratorios.

Los mandatarios también discutieron la creación de un corredor comercial centroamericano que facilite el libre comercio entre los países de la región.''',
    imageUrl: 'https://picsum.photos/seed/sica-cumbre/800/450',
    categoryId: 'internacional',
    author: 'Patricia Hernández',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=patricia',
    publishedAt: DateTime.now().subtract(const Duration(hours: 12)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '7',
    title: 'Inauguran nuevo hospital regional en Quetzaltenango',
    excerpt:
        'Con capacidad para 200 camas, el centro médico atenderá a más de 500,000 habitantes de la región occidental.',
    body: '''El presidente de la República inauguró el nuevo Hospital Regional de Quetzaltenango, una obra que representa una inversión de más de Q800 millones y que beneficiará a más de medio millón de habitantes del occidente del país.

El moderno centro médico cuenta con 200 camas, 8 quirófanos, unidad de cuidados intensivos, emergencia las 24 horas y equipamiento de última generación para diagnóstico por imagen.

El Ministerio de Salud indicó que el hospital también servirá como centro de formación para médicos y enfermeros, en alianza con la Universidad de San Carlos de Guatemala.

Los vecinos de Quetzaltenango y departamentos aledaños ya no tendrán que trasladarse a la capital para recibir atención médica especializada.''',
    imageUrl: 'https://picsum.photos/seed/hospital-xela/800/450',
    categoryId: 'nacionales',
    author: 'Luis García',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=luis',
    publishedAt: DateTime.now().subtract(const Duration(hours: 14)),
    readTimeMinutes: 3,
  ),
  Article(
    id: '8',
    title: 'Selección Nacional se prepara para eliminatorias mundialistas',
    excerpt:
        'Hugo Pérez convocó a 26 jugadores para los partidos clasificatorios rumbo al Mundial 2026.',
    body: '''El director técnico de la Selección Nacional de Guatemala, Hugo Pérez, dio a conocer la lista de 26 jugadores convocados para la próxima fecha doble de las eliminatorias mundialistas de Concacaf.

La convocatoria incluye a varios jugadores que militan en ligas internacionales, así como a las figuras destacadas de la Liga Nacional. Guatemala enfrentará a Honduras en el Estadio Doroteo Guamuch Flores y visitará a Canadá en Toronto.

"Estamos en un momento crucial. Cada punto es vital para mantener nuestras aspiraciones de clasificar al Mundial", expresó Pérez en conferencia de prensa.

La afición guatemalteca mantiene la ilusión de ver a la Selección en una Copa del Mundo por primera vez en su historia, un sueño que cada vez se siente más cercano.''',
    imageUrl: 'https://picsum.photos/seed/seleccion-gt/800/450',
    categoryId: 'deportes',
    author: 'Roberto Cifuentes',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=roberto',
    publishedAt: DateTime.now().subtract(const Duration(hours: 16)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '9',
    title: 'Guatemala avanza en conectividad: 5G llega a la capital',
    excerpt:
        'Tigo y Claro anunciaron la activación de antenas 5G en zonas estratégicas de la Ciudad de Guatemala.',
    body: '''La Ciudad de Guatemala se convierte en una de las primeras capitales centroamericanas en contar con cobertura 5G comercial, tras el anuncio conjunto de Tigo y Claro sobre la activación de sus redes de quinta generación.

La cobertura inicial se concentra en zonas comerciales y financieras como la zona 10, zona 14, zona 15 y Cayalá, con planes de expansión a otras áreas metropolitanas durante el próximo año.

Las velocidades promedio reportadas alcanzan los 500 Mbps de descarga, un salto significativo respecto a las redes 4G actuales. Esto abre oportunidades para aplicaciones de telemedicina, educación a distancia y negocios digitales.

La Superintendencia de Telecomunicaciones (SIT) indicó que el espectro fue asignado mediante un proceso transparente y competitivo que garantiza la cobertura progresiva en todo el territorio nacional.''',
    imageUrl: 'https://picsum.photos/seed/5g-guatemala/800/450',
    categoryId: 'tecnologia',
    author: 'Diego Ramírez',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=diego',
    publishedAt: DateTime.now().subtract(const Duration(hours: 18)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '10',
    title: 'Festival de Antigua Guatemala celebra su edición número 50',
    excerpt:
        'Miles de visitantes recorren las calles empedradas disfrutando de arte, música y gastronomía.',
    body: '''El Festival Cultural de Antigua Guatemala celebra su edición número 50 con una programación que incluye más de 200 eventos artísticos distribuidos en las calles, plazas e iglesias de la ciudad colonial.

Artistas nacionales e internacionales participan en exposiciones de arte, conciertos de marimba y música contemporánea, presentaciones de danza, teatro callejero y una feria gastronómica que destaca la riqueza culinaria guatemalteca.

El evento se ha convertido en uno de los festivales culturales más importantes de Centroamérica, atrayendo a más de 50,000 visitantes nacionales y extranjeros durante sus diez días de duración.

La UNESCO reconoció al festival como un ejemplo de preservación del patrimonio cultural inmaterial, destacando la forma en que integra tradiciones ancestrales con expresiones artísticas contemporáneas.''',
    imageUrl: 'https://picsum.photos/seed/antigua-fest/800/450',
    categoryId: 'cultura',
    author: 'Sofía Castillo',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=sofia',
    publishedAt: DateTime.now().subtract(const Duration(hours: 20)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '11',
    title: 'Emprendedores guatemaltecos destacan en feria tecnológica regional',
    excerpt:
        'Startups nacionales presentaron soluciones innovadoras en fintech, agritech y edtech.',
    body: '''Diez startups guatemaltecas participaron en la Feria Tecnológica Centroamericana, presentando soluciones innovadoras que llamaron la atención de inversores internacionales.

Entre los proyectos más destacados se encuentra una plataforma fintech que facilita micropréstamos para agricultores del altiplano, una aplicación de edtech que enseña idiomas mayas de forma interactiva, y un sistema de monitoreo agrícola basado en inteligencia artificial.

El ecosistema emprendedor guatemalteco ha crecido significativamente en los últimos años, impulsado por aceleradoras locales y el interés creciente de fondos de inversión regionales.

Los organizadores del evento destacaron que Guatemala tiene el potencial de convertirse en un hub tecnológico centroamericano, gracias a su población joven y la creciente adopción de tecnología digital.''',
    imageUrl: 'https://picsum.photos/seed/tech-gt/800/450',
    categoryId: 'tecnologia',
    author: 'Diego Ramírez',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=diego',
    publishedAt: DateTime.now().subtract(const Duration(hours: 22)),
    readTimeMinutes: 5,
  ),
  Article(
    id: '12',
    title: 'Municipalidad invierte en ciclovías para la Ciudad de Guatemala',
    excerpt:
        'El proyecto contempla 25 kilómetros de ciclovías conectando zonas clave de la capital.',
    body: '''La Municipalidad de Guatemala anunció un ambicioso proyecto de movilidad urbana que incluye la construcción de 25 kilómetros de ciclovías protegidas que conectarán las principales zonas de la ciudad.

El proyecto, con una inversión de Q150 millones, contempla la construcción de carriles exclusivos para bicicletas en las avenidas principales, estaciones de bicicletas compartidas y señalización especializada.

La primera fase conectará la zona 1 con la zona 10 a través de la Avenida La Reforma, una de las arterias viales más importantes de la capital. Se espera que esta infraestructura incentive el uso de la bicicleta como medio de transporte alternativo.

Organizaciones ambientalistas aplaudieron la iniciativa, señalando que contribuirá a reducir la contaminación y el congestionamiento vehicular que afecta a millones de capitalinos.''',
    imageUrl: 'https://picsum.photos/seed/ciclovias-gt/800/450',
    categoryId: 'nacionales',
    author: 'María Elena López',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=maria',
    publishedAt: DateTime.now().subtract(const Duration(hours: 24)),
    readTimeMinutes: 3,
  ),
  Article(
    id: '13',
    title: 'Banco de Guatemala mantiene tasa líder en 5%',
    excerpt:
        'La Junta Monetaria decidió mantener la tasa de interés líder, buscando equilibrio entre crecimiento e inflación.',
    body: '''La Junta Monetaria del Banco de Guatemala decidió mantener la tasa de interés líder de la política monetaria en 5.00%, en línea con las expectativas del mercado.

La decisión busca mantener el equilibrio entre el crecimiento económico y el control de la inflación, que se ubica en 3.8%, dentro del rango meta de 4% ± 1 punto porcentual.

El presidente del Banguat explicó que los indicadores económicos muestran un crecimiento sostenido del PIB cercano al 3.5%, impulsado por el consumo interno, las remesas familiares y la inversión privada.

Los analistas del sector financiero anticipan que la tasa podría ajustarse en el segundo semestre del año, dependiendo del comportamiento de los precios internacionales del petróleo y los alimentos.''',
    imageUrl: 'https://picsum.photos/seed/banguat/800/450',
    categoryId: 'economia',
    author: 'Ana Lucía Reyes',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=analucia',
    publishedAt: DateTime.now().subtract(const Duration(hours: 26)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '14',
    title: 'Guatemala y Corea del Sur firman acuerdo de cooperación educativa',
    excerpt:
        'El convenio incluye becas para estudiantes guatemaltecos y programas de intercambio académico.',
    body: '''Los gobiernos de Guatemala y Corea del Sur firmaron un acuerdo de cooperación educativa que beneficiará a cientos de estudiantes y profesionales guatemaltecos en los próximos cinco años.

El convenio contempla la otorgación de 50 becas anuales para estudios de posgrado en universidades surcoreanas, programas de intercambio para docentes universitarios y asistencia técnica para el fortalecimiento del sistema educativo nacional.

Además, se establecerá un centro de idioma coreano en la Universidad de San Carlos de Guatemala, facilitando el aprendizaje del idioma y la cultura coreana entre los jóvenes guatemaltecos.

El embajador de Corea del Sur destacó el potencial de la juventud guatemalteca y expresó el compromiso de su país con el desarrollo educativo de la región centroamericana.''',
    imageUrl: 'https://picsum.photos/seed/corea-gt/800/450',
    categoryId: 'internacional',
    author: 'Patricia Hernández',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=patricia',
    publishedAt: DateTime.now().subtract(const Duration(hours: 28)),
    readTimeMinutes: 4,
  ),
  Article(
    id: '15',
    title: 'Descubren nueva especie de orquídea en Petén',
    excerpt:
        'Biólogos guatemaltecos identificaron una orquídea endémica en la Reserva de la Biósfera Maya.',
    body: '''Un equipo de biólogos del Centro de Estudios Conservacionistas (CECON) de la Universidad de San Carlos de Guatemala ha descubierto una nueva especie de orquídea en la Reserva de la Biósfera Maya, en el departamento de Petén.

La especie, provisionalmente denominada Epidendrum petenensis, presenta características únicas que la distinguen de todas las orquídeas conocidas en Centroamérica. Su flor de color púrpura intenso con vetas doradas la hace especialmente llamativa.

Guatemala es reconocida como uno de los países con mayor diversidad de orquídeas en el mundo, con más de 800 especies registradas. Este descubrimiento eleva aún más la importancia de la conservación de los bosques tropicales del país.

Los investigadores publicarán sus hallazgos en la revista internacional Botanical Journal, contribuyendo al conocimiento científico de la biodiversidad guatemalteca.''',
    imageUrl: 'https://picsum.photos/seed/orquidea-peten/800/450',
    categoryId: 'ciencia',
    author: 'Dr. Fernando Morales',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=fernando',
    publishedAt: DateTime.now().subtract(const Duration(hours: 30)),
    readTimeMinutes: 5,
  ),
  Article(
    id: '16',
    title: 'Turismo en Tikal rompe récord de visitantes',
    excerpt:
        'El Parque Nacional Tikal recibió más de 100,000 visitantes en el primer bimestre del año.',
    body: '''El Parque Nacional Tikal, joya arqueológica de la civilización maya y Patrimonio de la Humanidad, registró un récord histórico de visitantes durante los primeros dos meses de 2026, superando las 100,000 personas.

El Instituto Guatemalteco de Turismo (INGUAT) atribuyó el incremento a las campañas de promoción internacional y la mejora en la infraestructura turística de Petén, incluyendo nuevos vuelos directos desde Ciudad de México y Cancún.

Los visitantes pueden disfrutar de nuevas experiencias como recorridos nocturnos por las ruinas, observación de fauna silvestre y programas de arqueología participativa que permiten conocer de cerca el trabajo de los investigadores.

El director del parque enfatizó que el turismo sostenible es fundamental para financiar la conservación del sitio y beneficiar a las comunidades locales.''',
    imageUrl: 'https://picsum.photos/seed/tikal-gt/800/450',
    categoryId: 'cultura',
    author: 'Sofía Castillo',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=sofia',
    publishedAt: DateTime.now().subtract(const Duration(hours: 32)),
    readTimeMinutes: 4,
  ),
];
