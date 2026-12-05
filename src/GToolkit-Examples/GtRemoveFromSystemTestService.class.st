"
I remove temporary objects, e.g., classes, methods and packages, created during a managed test or example run when it ends, so examples need no `<after:>` clean up.
I keep a collection of {{gtClass:GtRemoveFromSystemAdaptor}} instances. Classes, methods, packages and package tags are registered with {{gtMethod:GtRemoveFromSystemTestService>>#registerClass:}}, {{gtMethod:GtRemoveFromSystemTestService>>#registerMethod:}}, {{gtMethod:GtRemoveFromSystemTestService>>#registerPackage:}} and {{gtMethod:GtRemoveFromSystemTestService>>#registerPackageTag:}}. Any other object is registered with {{gtMethod:GtRemoveFromSystemTestService>>#register:removeWith:checkRemoved:}}, which takes an explicit removal block and a block that answers whether the object is already removed.
{{gtMethod:GtRemoveFromSystemTestService>>#cleanUpAfterTest}} removes the objects in reverse registration order, so methods go before their classes and classes before their packages. Objects that are already removed are skipped silently. Other errors are reported and do not stop the remaining removals.
In an unmanaged example run (e.g. a user plays an example in a coder) I am disabled, see {{gtMethod:TestExecutionService>>#isEnabledInUnmanagedExampleRuns}}, and do not register anything. The class side registering methods register nothing outside of a test environment.
See {{gtClass:GtRemoveFromSystemTestServiceExamples}}. A similar service for dummy environments is {{gtClass:GtPharoDummyEnvironmentTestService}}.
"
Class {
	#name : #GtRemoveFromSystemTestService,
	#superclass : #TestExecutionService,
	#instVars : [
		'removables',
		'mutex'
	],
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #registering }
GtRemoveFromSystemTestService class >> register: anObject removeWith: aRemovalBlock checkRemoved: aCheckBlock [
	"Register anObject for removal by aRemovalBlock at the end of a managed run.
	aCheckBlock answers whether it is already removed.
	Outside of a test environment nothing is registered. Answer anObject"

	self
		serviceDo: [ :aService | 
			aService
				register: anObject
				removeWith: aRemovalBlock
				checkRemoved: aCheckBlock ]
		ifAbsent: [ ^ anObject ].
	^ anObject
]

{ #category : #registering }
GtRemoveFromSystemTestService class >> registerClass: aClass [
	"Register aClass for removal at the end of a managed run.
	Outside of a test environment nothing is registered. Answer aClass"

	self
		serviceDo: [ :aService | aService registerClass: aClass ]
		ifAbsent: [ ^ aClass ].
	^ aClass
]

{ #category : #registering }
GtRemoveFromSystemTestService class >> registerMethod: aCompiledMethod [
	"Register aCompiledMethod for removal at the end of a managed run.
	Outside of a test environment nothing is registered. Answer aCompiledMethod"

	self
		serviceDo: [ :aService | aService registerMethod: aCompiledMethod ]
		ifAbsent: [ ^ aCompiledMethod ].
	^ aCompiledMethod
]

{ #category : #registering }
GtRemoveFromSystemTestService class >> registerPackage: aPackage [
	"Register aPackage for removal at the end of a managed run.
	Outside of a test environment nothing is registered. Answer aPackage"

	self
		serviceDo: [ :aService | aService registerPackage: aPackage ]
		ifAbsent: [ ^ aPackage ].
	^ aPackage
]

{ #category : #registering }
GtRemoveFromSystemTestService class >> registerPackageTag: aPackageTag [
	"Register aPackageTag for removal at the end of a managed run.
	Outside of a test environment nothing is registered. Answer aPackageTag"

	self
		serviceDo: [ :aService | aService registerPackageTag: aPackageTag ]
		ifAbsent: [ ^ aPackageTag ].
	^ aPackageTag
]

{ #category : #running }
GtRemoveFromSystemTestService >> cleanUpAfterTest [
	| someAdaptors |
	super cleanUpAfterTest.

	someAdaptors := mutex
			critical: [ | aCollection |
				aCollection := removables.
				removables := OrderedCollection new.
				aCollection ].
	someAdaptors
		reverseDo: [ :each | 
			each isAlreadyRemoved
				ifFalse: [ [ each removeFromSystem ]
						on: Error
						do: [ :anError | 
							each isAlreadyRemoved
								ifFalse: [ GtExampleExceptionReporter reportCatchedException: anError named: 'Remove from system' ].
							anError return ] ] ]
]

{ #category : #initialization }
GtRemoveFromSystemTestService >> initialize [
	super initialize.

	mutex := Mutex new.
	removables := OrderedCollection new
]

{ #category : #private }
GtRemoveFromSystemTestService >> register: anAdaptor for: anObject [
	"Answer anObject. Nothing is registered when I am disabled"

	self isEnabled ifFalse: [ ^ anObject ].

	mutex critical: [ removables add: anAdaptor ].
	^ anObject
]

{ #category : #registering }
GtRemoveFromSystemTestService >> register: anObject removeWith: aRemovalBlock checkRemoved: aCheckBlock [
	"Register anObject that is not a class, method, package or package tag.
	I evaluate aRemovalBlock with anObject to remove it.
	aCheckBlock is evaluated with anObject and answers whether it is already removed"

	^ self
		register: (GtRemoveFromSystemBlockAdaptor
				on: anObject
				removeWith: aRemovalBlock
				checkRemoved: aCheckBlock)
		for: anObject
]

{ #category : #registering }
GtRemoveFromSystemTestService >> registerClass: aClass [
	^ self register: (GtRemoveFromSystemClassAdaptor on: aClass) for: aClass
]

{ #category : #registering }
GtRemoveFromSystemTestService >> registerMethod: aCompiledMethod [
	^ self
		register: (GtRemoveFromSystemMethodAdaptor on: aCompiledMethod)
		for: aCompiledMethod
]

{ #category : #registering }
GtRemoveFromSystemTestService >> registerPackage: aPackage [
	^ self register: (GtRemoveFromSystemPackageAdaptor on: aPackage) for: aPackage
]

{ #category : #registering }
GtRemoveFromSystemTestService >> registerPackageTag: aPackageTag [
	^ self
		register: (GtRemoveFromSystemPackageTagAdaptor on: aPackageTag)
		for: aPackageTag
]

{ #category : #accessing }
GtRemoveFromSystemTestService >> removables [
	^ mutex critical: [ removables copy ]
]
