Class {
	#name : #BaselineOfGToolkitExamplesCommandLine,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesCommandLine
}

{ #category : #baselines }
BaselineOfGToolkitExamplesCommandLine >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Beacon'
				with: [ spec repository: 'github://feenkcom/beacon-st:main/src' ].
			spec
				baseline: 'GToolkitExamplesEngine'
				with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: 'GToolkit-Examples-CommandLine'
				with: [ spec requires: #( 'Beacon' 'GToolkitExamplesEngine') ] ]
]
