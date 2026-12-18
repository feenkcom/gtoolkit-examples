Class {
	#name : #BaselineOfGToolkitExamplesReturnPragmas,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesReturnPragmas
}

{ #category : #baseline }
BaselineOfGToolkitExamplesReturnPragmas >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'GToolkitExamplesEngine'
				with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: 'GToolkit-Examples-ReturnPragmas'
				with: [ spec requires: #('GToolkitExamplesEngine') ] ]
]
