#  Pokedex

#### Requisitos previos

Como parte de la prueba que exige mostrar pericia y experiencia en las herramientas del entorno de Apple como lo es iOS con SwiftUI, me tomé el tiempo de agregar un manejador de autenticación el cual requiere las siguientes credenciales:

Correo: test@example.com
Contraseña: 1234

#### Introducción

La aplicación de Pokedex se enfoca principalmente en optimizar los recuros de red y del dispositivo, tomando en cuenta que la API de PokeAPI no va a cambiar en el futuro próximo.

#### Herramientas utilizadas

No se utilizó ninguna librería de terceros.

* Swift Concurrency (Async/Await)
* Librerias y/o clases de Apple utilizadas:
* CoreData (Para almacenar la lista de Pokémon)
* UserDefaults (Para almacenar datos de una sola ocurrencia como es la sesión del usuario y la paginación actual)
* Network
* NWPathMonitor (Para detectar cambios en la red)
* Uso de variables de entorno para el endpoint principal

Nota: No consideré necesario utilizar Combine para este proyecto ya que el estado actual de Swift Concurrency es muy maduro para poder reemplazar el uso de Combine. Actualmente Apple alienta a los desarrolladores a dar preferencia a Swift Concurrency sobre Combine en la documentación oficial.

#### Estrategias implementadas para optimizar los recursos de red y del dispositivo:

* Paginación y carga de nuevos datos hasta llegar al final de la pantalla.
* Cacheo persistente de los datos datos remotos que nos regresa el API.
* Disminuir las llamadas a los recursos remotos dándole prioridad siempre a los datos locales.
* Manejo de vistas tipo "Lazy" para no cargar o renderizar componentes que no se encuentran visibles en pantalla.



##### Diagrama de arquitectura del manejo del repositorio de PokedexRepository dentro del ViewModel "PokedexCatalogViewModel".
![image](./assets/pokedex-diagram.png)

##### Vista de la arquitectura principal
![image](./assets/main-page.png)

#### Features adicionales

Al hacer click en un Pokémon, podemos ver sus detalles.
![image](./assets/detail-page.png)

[▶️ Ver vídeo de cómo funciona con conexión](./assets/app.mov)
[▶️ Ver vídeo de cómo funciona sin conexión](./assets/app.mov)

#### Mejoras y pendientes

* Mover la implementación del cacheo de las imagenes al componente de la tarjeta, así cuando la tarjeta aparezca en pantalla, se cachea en ese momento, así podríamos evitar descargar la imagen dos veces (AsyncImage lo descarga y aparte se decarga en background para guardarlo).

* Tener un control más refinado del cacheo del detalle de los Pokémon, actualmente lo maneja el sistema.

* Actualmente "NWPathMonitor" no funciona adecuadamente en emuladores, si se quita la conexión y se reanuda, ya no seguirá descargando más Pokémon cuando se llame la función de "getNextPokemon()".

* Mejorar la accesibilidad para poder hacer Test de Integración con UITests

* Hacer test unitarios para los repositorios y sus dependencias, así como abstraer la implementación del manejador de conexión, por el momento no lo consideré pero si tuviera que hacer un test, debería haberlo abstraido para hacer un mock
