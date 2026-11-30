"
I remove a class. The class is already removed when it is obsolete or no longer registered under its name.
"
Class {
	#name : #GtRemoveFromSystemClassAdaptor,
	#superclass : #GtRemoveFromSystemAdaptor,
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #testing }
GtRemoveFromSystemClassAdaptor >> isAlreadyRemoved [
	^ target isObsolete
		or: [ (target environment at: target name ifAbsent: [ nil ]) ~~ target ]
]

{ #category : #removing }
GtRemoveFromSystemClassAdaptor >> removeFromSystem [
	^ target removeFromSystem
]
