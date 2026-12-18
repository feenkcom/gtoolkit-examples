Extension { #name : #GtExampleResult }

{ #category : #'*GToolkit-Examples-STON' }
GtExampleResult >> exampleSton [
	^ STON toString: example
]

{ #category : #'*GToolkit-Examples-STON' }
GtExampleResult >> exampleSton: aString [
	example := STON fromString: aString
]
