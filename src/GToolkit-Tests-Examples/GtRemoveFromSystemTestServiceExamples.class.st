"
I am examples of {{gtClass:GtRemoveFromSystemTestService}}.
"
Class {
	#name : #GtRemoveFromSystemTestServiceExamples,
	#superclass : #Object,
	#category : #'GToolkit-Tests-Examples-Execution Services'
}

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> alreadyRemovedMethodAndTagAreSkipped [
	"A method and a package tag removed by the example itself are not removed again"

	<gtExample>
	| aPackageName aClassName aClass aMethod aPackage aTag |
	aPackageName := self temporaryName.
	aClassName := self temporaryName.
	self
		runManaged: [ aPackage := Smalltalk packageOrganizer ensurePackage: aPackageName.
			aTag := aPackage ensureTag: 'Tag'.
			aClass := (Object << aClassName)
					package: aPackageName;
					install.
			aClass compile: 'one ^ 1'.
			aMethod := aClass >> #one.
			GtRemoveFromSystemTestService registerPackage: aPackage.
			GtRemoveFromSystemTestService registerPackageTag: aTag.
			GtRemoveFromSystemTestService registerClass: aClass.
			GtRemoveFromSystemTestService registerMethod: aMethod.
			aMethod removeFromSystem.
			aTag removeFromSystem ].

	self assert: (Smalltalk globals includesKey: aClassName) not.
	self assert: (Smalltalk packageOrganizer includesPackageNamed: aPackageName) not.
	^ aPackageName
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> alreadyRemovedObjectsAreSkippedSilently [
	"A class removed by the example itself and an object that reports being removed are not removed again"

	<gtExample>
	| aPackageName aClassName aClass aLog |
	aPackageName := self temporaryName.
	aClassName := self temporaryName.
	aLog := OrderedCollection new.
	self
		runManaged: [ aClass := (Object << aClassName)
					package: aPackageName;
					install.
			GtRemoveFromSystemTestService
				registerPackage: (Smalltalk packageOrganizer packageNamed: aPackageName).
			GtRemoveFromSystemTestService registerClass: aClass.
			GtRemoveFromSystemTestService
				register: 1
				removeWith: [ :each | aLog add: each ]
				checkRemoved: [ :each | true ].
			aClass removeFromSystem ].

	self assert: aLog isEmpty.
	self assert: (Smalltalk globals includesKey: aClassName) not.
	self assert: (Smalltalk packageOrganizer includesPackageNamed: aPackageName) not.
	^ aLog
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> defaultEnvironmentKeepsObjects [
	"Outside of a test environment nothing is registered"

	<gtExample>
	| anObject |
	DefaultExecutionEnvironment
		beActiveDuring: [ anObject := GtRemoveFromSystemTestService
					register: Object new
					removeWith: [ :each | self error: 'Must not be removed' ]
					checkRemoved: [ :each | false ] ].

	self assert: anObject isNotNil.
	^ anObject
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> failingRemovalDoesNotStopOthers [
	"An error while removing one object does not prevent the removal of the others"

	<gtExample>
	| aLog |
	aLog := OrderedCollection new.
	self
		runManaged: [ GtRemoveFromSystemTestService
				register: 1
				removeWith: [ :each | aLog add: each ]
				checkRemoved: [ :each | false ].
			GtRemoveFromSystemTestService
				register: 2
				removeWith: [ :each | Error signal: 'Expected failure' ]
				checkRemoved: [ :each | false ].
			GtRemoveFromSystemTestService
				register: 3
				removeWith: [ :each | aLog add: each ]
				checkRemoved: [ :each | false ] ].

	self assert: aLog asArray equals: #(3 1).
	^ aLog
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> managedRunRemovesAdaptedObject [
	"An object that is not a class, method, package or package tag is removed through explicit blocks"

	<gtExample>
	| aCollection |
	aCollection := OrderedCollection with: #kept.
	self
		runManaged: [ GtRemoveFromSystemTestService
				register: aCollection
				removeWith: [ :each | each removeAll ]
				checkRemoved: [ :each | each isEmpty ].

			self assert: aCollection size equals: 1 ].

	self assert: aCollection isEmpty.
	^ aCollection
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> managedRunRemovesDirectObjects [
	"A class, a method and a package registered directly are removed when the run is cleaned up"

	<gtExample>
	| aPackageName aClassName aClass aMethod aPackage |
	aPackageName := self temporaryName.
	aClassName := self temporaryName.
	self
		runManaged: [ aClass := (Object << aClassName)
					package: aPackageName;
					install.
			aPackage := Smalltalk packageOrganizer packageNamed: aPackageName.
			aClass compile: 'one ^ 1'.
			aMethod := aClass >> #one.
			GtRemoveFromSystemTestService registerPackage: aPackage.
			GtRemoveFromSystemTestService registerClass: aClass.
			GtRemoveFromSystemTestService registerMethod: aMethod.

			self assert: (Smalltalk globals includesKey: aClassName).
			self assert: (Smalltalk packageOrganizer includesPackageNamed: aPackageName) ].

	self assert: (Smalltalk globals includesKey: aClassName) not.
	self assert: (Smalltalk packageOrganizer includesPackageNamed: aPackageName) not.
	^ aClassName
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> managedRunRemovesPackageTag [
	"A package tag and its package registered directly are removed when the run is cleaned up"

	<gtExample>
	| aPackageName aPackage aTag |
	aPackageName := self temporaryName.
	self
		runManaged: [ aPackage := Smalltalk packageOrganizer ensurePackage: aPackageName.
			aTag := aPackage ensureTag: 'Tag'.
			GtRemoveFromSystemTestService registerPackage: aPackage.
			GtRemoveFromSystemTestService registerPackageTag: aTag.

			self assert: (aPackage tags includes: aTag) ].

	self assert: (aPackage tags includes: aTag) not.
	self assert: (Smalltalk packageOrganizer includesPackageNamed: aPackageName) not.
	^ aPackageName
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> removalIsInReverseRegistrationOrder [
	"Objects are removed in the reverse order of their registration"

	<gtExample>
	| aLog |
	aLog := OrderedCollection new.
	self
		runManaged: [ #(1 2 3)
				do: [ :each | 
					GtRemoveFromSystemTestService
						register: each
						removeWith: [ :anItem | aLog add: anItem ]
						checkRemoved: [ :anItem | false ] ] ].

	self assert: aLog asArray equals: #(3 2 1).
	^ aLog
]

{ #category : #support }
GtRemoveFromSystemTestServiceExamples >> runManaged: aBlock [
	"Evaluate aBlock in a managed run with a test environment and clean up at its end.
	The test environment has no test case that could declare logging with Epicea, so the Epicea monitor is disabled.
	aBlock receives the test environment"

	| aTestEnvironment |
	aTestEnvironment := TestExecutionEnvironment new.
	EpMonitor
		disableDuring: [ DefaultExecutionEnvironment
				beActiveDuring: [ aTestEnvironment
						beActiveDuring: [ aBlock cull: aTestEnvironment.
							aTestEnvironment cleanUpAfterTest ] ] ]
]

{ #category : #support }
GtRemoveFromSystemTestServiceExamples >> temporaryName [
	^ ('GtRfsTemporary' , (UUID new asString36 first: 10)) asSymbol
]

{ #category : #examples }
GtRemoveFromSystemTestServiceExamples >> unmanagedRunKeepsObjects [
	"Objects registered in an unmanaged run stay available for exploration"

	<gtExample>
	| aTestEnvironment aService aLog |
	aLog := OrderedCollection new.
	aTestEnvironment := TestExecutionEnvironment new.
	DefaultExecutionEnvironment
		beActiveDuring: [ aTestEnvironment
				beActiveDuring: [ aTestEnvironment disableServicesForUnmanagedExampleRun.
					aService := aTestEnvironment findService: GtRemoveFromSystemTestService.
					GtRemoveFromSystemTestService
						register: 1
						removeWith: [ :each | aLog add: each ]
						checkRemoved: [ :each | false ].

					self assert: aService isEnabled not.
					self assert: aService removables isEmpty.

					aTestEnvironment cleanUpAfterTest ] ].

	self assert: aLog isEmpty.
	^ aLog
]
