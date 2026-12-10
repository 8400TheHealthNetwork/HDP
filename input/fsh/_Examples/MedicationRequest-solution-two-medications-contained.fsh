Alias: $SCT = http://snomed.info/sct
Alias: $UCUM = http://unitsofmeasure.org
Alias: $DAR = http://hl7.org/fhir/StructureDefinition/data-absent-reason
Alias: $IdentifierType = http://fhir.health.gov.il/cs/il-core-identifier-type
Alias: $TherapyType = http://terminology.hl7.org/CodeSystem/medicationrequest-course-of-therapy


Instance: amikacin
InstanceOf: Medication
Usage: #inline

* id = "amikacin"
* code.coding[0] = $SCT#781762001 "Amikacin (as amikacin sulfate) 250 mg/mL solution for injection"
* code.text = "Amikacin 500 mg/2 mL"


Instance: sodiumchloride
InstanceOf: Medication
Usage: #inline

* id = "sodiumchloride"
* code.coding[0] = $SCT#1172477000 "Sodium chloride 4.5 mg/mL solution for infusion"
* code.text = "Sodium Chloride 0.45%"


Instance: mixture
InstanceOf: ILCoreMedication
Usage: #inline

* id = "mixture"
* code.text = "Amikacin and Sodium Chloride mixture"
* code.coding[0].extension[$DAR].valueCode = #unknown

* ingredient[0].itemReference.reference = "#amikacin"
* ingredient[0].isActive = true
* ingredient[0].strength.numerator = 250 $UCUM#mg "milligram"
* ingredient[0].strength.denominator.value = 1

* ingredient[1].itemReference.reference = "#sodiumchloride"
* ingredient[1].isActive = false
* ingredient[1].strength.numerator = 500 $UCUM#mL "milliliter"
* ingredient[1].strength.denominator.value = 1


Instance: med-request-solution-two-medications-contained
InstanceOf: ILHDPMedicationRequest
Usage: #example

* id = "med-request-solution-two-medications-contained"

* meta.lastUpdated = "2026-12-07T10:00:00+02:00"

* identifier[0].system = "http://hospital.example.il/identifiers/medication-request"
* identifier[0].value = "MR-123456"
* identifier[0].type = $IdentifierType#strong-id

* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Amikacin 250 mg in 500 mL Sodium Chloride 0.45% IV at 40 mL/h over 12.5 hours</div>"

* status = #active
* intent = #order
* authoredOn = "2026-12-07"
* requester.reference = "Practitioner/example"
* courseOfTherapyType = $TherapyType#acute

* contained[0] = amikacin
* contained[1] = sodiumchloride
* contained[2] = mixture

* medicationReference.reference = "#mixture"
* subject.reference = "Patient/example"

* dosageInstruction[0].text = "Amikacin 250 mg in 500 mL Sodium Chloride 0.45% IV at 40 mL/h over 12.5 hours"

* dosageInstruction[0].route = $SCT#47625008 "Intravenous route"

* dosageInstruction[0].timing.repeat.count = 1
* dosageInstruction[0].timing.repeat.duration = 12.5
* dosageInstruction[0].timing.repeat.durationUnit = #h

* dosageInstruction[0].doseAndRate[0].doseQuantity = 500 $UCUM#mL "milliliter"
* dosageInstruction[0].doseAndRate[0].rateQuantity = 40 $UCUM#mL/h "milliliter per hour"