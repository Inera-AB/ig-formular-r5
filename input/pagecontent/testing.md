### Validera mot profilerna

Resurser kan valideras mot IG:n med HL7:s validator innan anslutningstest:

```
java -jar validator_cli.jar resurs.json -version 5.0 -ig inera.blankett.formular-r5
```

Exemplen i IG:n visar giltiga resurser. Se [Artefakter](artifacts.html).

### Anslutningstest

Anslutningstest görs mot Formulärtjänstens testmiljö. Formulärtjänsten validerar varje resurs mot profilerna och svarar med `OperationOutcome` om något är fel, se [Felhantering](error-handling.html).
