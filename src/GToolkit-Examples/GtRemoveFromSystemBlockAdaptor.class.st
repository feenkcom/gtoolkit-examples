"
I adapt any object with two explicit blocks: `removalBlock` removes the target and `removedCheckBlock` answers whether the target is already removed. Both are evaluated with the target.
"
Class {
	#name : #GtRemoveFromSystemBlockAdaptor,
	#superclass : #GtRemoveFromSystemAdaptor,
	#instVars : [
		'removalBlock',
		'removedCheckBlock'
	],
	#category : #'GToolkit-Examples-Execution Services'
}

{ #category : #'instance creation' }
GtRemoveFromSystemBlockAdaptor class >> on: anObject removeWith: aRemovalBlock checkRemoved: aCheckBlock [
	"Answer an adaptor that removes anObject by evaluating aRemovalBlock with it.
	aCheckBlock answers whether anObject is already removed"

	^ (self on: anObject)
		removalBlock: aRemovalBlock;
		removedCheckBlock: aCheckBlock;
		yourself
]

{ #category : #testing }
GtRemoveFromSystemBlockAdaptor >> isAlreadyRemoved [
	^ removedCheckBlock cull: target
]

{ #category : #accessing }
GtRemoveFromSystemBlockAdaptor >> removalBlock: aBlock [
	removalBlock := aBlock
]

{ #category : #removing }
GtRemoveFromSystemBlockAdaptor >> removeFromSystem [
	^ removalBlock cull: target
]

{ #category : #accessing }
GtRemoveFromSystemBlockAdaptor >> removedCheckBlock: aBlock [
	removedCheckBlock := aBlock
]
