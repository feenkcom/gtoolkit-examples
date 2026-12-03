Class {
	#name : #BaselineOfGToolkitExamplesTools,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesTools
}

{ #category : #baselines }
BaselineOfGToolkitExamplesTools >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Beacon'
				with: [ spec repository: 'github://feenkcom/beacon-st:main/src' ].
			spec
				baseline: 'Brick'
				with: [ spec repository: 'github://feenkcom/Brick:main/src' ].
			spec
				baseline: 'GToolkitExamplesEngine'
				with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: 'GToolkit-Examples-Tools'
				with: [ spec requires: #('Beacon' 'Brick' 'GToolkitExamplesEngine') ] ]
]
