Class {
	#name : #BaselineOfGToolkitExamplesCommandLine,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesCommandLine
}

{ #category : #baseline }
BaselineOfGToolkitExamplesCommandLine >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'GToolkitExamples'
					with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ];
				baseline: 'GToolkitBasicUtility'
					with: [ spec repository: 'github://feenkcom/gtoolkit-utility:main/src' ].

			spec
				package: 'GToolkit-Examples-CommandLine'
				with: [ spec
						requires: #('GToolkitExamples' 'GToolkitBasicUtility') ] ]
]
