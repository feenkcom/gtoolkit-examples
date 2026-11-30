"
I am an abstract adaptor of an object that {{gtClass:GtRemoveFromSystemTestService}} removes at the end of a managed run.
I hold the `target`. Subclasses implement {{gtMethod:GtRemoveFromSystemAdaptor>>#removeFromSystem}} and {{gtMethod:GtRemoveFromSystemAdaptor>>#isAlreadyRemoved}}, so the service needs no type checks. Subclasses exist for classes, methods, packages and package tags. {{gtClass:GtRemoveFromSystemBlockAdaptor}} covers every other object with explicit blocks.
"
Class {
	#name : #GtRemoveFromSystemAdaptor,
	#superclass : #Object,
	#instVars : [
		'target'
	],
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #'instance creation' }
GtRemoveFromSystemAdaptor class >> on: anObject [
	"Answer an adaptor that removes anObject"

	^ self new
		target: anObject;
		yourself
]

{ #category : #testing }
GtRemoveFromSystemAdaptor >> isAlreadyRemoved [
	"Answer whether the target is already removed from the system, e.g., by the example itself"

	^ self subclassResponsibility
]

{ #category : #removing }
GtRemoveFromSystemAdaptor >> removeFromSystem [
	"Remove the target from the system"

	^ self subclassResponsibility
]

{ #category : #accessing }
GtRemoveFromSystemAdaptor >> target [
	^ target
]

{ #category : #accessing }
GtRemoveFromSystemAdaptor >> target: anObject [
	target := anObject
]
