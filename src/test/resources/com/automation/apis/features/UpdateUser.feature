Feature: Pruebas de API para actualizar usuarios

  Background:

    * url baseUrl
    * def userHelper = read('../data/userHelper.js')

  @actualizar-usuario
  Scenario: Actualizar usuario

    * def created = call read('CreateUser.feature')
    * def updatePayload = created.createdPayload
    * def newValues = userHelper(updatePayload)
    * def updatePayload = karate.merge(updatePayload, newValues)
    * def id = updatePayload.id
    * def username = created.createdUsername

    Given path 'user', username
    And request updatePayload
    When method put
    Then status 200
    And match response.message == karate.toString(id)

    * def id = id
    * def username = username
    * def firstName = updatePayload.firstName
    * def lastName = updatePayload.lastName
    * def email = updatePayload.email