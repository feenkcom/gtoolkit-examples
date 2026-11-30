"
I remove a compiled method. I keep its class and selector when the target is set, so I can tell that the method is already removed, even after its class was removed.
"
Class {
	#name : #GtRemoveFromSystemMethodAdaptor,
	#superclass : #GtRemoveFromSystemAdaptor,
	#instVars : [
		'methodClass',
		'selector'
	],
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #testing }
GtRemoveFromSystemMethodAdaptor >> isAlreadyRemoved [
	^ methodClass isNil
		or: [ methodClass isObsolete
				or: [ (methodClass compiledMethodAt: selector ifAbsent: [ nil ]) ~~ target ] ]
]

{ #category : #removing }
GtRemoveFromSystemMethodAdaptor >> removeFromSystem [
	^ target removeFromSystem
]

{ #category : #accessing }
GtRemoveFromSystemMethodAdaptor >> target: aCompiledMethod [
	"Keep the class and the selector, because they are needed to find out that the method is removed"

	super target: aCompiledMethod.
	methodClass := aCompiledMethod methodClass.
	selector := aCompiledMethod selector
]
