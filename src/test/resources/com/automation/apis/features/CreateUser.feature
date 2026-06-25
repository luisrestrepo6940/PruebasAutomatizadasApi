Feature: Pruebas de API para creacion de usuarios

  Background:

    * url baseUrl
    * def userHelper = read('../data/userHelper.js')

  @crear-un-usuario
  Scenario: Crear un usuario

    * def userPayload = read('../data/user.json')
    * def newValues = userHelper()
    * def userPayload = karate.merge(userPayload, newValues)
    * def idAsString = karate.toString(userPayload.id)

    Given path 'user'
    And request userPayload
    When method post
    Then status 200
    And match response.message == idAsString

    * def createdUsername = userPayload.username
    * def createdId = userPayload.id
    * def createdPayload = userPayload