Extension { #name : #GtExampleWithResult }

{ #category : #'*GToolkit-Examples-STON' }
GtExampleWithResult >> exampleSton [
	^ [ STON toString: example ]
		on: Error
		do: [ :ex | 'Unable to encode: ' , example printString , String lf , ex printString ]
]

{ #category : #'*GToolkit-Examples-STON' }
GtExampleWithResult >> exampleSton: aString [
	example := [ STON fromString: aString ] on: Error do: [ :ex | aString ]
]
