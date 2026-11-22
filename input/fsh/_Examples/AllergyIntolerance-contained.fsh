Instance: relatedPerson-contained-mother
InstanceOf: ILHDPRelatedPersonContained
Title: "Contained RelatedPerson - Mother"
Description: "The patient's mother as the source of allergy information."
Usage: #inline

* patient = Reference(Patient/example)
* relationship[0] = http://terminology.hl7.org/CodeSystem/v3-RoleCode#MTH "mother"


Instance: HDPAllergyIntoleranceContainedMotherExample
InstanceOf: ILHDPAllergyIntolerance
Title: "HDP AllergyIntolerance - Mother as Contained Asserter"
Description: "Example of penicillin allergy reported by the patient's mother."
Usage: #example

// HDP security
* meta.security[HDP].system = $info-buckets
* meta.security[HDP].code = #allergiesAndIntolerances
* meta.security[HDP].display = "רגישויות"

// Identifier
* identifier[0].system = "http://FHIR.org/allergy-ids"
* identifier[0].value = "ALLERGY-001"
* identifier[0].type.coding[0] = http://fhir.health.gov.il/cs/il-core-identifier-type#strong-id

// Clinical and verification status
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#active
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed

// Allergy details
* code.text = "רגישות לפניצילין"
* category[0] = #medication
* type = #allergy

// Patient
* patient = Reference(Patient/example)

// Recording
* recordedDate = "2026-11-05"
* recorder = Reference(Practitioner/example)

// The contained resource is defined above in this same file
* contained[0] = relatedPerson-contained-mother

// Reference to the contained resource (rendered as #asserter-mother)
* asserter = Reference(relatedPerson-contained-mother)
