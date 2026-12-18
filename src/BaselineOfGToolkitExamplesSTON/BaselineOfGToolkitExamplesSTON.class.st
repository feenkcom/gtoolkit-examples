"
I load {{gtPackage:GToolkit-Examples-STON}}, the STON based (de)serialization of example results that used to live in {{gtPackage:GToolkit-Examples}}. They are separate so that the examples engine does not depend on {{gtPackage:STON-Core}}.
"
Class {
	#name : #BaselineOfGToolkitExamplesSTON,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesSTON
}

{ #category : #baseline }
BaselineOfGToolkitExamplesSTON >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'GToolkitExamplesEngine'
				with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: 'GToolkit-Examples-STON'
				with: [ spec requires: #('GToolkitExamplesEngine') ] ]
]
