Class {
	#name : #GtExampleEvaluationAvailableChecker,
	#superclass : #Object,
	#instVars : [
		'priority',
		'creator'
	],
	#category : #'GToolkit-Examples-Runtime'
}

{ #category : #'instance creation' }
GtExampleEvaluationAvailableChecker >> create [
	^ creator ifNotNil: [ :aBlock | aBlock value ]
]

{ #category : #accessing }
GtExampleEvaluationAvailableChecker >> creator [
	^ creator
]

{ #category : #accessing }
GtExampleEvaluationAvailableChecker >> creator: aBlock [
	creator := aBlock
]

{ #category : #initialization }
GtExampleEvaluationAvailableChecker >> initialize [
	super initialize.
	priority := 100
]

{ #category : #accessing }
GtExampleEvaluationAvailableChecker >> printOn: aStream [
	super printOn: aStream.

	aStream
		nextPut: $(;
		nextPutAll: 'priority: ';
		print: self priority;
		space;
		nextPutAll: 'creator: ';
		print: self creator;
		nextPut: $)
]

{ #category : #accessing }
GtExampleEvaluationAvailableChecker >> priority [
	^ priority
]

{ #category : #accessing }
GtExampleEvaluationAvailableChecker >> priority: aNumber [
	priority := aNumber
]
