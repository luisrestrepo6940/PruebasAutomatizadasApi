Feature: Pruebas de API para consulta de usuarios creados

  Background:

    * url baseUrl

  @consultar-usuario-creado
  Scenario: Consultar usuario creado

    * def created = call read('CreateUser.feature')
    * def username = created.createdUsername
    * def id = created.createdId

    Given path 'user', username
    When method get
    Then status 200
    And match response.username == username
    And match response.id == id