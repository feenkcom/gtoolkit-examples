"
I remove a package. The package is already removed when it is no longer registered in the package organizer.
"
Class {
	#name : #GtRemoveFromSystemPackageAdaptor,
	#superclass : #GtRemoveFromSystemAdaptor,
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #testing }
GtRemoveFromSystemPackageAdaptor >> isAlreadyRemoved [
	^ (Smalltalk packageOrganizer packageNamed: target name ifAbsent: [ nil ])
		~~ target
]

{ #category : #removing }
GtRemoveFromSystemPackageAdaptor >> removeFromSystem [
	^ target removeFromSystem
]
