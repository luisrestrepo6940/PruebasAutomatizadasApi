Feature: Pruebas de API para consulta de usuarios actualizados

  Background:

    * url baseUrl

  @consultar-usuario-actualizado
  Scenario: Consultar usuario actualizado

    * def updated = call read('UpdateUser.feature')

    Given path 'user', updated.username
    When method get
    Then status 200
    And match response contains
      """
      {
        id: '#(updated.id)',
        username: '#(updated.username)',
        firstName: '#(updated.firstName)',
        lastName: '#(updated.lastName)',
        email: '#(updated.email)'
      }
      """