Class {
	#name : #GtExampleExceptionReporter,
	#superclass : #Object,
	#category : #'GToolkit-Examples-Utilities'
}

{ #category : #exceptions }
GtExampleExceptionReporter class >> freeze: anException [
	| anExceptionCopy |
	anExceptionCopy := anException copy.

	anExceptionCopy signalContext ifNotNil: [ anExceptionCopy freeze ].
	^ anExceptionCopy
]

{ #category : #exceptions }
GtExampleExceptionReporter class >> reportCatchedException: anException named: aString [
	"Example:
	[GtPharoWhenSendToExpanderStyler>>#style:ast:] Instance of GtCSSCoderViewModel did not understand #compositeVariableBindings"

	NonInteractiveTranscript stdout
		nextPut: $[;
		nextPutAll: aString asString;
		nextPut: $];
		space;
		print: anException;
		newLine.

	anException emit
]
