Instance: oncology-oxaliplatin-cyclic-example
InstanceOf: ILHDPMedicationRequest
Title: "Oxaliplatin order as part of a cyclical FOLFOX regimen"
Description: "Example of an oxaliplatin medication request in cycle 3 of a 12-cycle FOLFOX regimen."
Usage: #example

* meta.profile = "http://hdp.fhir.health.gov.il/StructureDefinition/il-hdp-medication-request"
* meta.security[HDP].system = $info-buckets
* meta.security[HDP].code = #medications
* meta.security[HDP].display = "תרופות"

* identifier.type = http://fhir.health.gov.il/cs/il-core-identifier-type#strong-id
* identifier.system = "http://fhir.health.gov.il/identifier/medication-request"
* identifier.value = "oncology-oxaliplatin-cyclic-example"

* status = #active
* intent = #order
* subject = Reference(Patient/patient-israeli)
* requester = Reference(Practitioner/practitioner-hdp-ward-a-md)
* authoredOn = "2026-12-08"
* medicationCodeableConcept.text = "Oxaliplatin"
* courseOfTherapyType.coding = http://fhir.health.gov.il/cs/il-core-medication-course-of-therapy-type#cyclic "Cyclical therapy"

* dosageInstruction.text = "Oxaliplatin as prescribed for cycle 3 of the FOLFOX regimen, administered intravenously"
* dosageInstruction.route.coding = http://snomed.info/sct#47625008 "Intravenous route"
* dosageInstruction.doseAndRate.doseQuantity.extension[+].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* dosageInstruction.doseAndRate.doseQuantity.extension[=].valueCode = #unknown

* extension[+].url = "http://fhir.health.gov.il/StructureDefinition/ext-medication-regimen"
* extension[=].extension[+].url = "protocolName"
* extension[=].extension[=].valueString = "FOLFOX"
* extension[=].extension[+].url = "totalCycles"
* extension[=].extension[=].valuePositiveInt = 12
* extension[=].extension[+].url = "currentCycleNumber"
* extension[=].extension[=].valuePositiveInt = 3
* extension[=].extension[+].url = "durationBetweenCycles"
* extension[=].extension[=].valueDuration.value = 14
* extension[=].extension[=].valueDuration.unit = "days"
* extension[=].extension[=].valueDuration.system = "http://unitsofmeasure.org"
* extension[=].extension[=].valueDuration.code = #d
