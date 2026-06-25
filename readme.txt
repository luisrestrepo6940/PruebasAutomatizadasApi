Proyecto de pruebas automatizadas API para crear un usuario, buscar un usuario, actualizar el nombre y el correo de un usuario, buscar el usuario actualizado y eliminar un usuario en el sitio web https://petstore.swagger.io

Paso a paso para su clonado y configuración en local

Clone el repositorio usando la siguiente instrucción en el destino deseado de su equipo de computo: git clone https://github.com/luisrestrepo6940/PruebasAutomatizadasApi.git

1. Proceda a abrir el repositorio con IDE preferido. Se recomienda usar IntelliJ IDEA.
2. Diríjase y elija en el menú Files -> Settings -> Build, Execution, Deployment -> Build Tools -> Gradle -> Gradle JVM: Project SDK correto-21. Para aplicar la configuración presione el botón Apply.
3. Diríjase y elija en el menú Files -> Settings -> Build, Execution, Deployment -> Compiler -> Java Compiler -> Project bytecode versión: 21. Para aplicar la configuración presione el botón Apply.
4. Diríjase y elija en el menú Files -> Project Structure -> Project Settings -> Project -> SDK: corretto-21 Amazon Corretto versión 21...Para aplicar la configuración presione el botón Apply.
5. Diríjase y elija en el menú Files -> Project Structure -> Project Settings -> Project -> Languaje level: SDK default. Para aplicar la configuración presione el botón Apply.
6. Diríjase y elija en el menú Files -> Project Structure -> Platform Settings -> + (adicionar) -> corretto-21. Evidenciar que Name: corretto-21 y que la ruta  incluida en JDK home path: ...\.jdks\corretto-21... contenga la versión 21 de corretto.Para aplicar la configuración presione el botón Apply.

Paso a paso para su ejecución en local

Ejecución con test runner RunnerApiTest.java generando el karate-reports en la ruta build/karate-reports/  -> cuando se ejecuta uno o varios test: karate-summary.html o cuando se ejecuto un solo test: com.automation.apis.features.NombreFeature.html (ejemplo: com.automation.apis.features.CreateUser.html)

1. Busque el test runner en la ruta src/test/java/com/automation/apis/runners/
2. Haga clic derecho sobre el test runner en mención.
3. Elija la opción Run 'RunnerApiTest' del menú contextual que se despliega en pantalla.
4. Detenga la ejecución presione el botón Stop 'RunnerApiTest'.
5. Haga clic izquierdo sobre Selector de configuraciones de ejecución/depuración(Run/Debug Configuration Selector) y elija la opción Edit Configurations... del menú contextual que se despliega en pantalla.
6. Evidencie que el campo Run contiene :test --tests "com.automation.apis.runners.RunnerApiTest"
7. Haga clic izquierdo sobre Modify Options y en el apartado Java elija Add VM Options.
8. En el campo VM options ingrese -Dkarate.tags=@crear-un-usuario para ejecutar solo los test del feature que contiene el tag que se muestra. Otros tag que se pueden usar son: @consultar-usuario-creado, @consultar-usuario-actualizado, @actualizar-usuario, @eliminar-usuario.
9. Si se desea ejecutar todos los test, se debe omitir la ejecución del paso anterior (paso 8)
10. Para aplicar la configuración presione el botón Apply y luego OK.
11. Lance el test runner haciendo clic sobre el botón Run 'RunnerApiTest'
12. Espere a que finalice la  ejecución y busque el karate-reports en la ruta build/karate-reports/ de acuerdo a la nomenclatura mencionada.
13. Haga clic sobre el archivo karate-summary.html o com.automation.apis.features.NombreFeature.html y elija el aplicativo con el cuál lo quiere visualizar.

Ejecución por consola gradle generando reporte el karate-reports en la ruta build/karate-reports/  -> cuando se ejecuta uno o varios test: karate-summary.html o cuando se ejecuto un solo test: com.automation.apis.features.NombreFeature.html (ejemplo: com.automation.apis.features.CreateUser.html):

1. Diríjase a la barra de herramientas o pestaña de Gradle (Gradle Tool Window).
2. Seleccione la opción Execute Gradle Task.
3. Para ejecutar solo un feature, en la consola Run Anything limpie el campo e ingrese solo una de las siguientes opciones y presione enter:

   Crear usuario -> gradle test -Dkarate.tags= @crear-un-usuario
   Consultar usuario creado -> gradle test -Dkarate.tags=@consultar-usuario-creado
   Consultar usuario actualizado -> gradle test -Dkarate.tags=@consultar-usuario-actualizado
   Actualizar usuario -> gradle test -Dkarate.tags=@actualizar-usuario
   Eliminar usuario -> gradle test -Dkarate.tags=@eliminar-usuario

4. Si se desea ejecutar todos los test, se debe omitir la ejecución del paso anterior (paso 3), y  en la consola Run Anything limpie el campo e ingrese: gradle test
5. Espere a que finalice la  ejecución y busque el karate-reports en la ruta build/karate-reports/ de acuerdo a la nomenclatura mencionada.
6. Haga clic sobre el archivo karate-summary.html o com.automation.apis.features.NombreFeature.html y elija el aplicativo con el cuál lo quiere visualizar.