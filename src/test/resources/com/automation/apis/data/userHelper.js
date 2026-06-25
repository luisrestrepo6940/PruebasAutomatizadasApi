function(existingData) {
    var Faker = Java.type('net.datafaker.Faker');
    var faker = new Faker();
    if (existingData == null) {
        var id = faker.number().numberBetween(3000000000, 9000000000);
        var firstName = faker.name().firstName();
        var time = java.lang.System.currentTimeMillis();
        return {
            "id": id,
            "username": faker.name().username() + "_" + time,
            "firstName": firstName,
            "lastName": faker.name().lastName(),
            "email": faker.internet().emailAddress(),
            "password": firstName + id,
            "phone": faker.phoneNumber().phoneNumber(),
            "userStatus": faker.number().numberBetween(1, 100)
        };
    }
    return {
        "firstName": faker.name().firstName(),
        "lastName": faker.name().lastName(),
        "email": faker.internet().emailAddress()
    };
}