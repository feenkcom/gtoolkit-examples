"
I remove a package tag. I keep its package when the target is set, so I can tell that the tag is already removed, even after its package was removed.
"
Class {
	#name : #GtRemoveFromSystemPackageTagAdaptor,
	#superclass : #GtRemoveFromSystemAdaptor,
	#instVars : [
		'package'
	],
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #testing }
GtRemoveFromSystemPackageTagAdaptor >> isAlreadyRemoved [
	^ package isNil or: [ (package tags includes: target) not ]
]

{ #category : #removing }
GtRemoveFromSystemPackageTagAdaptor >> removeFromSystem [
	^ target removeFromSystem
]

{ #category : #accessing }
GtRemoveFromSystemPackageTagAdaptor >> target: aPackageTag [
	"Keep the package, because it is needed to find out that the tag is removed"

	super target: aPackageTag.
	package := aPackageTag package
]
