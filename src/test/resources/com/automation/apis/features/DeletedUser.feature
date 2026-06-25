Feature: Pruebas de API para eliminar usuarios

  Background:

    * url baseUrl

  @eliminar-usuario
  Scenario: Eliminar usuario

    * def created = call read('CreateUser.feature')
    * def username = created.createdUsername

    Given path 'user', username
    When method delete
    Then status 200
    And match response.message == username